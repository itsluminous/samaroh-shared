-- 015_member_consent.sql — only the invitee can make a membership active.
--
-- The apps add members as 'invited', and only the invitee's Accept makes them 'active'
-- (004 self-activation). The database did not enforce that for owners:
--   * 002 business_members_insert checks only is_owner(business_id), so an owner could
--     insert a row for any email or account as 'active'.
--   * 004 guard_member_self_activation returns early for owners, so an owner could flip
--     an invited row (user_id already linked by trg_link_invited_member) to 'active',
--     re-point a row at another account, move it to another business they own, or
--     restore/un-delete it straight to 'active'.
--   * 002/006 businesses_update lets an owner, or a member with settings.manage_business,
--     set businesses.owner_user_id to any account, which makes that account the owner.
-- With several businesses per account, either puts the business in the other person's
-- switcher and picker without their consent.
--
-- Rule from here on, for callers with a JWT uid:
--   * INSERT: only the caller's own row (the creator's active owner row at business
--     creation) or a pending, non-owner, unlinked invitation ('invited', is_owner false,
--     user_id null; trg_link_invited_member from 004 then links an existing account
--     by email, and that person still has to accept).
--   * UPDATE by an owner: names, permissions, email, is_owner on an accepted member and
--     revoke (status ->
--     'revoked' or 'invited', deleted_at set, user_id cleared) stay allowed. Refused:
--     making someone else's row a usable membership (status 'active' with deleted_at
--     null) unless it already was one, linking it to another account, and moving it to
--     another business. "Restore access" therefore goes back to 'invited' and the
--     person accepts again (ADR in both apps).
--   * businesses.owner_user_id cannot be changed by a caller with a uid (no app
--     transfers ownership; a transfer would need its own accept flow).
--   * Non-owner updates stay pinned by 004 (self-activation of one's own invitation).
--   * Server-side paths without a uid (service role, auth triggers such as the
--     signup auto-activation in 002, seed) stay unrestricted.
--
-- The member rules are triggers, not RLS: Postgres applies INSERT policies' WITH CHECK to
-- the proposed row of every INSERT ... ON CONFLICT DO UPDATE, and the Android outbox
-- pushes every member edit (permissions, revoke) as a whole-row upsert of an existing
-- row, which an INSERT policy cannot tell from a new row.
--
-- Additive only: no policy is replaced and no existing row is changed; rows that are
-- already 'active' stay so.

-- ============ INSERT ============
-- Named to sort before trg_link_invited_member (004), so it sees the user_id the
-- caller sent, before the email link fills it in.
create or replace function guard_member_insert()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  -- No uid: service role, auth triggers and seed stay unrestricted.
  if auth.uid() is null then
    return new;
  end if;
  -- An upsert of a row that already exists (the Android outbox) continues as an
  -- UPDATE, which the update guards below and in 004 decide.
  if exists (select 1 from business_members m where m.id = new.id) then
    return new;
  end if;
  -- The caller's own row: the creator's owner row at business creation. RLS
  -- (002 business_members_insert) still requires the caller to own the business.
  if new.user_id is not distinct from auth.uid() then
    return new;
  end if;
  if new.status <> 'invited' or new.is_owner or new.user_id is not null then
    raise exception 'business_members: owners can only invite; the invitee accepts'
      using errcode = '42501';
  end if;
  return new;
end;
$$;

create trigger trg_guard_member_insert
  before insert on business_members
  for each row execute function guard_member_insert();

-- ============ UPDATE by an owner ============
-- RLS (002 business_members_update) decides that an owner may update the row; this
-- trigger pins what an owner may change on someone else's membership. WITH CHECK
-- cannot compare OLD to NEW, hence a trigger, same as 004.
create or replace function guard_member_owner_update()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  -- No uid: service role and auth triggers stay unrestricted. Not an owner: 004's
  -- guard_member_self_activation pins the update instead.
  if auth.uid() is null or not is_owner(old.business_id) then
    return new;
  end if;

  if new.business_id <> old.business_id then
    raise exception 'business_members: a membership cannot move to another business'
      using errcode = '42501';
  end if;

  -- An owner may clear user_id or set it to themselves, never to another account
  -- (that includes re-pointing their own owner row at someone else).
  if new.user_id is not null
     and new.user_id is distinct from old.user_id
     and new.user_id <> auth.uid() then
    raise exception 'business_members: only the invitee can link a membership to their account'
      using errcode = '42501';
  end if;

  -- Owner rights go only to a membership the person already accepted: an invited row
  -- marked is_owner would become a co-owner at signup (002 activate_pending_invites).
  if new.is_owner and not old.is_owner
     and not (old.status = 'active' and old.deleted_at is null)
     and new.user_id is distinct from auth.uid() then
    raise exception 'business_members: only an accepted member can be made an owner'
      using errcode = '42501';
  end if;

  -- Becoming a usable membership (active, not deleted) is the invitee's step, unless
  -- the row is the owner's own.
  if new.status = 'active' and new.deleted_at is null
     and not (old.status = 'active' and old.deleted_at is null)
     and new.user_id is distinct from auth.uid() then
    raise exception 'business_members: only the invitee can accept an invitation'
      using errcode = '42501';
  end if;

  return new;
end;
$$;

create trigger trg_guard_member_owner_update
  before update on business_members
  for each row execute function guard_member_owner_update();

-- ============ businesses.owner_user_id ============
create or replace function guard_business_owner_change()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  if auth.uid() is not null and new.owner_user_id is distinct from old.owner_user_id then
    raise exception 'businesses: the owner account cannot be changed'
      using errcode = '42501';
  end if;
  return new;
end;
$$;

create trigger trg_guard_business_owner_change
  before update on businesses
  for each row execute function guard_business_owner_change();
