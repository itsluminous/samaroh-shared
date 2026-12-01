-- tests/member_consent.sql — checks for 015_member_consent.sql and
-- 016_signup_invite_accept.sql (only the invitee can make a membership active).
--
-- Run against a SCRATCH database after every migration and seed.sql, as a role that
-- can SET ROLE authenticated / service_role and write auth.users (postgres on a local
-- Supabase stack). Plain SQL, no psql meta-commands, no pgTAP:
--   psql "$DB_URL" -v ON_ERROR_STOP=1 -f tests/member_consent.sql
-- Each check prints PASS/FAIL as a NOTICE; the script raises at the end if any failed.
-- Everything runs in one transaction that ends in ROLLBACK. Never run it against a
-- live project.
--
-- Acting as a user = the JWT claims PostgREST sets (sub + email) + SET ROLE
-- authenticated. pg_temp.try() runs one statement and returns 'ok:<rows>' or the
-- SQLSTATE. With undo => true it rolls back a statement that SUCCEEDED, so a hole
-- found on one check does not disturb the next ones. Outcomes are read back as
-- postgres (no RLS).

begin;

create function pg_temp.expect(label text, ok boolean) returns void
language plpgsql as $$
begin
  if ok is not true then
    raise notice 'FAIL: % (attempt: %)', label, current_setting('t.result', true);
    perform set_config('t.failures',
      (coalesce(nullif(current_setting('t.failures', true), ''), '0')::int + 1)::text, true);
  else
    raise notice 'PASS: %', label;
  end if;
end;
$$;

create function pg_temp.try(stmt text, undo boolean default false) returns text
language plpgsql as $$
declare
  n bigint;
  r text;
begin
  begin
    execute stmt;
    get diagnostics n = row_count;
    r := 'ok:' || n;
    if undo then
      raise exception using errcode = 'UNDO1';
    end if;
  exception
    when sqlstate 'UNDO1' then null;
    when others then r := sqlstate;
  end;
  perform set_config('t.result', r, true);
  return r;
end;
$$;

create function pg_temp.act_as(uid text, email text) returns void
language sql as $$
  select set_config('request.jwt.claims',
           json_build_object('sub', uid, 'email', email, 'role', 'authenticated')::text, true),
         set_config('request.jwt.claim.sub', uid, true);
$$;

create function pg_temp.status_of(mid uuid) returns text
language sql as $$ select status::text from business_members where id = mid $$;

create function pg_temp.user_of(mid uuid) returns uuid
language sql as $$ select user_id from business_members where id = mid $$;

-- Accounts (scratch only). a1 owner, a2 member, a3 stranger, a4 signs in under
-- other-login@ but is matched by the email claim email-invitee@.
insert into auth.users (id, email) values
  ('c0000000-0000-0000-0000-0000000000a1', 'owner@consent.test'),
  ('c0000000-0000-0000-0000-0000000000a2', 'member@consent.test'),
  ('c0000000-0000-0000-0000-0000000000a3', 'stranger@consent.test'),
  ('c0000000-0000-0000-0000-0000000000a4', 'other-login@consent.test');

-- ================= owner =================
select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a1', 'owner@consent.test');
set local role authenticated;

-- T1 business creation (web createBusiness.ts / Android OnboardingViewModel): the
-- business row, then the creator's own active owner row; then the retry rename.
select pg_temp.try($q$ insert into businesses (id, name, owner_name, owner_user_id) values
  ('c1000000-0000-0000-0000-000000000001', 'Consent Hall', 'Owner', 'c0000000-0000-0000-0000-0000000000a1'),
  ('c1000000-0000-0000-0000-000000000002', 'Second Hall', 'Owner', 'c0000000-0000-0000-0000-0000000000a1') $q$);
reset role;
select pg_temp.expect('T1a owner creates two businesses', current_setting('t.result') = 'ok:2');
set local role authenticated;
select pg_temp.try($q$ insert into business_members (id, business_id, invited_email, user_id, display_name, is_owner, status, permissions) values
  ('c2000000-0000-0000-0000-000000000001', 'c1000000-0000-0000-0000-000000000001', 'owner@consent.test', 'c0000000-0000-0000-0000-0000000000a1', 'Owner', true, 'active', '{}'),
  ('c2000000-0000-0000-0000-000000000002', 'c1000000-0000-0000-0000-000000000002', 'owner@consent.test', 'c0000000-0000-0000-0000-0000000000a1', 'Owner', true, 'active', '{}') $q$);
reset role;
select pg_temp.expect('T1b business creation inserts the creator''s active owner row', current_setting('t.result') = 'ok:2');
set local role authenticated;
select pg_temp.try($q$ update business_members set display_name = 'Owner Renamed' where id = 'c2000000-0000-0000-0000-000000000001' $q$);
reset role;
select pg_temp.expect('T1c owner can edit their own owner row (create retry rename)', current_setting('t.result') = 'ok:1');

set local role authenticated;
select pg_temp.try($q$ insert into business_members (business_id, invited_email, display_name, status)
  values ('c1000000-0000-0000-0000-000000000001', 'someone@consent.test', 'X', 'active') $q$, true);
reset role;
select pg_temp.expect('T2 owner cannot insert an ACTIVE row for another email', current_setting('t.result') = '42501');

set local role authenticated;
select pg_temp.try($q$ insert into business_members (business_id, invited_email, user_id, display_name, status)
  values ('c1000000-0000-0000-0000-000000000001', 'member@consent.test', 'c0000000-0000-0000-0000-0000000000a2', 'M', 'active') $q$, true);
reset role;
select pg_temp.expect('T3 owner cannot insert an ACTIVE row for another account', current_setting('t.result') = '42501');

set local role authenticated;
select pg_temp.try($q$ insert into business_members (business_id, invited_email, display_name, is_owner, status)
  values ('c1000000-0000-0000-0000-000000000001', 'member@consent.test', 'M', true, 'invited') $q$, true);
reset role;
select pg_temp.expect('T4 owner cannot insert an owner row for someone else', current_setting('t.result') = '42501');

set local role authenticated;
select pg_temp.try($q$ insert into business_members (id, business_id, invited_email, display_name, status, permissions)
  values ('c2000000-0000-0000-0000-000000000010', 'c1000000-0000-0000-0000-000000000001', 'member@consent.test', 'Member', 'invited', '{}') $q$);
reset role;
select pg_temp.expect('T5 owner can invite an existing account; row stays invited, linked by 004',
  current_setting('t.result') = 'ok:1'
  and pg_temp.status_of('c2000000-0000-0000-0000-000000000010') = 'invited'
  and pg_temp.user_of('c2000000-0000-0000-0000-000000000010') = 'c0000000-0000-0000-0000-0000000000a2');

set local role authenticated;
select pg_temp.try($q$ update business_members set status = 'active' where id = 'c2000000-0000-0000-0000-000000000010' $q$, true);
reset role;
select pg_temp.expect('T6 owner cannot flip another person''s invitation to ACTIVE', current_setting('t.result') = '42501');

set local role authenticated;
select pg_temp.try($q$ update business_members set display_name = 'Member M', permissions = '{"booking":{"view":true}}'
  where id = 'c2000000-0000-0000-0000-000000000010' $q$);
reset role;
select pg_temp.expect('T7 owner can edit name and permissions of an invitation', current_setting('t.result') = 'ok:1');

-- T8 the Android outbox pushes whole rows as an upsert (INSERT ... ON CONFLICT (id) DO UPDATE)
set local role authenticated;
select pg_temp.try($q$ insert into business_members (id, business_id, invited_email, user_id, display_name, is_owner, status, permissions)
  values ('c2000000-0000-0000-0000-000000000010', 'c1000000-0000-0000-0000-000000000001', 'member@consent.test',
          'c0000000-0000-0000-0000-0000000000a2', 'Member M', false, 'active', '{}')
  on conflict (id) do update set user_id = excluded.user_id, status = excluded.status, permissions = excluded.permissions $q$, true);
reset role;
select pg_temp.expect('T8 owner cannot activate through a whole-row upsert', current_setting('t.result') = '42501');

-- ================= stranger =================
select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a3', 'stranger@consent.test');
set local role authenticated;
select pg_temp.try($q$ update business_members set user_id = 'c0000000-0000-0000-0000-0000000000a3', status = 'active'
  where id = 'c2000000-0000-0000-0000-000000000010' $q$, true);
reset role;
select pg_temp.expect('T9 another user cannot take or activate the invitation (0 rows)', current_setting('t.result') = 'ok:0');

-- ================= invitee =================
select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a2', 'member@consent.test');
set local role authenticated;
select pg_temp.try($q$ update business_members set user_id = 'c0000000-0000-0000-0000-0000000000a2', status = 'active'
  where id = 'c2000000-0000-0000-0000-000000000010' and status = 'invited' $q$);
reset role;
select pg_temp.expect('T10 the invitee can accept their own invitation',
  current_setting('t.result') = 'ok:1' and pg_temp.status_of('c2000000-0000-0000-0000-000000000010') = 'active');

-- ================= owner on an accepted membership =================
select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a1', 'owner@consent.test');
set local role authenticated;
select pg_temp.try($q$ insert into business_members (id, business_id, invited_email, user_id, display_name, is_owner, status, permissions)
  values ('c2000000-0000-0000-0000-000000000010', 'c1000000-0000-0000-0000-000000000001', 'member@consent.test',
          'c0000000-0000-0000-0000-0000000000a2', 'Member M', false, 'active', '{"expenses":{"view":true}}')
  on conflict (id) do update set display_name = excluded.display_name, user_id = excluded.user_id,
    status = excluded.status, permissions = excluded.permissions $q$);
reset role;
select pg_temp.expect('T11 owner can still edit an active member through a whole-row upsert (Android)',
  current_setting('t.result') = 'ok:1'
  and (select permissions ? 'expenses' from business_members where id = 'c2000000-0000-0000-0000-000000000010'));

set local role authenticated;
select pg_temp.try($q$ update business_members set user_id = 'c0000000-0000-0000-0000-0000000000a3' where id = 'c2000000-0000-0000-0000-000000000010' $q$, true);
reset role;
select pg_temp.expect('T12 owner cannot re-point a membership at another account', current_setting('t.result') = '42501');

set local role authenticated;
select pg_temp.try($q$ update business_members set user_id = 'c0000000-0000-0000-0000-0000000000a2' where id = 'c2000000-0000-0000-0000-000000000002' $q$, true);
reset role;
select pg_temp.expect('T12b owner cannot re-point their own owner row at another account', current_setting('t.result') = '42501');

set local role authenticated;
select pg_temp.try($q$ update business_members set business_id = 'c1000000-0000-0000-0000-000000000002' where id = 'c2000000-0000-0000-0000-000000000010' $q$, true);
reset role;
select pg_temp.expect('T13 owner cannot move a membership to another business they own', current_setting('t.result') = '42501');

set local role authenticated;
select pg_temp.try($q$ update business_members set status = 'revoked' where id = 'c2000000-0000-0000-0000-000000000010' $q$);
reset role;
select pg_temp.expect('T14 owner can revoke',
  current_setting('t.result') = 'ok:1' and pg_temp.status_of('c2000000-0000-0000-0000-000000000010') = 'revoked');

set local role authenticated;
select pg_temp.try($q$ update business_members set status = 'active' where id = 'c2000000-0000-0000-0000-000000000010' $q$, true);
reset role;
select pg_temp.expect('T15 owner cannot restore revoked -> active (web reactivateMember today)', current_setting('t.result') = '42501');

set local role authenticated;
select pg_temp.try($q$ update business_members set status = 'invited' where id = 'c2000000-0000-0000-0000-000000000010' $q$);
reset role;
select pg_temp.expect('T16 owner can restore revoked -> invited',
  current_setting('t.result') = 'ok:1' and pg_temp.status_of('c2000000-0000-0000-0000-000000000010') = 'invited');

select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a2', 'member@consent.test');
set local role authenticated;
select pg_temp.try($q$ update business_members set user_id = 'c0000000-0000-0000-0000-0000000000a2', status = 'active'
  where id = 'c2000000-0000-0000-0000-000000000010' and status = 'invited' $q$);
reset role;
select pg_temp.expect('T16b the restored member accepts again',
  current_setting('t.result') = 'ok:1' and pg_temp.status_of('c2000000-0000-0000-0000-000000000010') = 'active');

select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a1', 'owner@consent.test');
set local role authenticated;
select pg_temp.try($q$ update business_members set deleted_at = now() where id = 'c2000000-0000-0000-0000-000000000010' $q$);
reset role;
select pg_temp.expect('T17 owner can soft-delete a membership', current_setting('t.result') = 'ok:1');
set local role authenticated;
select pg_temp.try($q$ update business_members set deleted_at = null where id = 'c2000000-0000-0000-0000-000000000010' $q$, true);
reset role;
select pg_temp.expect('T17b owner cannot un-delete an active membership', current_setting('t.result') = '42501');

-- T18 email invitation with no matching account stays unlinked; T19 rows for later checks
set local role authenticated;
select pg_temp.try($q$ insert into business_members (id, business_id, invited_email, display_name, status) values
  ('c2000000-0000-0000-0000-000000000020', 'c1000000-0000-0000-0000-000000000001', 'email-invitee@consent.test', 'E', 'invited'),
  ('c2000000-0000-0000-0000-000000000021', 'c1000000-0000-0000-0000-000000000001', 'nobody@consent.test', 'N', 'invited') $q$);
reset role;
select pg_temp.expect('T18 owner can invite an email with no account (unlinked)',
  current_setting('t.result') = 'ok:2' and pg_temp.user_of('c2000000-0000-0000-0000-000000000020') is null);

set local role authenticated;
select pg_temp.try($q$ update business_members set user_id = 'c0000000-0000-0000-0000-0000000000a3' where id = 'c2000000-0000-0000-0000-000000000021' $q$, true);
reset role;
select pg_temp.expect('T19 owner cannot link an unlinked invitation to an account', current_setting('t.result') = '42501');

set local role authenticated;
select pg_temp.try($q$ insert into business_members (id, business_id, invited_email, user_id, display_name, status) values
  ('c2000000-0000-0000-0000-000000000023', 'c1000000-0000-0000-0000-000000000001', 'chosen@consent.test',
   'c0000000-0000-0000-0000-0000000000a3', 'C', 'invited') $q$, true);
reset role;
select pg_temp.expect('T19b owner cannot insert an invitation linked to an account of their choice', current_setting('t.result') = '42501');

set local role authenticated;
select pg_temp.try($q$ insert into business_members (id, business_id, invited_email, display_name, status) values
  ('c2000000-0000-0000-0000-000000000022', 'c1000000-0000-0000-0000-000000000001', 'stranger@consent.test', 'S', 'invited') $q$);
reset role;
select pg_temp.expect('T19c owner invites a second existing account (linked by 004)',
  current_setting('t.result') = 'ok:1' and pg_temp.user_of('c2000000-0000-0000-0000-000000000022') = 'c0000000-0000-0000-0000-0000000000a3');
set local role authenticated;
select pg_temp.try($q$ update business_members set status = 'active' where id = 'c2000000-0000-0000-0000-000000000022' $q$, true);
reset role;
select pg_temp.expect('T19d owner cannot activate it', current_setting('t.result') = '42501');
set local role authenticated;
select pg_temp.try($q$ update business_members set user_id = null where id = 'c2000000-0000-0000-0000-000000000022' $q$, true);
reset role;
select pg_temp.expect('T19e owner may clear a linked user_id (stale Android copies push null)', current_setting('t.result') = 'ok:1');

-- T25 upserts that target the (business_id, invited_email) unique key instead of id
set local role authenticated;
select pg_temp.try($q$ insert into business_members (id, business_id, invited_email, display_name, status)
  values ('c2000000-0000-0000-0000-000000000025', 'c1000000-0000-0000-0000-000000000001', 'stranger@consent.test', 'S', 'active')
  on conflict (business_id, invited_email) do update set status = excluded.status $q$, true);
reset role;
select pg_temp.expect('T25a owner cannot activate through an upsert on (business_id, invited_email) (refused on the insert path)', current_setting('t.result') = '42501');
set local role authenticated;
select pg_temp.try($q$ insert into business_members (id, business_id, invited_email, display_name, status)
  values ('c2000000-0000-0000-0000-000000000025', 'c1000000-0000-0000-0000-000000000001', 'stranger@consent.test', 'S', 'invited')
  on conflict (business_id, invited_email) do update set status = 'active' $q$, true);
reset role;
select pg_temp.expect('T25b owner cannot activate through ON CONFLICT (business_id, invited_email) DO UPDATE SET status = active (update path)',
  current_setting('t.result') = '42501' and pg_temp.status_of('c2000000-0000-0000-0000-000000000022') = 'invited');

-- T8b the Android outbox shape for a NEW row cannot create an active member
set local role authenticated;
select pg_temp.try($q$ insert into business_members (id, business_id, invited_email, user_id, display_name, is_owner, status, permissions)
  values ('c2000000-0000-0000-0000-000000000024', 'c1000000-0000-0000-0000-000000000001', 'new@consent.test',
          null, 'New', false, 'active', '{}')
  on conflict (id) do update set status = excluded.status $q$, true);
reset role;
select pg_temp.expect('T8b owner cannot create an active member through an upsert of a new id', current_setting('t.result') = '42501');

-- T18b the email invitee (signed in as other-login@, JWT email claim email-invitee@) accepts
select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a4', 'email-invitee@consent.test');
set local role authenticated;
select pg_temp.try($q$ update business_members set user_id = 'c0000000-0000-0000-0000-0000000000a4', status = 'active'
  where id = 'c2000000-0000-0000-0000-000000000020' and status = 'invited' $q$);
reset role;
select pg_temp.expect('T18b the invitee matched by email can accept',
  current_setting('t.result') = 'ok:1' and pg_temp.status_of('c2000000-0000-0000-0000-000000000020') = 'active');

select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a1', 'owner@consent.test');
-- T24 Android revoke: whole-row upsert of the accepted row with status revoked
set local role authenticated;
select pg_temp.try($q$ insert into business_members (id, business_id, invited_email, user_id, display_name, is_owner, status, permissions)
  values ('c2000000-0000-0000-0000-000000000020', 'c1000000-0000-0000-0000-000000000001', 'email-invitee@consent.test',
          'c0000000-0000-0000-0000-0000000000a4', 'E', false, 'revoked', '{}')
  on conflict (id) do update set status = excluded.status, user_id = excluded.user_id, permissions = excluded.permissions $q$);
reset role;

select pg_temp.expect('T24 owner can revoke through a whole-row upsert (Android)',
  current_setting('t.result') = 'ok:1' and pg_temp.status_of('c2000000-0000-0000-0000-000000000020') = 'revoked');

-- back to the email invitee for T20
select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a4', 'email-invitee@consent.test');

-- T20 a non-owner (revoked) member cannot insert members (002 baseline, unchanged)
set local role authenticated;
select pg_temp.try($q$ insert into business_members (business_id, invited_email, display_name, status)
  values ('c1000000-0000-0000-0000-000000000001', 'friend@consent.test', 'F', 'invited') $q$, true);
reset role;
select pg_temp.expect('T20 a non-owner member cannot insert members', current_setting('t.result') = '42501');

-- T21 server-side paths (no uid) stay unrestricted
select set_config('request.jwt.claims', '', true), set_config('request.jwt.claim.sub', '', true);
set local role service_role;
select pg_temp.try($q$ update business_members set status = 'active' where id = 'c2000000-0000-0000-0000-000000000022' $q$);
reset role;
select pg_temp.expect('T21 service role (no uid) is unrestricted',
  current_setting('t.result') = 'ok:1' and pg_temp.status_of('c2000000-0000-0000-0000-000000000022') = 'active');

-- T22 sign-up with an invited email links the invitation but does not accept it (016)
insert into auth.users (id, email) values ('c0000000-0000-0000-0000-0000000000a5', 'nobody@consent.test');
select pg_temp.expect('T22 sign-up with an invited email links the invitation, status stays invited (016)',
  pg_temp.status_of('c2000000-0000-0000-0000-000000000021') = 'invited'
  and pg_temp.user_of('c2000000-0000-0000-0000-000000000021') = 'c0000000-0000-0000-0000-0000000000a5');
select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a5', 'nobody@consent.test');
set local role authenticated;
select pg_temp.try($q$ update business_members set user_id = 'c0000000-0000-0000-0000-0000000000a5', status = 'active'
  where id = 'c2000000-0000-0000-0000-000000000021' and status = 'invited' $q$);
reset role;
select pg_temp.expect('T22b the new account accepts the invitation itself',
  current_setting('t.result') = 'ok:1' and pg_temp.status_of('c2000000-0000-0000-0000-000000000021') = 'active');

-- T26 businesses.owner_user_id cannot be handed to another account
select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a1', 'owner@consent.test');
set local role authenticated;
select pg_temp.try($q$ update businesses set owner_user_id = 'c0000000-0000-0000-0000-0000000000a2' where id = 'c1000000-0000-0000-0000-000000000002' $q$, true);
reset role;
select pg_temp.expect('T26 owner cannot hand the business to another account', current_setting('t.result') = '42501');
set local role authenticated;
select pg_temp.try($q$ update business_members set permissions = '{"settings":{"manage_business":true}}' where id = 'c2000000-0000-0000-0000-000000000022' $q$);
reset role;
select pg_temp.expect('T27a owner grants settings.manage_business to the active member', current_setting('t.result') = 'ok:1');
select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a3', 'stranger@consent.test');
set local role authenticated;
select pg_temp.try($q$ update businesses set name = 'Consent Hall Renamed' where id = 'c1000000-0000-0000-0000-000000000001' $q$, true);
reset role;
select pg_temp.expect('T27b a manage_business member can still edit the business', current_setting('t.result') = 'ok:1');
set local role authenticated;
select pg_temp.try($q$ update businesses set owner_user_id = 'c0000000-0000-0000-0000-0000000000a3' where id = 'c1000000-0000-0000-0000-000000000001' $q$, true);
reset role;
select pg_temp.expect('T27c a manage_business member cannot make themselves the owner', current_setting('t.result') = '42501');
set local role authenticated;
select pg_temp.try($q$ insert into business_members (business_id, invited_email, display_name, status)
  values ('c1000000-0000-0000-0000-000000000001', 'helper@consent.test', 'H', 'invited') $q$, true);
reset role;
select pg_temp.expect('T27d a manage_business member (not an owner) cannot insert members', current_setting('t.result') = '42501');
set local role authenticated;
select pg_temp.try($q$ update business_members set permissions = '{}' where id = 'c2000000-0000-0000-0000-000000000020' $q$, true);
reset role;
select pg_temp.expect('T27e a manage_business member (not an owner) cannot edit other members (0 rows)', current_setting('t.result') = 'ok:0');

-- T28 owner rights go only to an accepted member
select pg_temp.act_as('c0000000-0000-0000-0000-0000000000a1', 'owner@consent.test');
set local role authenticated;
select pg_temp.try($q$ insert into business_members (id, business_id, invited_email, display_name, status)
  values ('c2000000-0000-0000-0000-000000000028', 'c1000000-0000-0000-0000-000000000001', 'later@consent.test', 'L', 'invited') $q$);
reset role;
select pg_temp.expect('T28a owner invites an email with no account', current_setting('t.result') = 'ok:1');
set local role authenticated;
select pg_temp.try($q$ update business_members set is_owner = true where id = 'c2000000-0000-0000-0000-000000000028' $q$, true);
reset role;
select pg_temp.expect('T28b owner cannot mark an invitation as an owner row', current_setting('t.result') = '42501');
set local role authenticated;
select pg_temp.try($q$ update business_members set is_owner = true where id = 'c2000000-0000-0000-0000-000000000022' $q$, true);
reset role;
select pg_temp.expect('T28c owner can make an accepted member a co-owner', current_setting('t.result') = 'ok:1');


-- T23 existing data untouched: the seed owner row (when seeded) is still active
select pg_temp.expect('T23 seed owner row untouched (seed.sql must be applied first)',
  pg_temp.status_of('11000000-0000-0000-0000-000000000001') = 'active');

do $$ begin
  if coalesce(nullif(current_setting('t.failures', true), ''), '0')::int > 0 then
    raise exception 'FAIL: % member_consent check(s) failed', current_setting('t.failures', true);
  end if;
end $$;

select 'member_consent: all checks passed' as result;

rollback;
