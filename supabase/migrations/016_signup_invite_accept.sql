-- 016_signup_invite_accept.sql — signing up no longer accepts an invitation.
--
-- 002 activate_pending_invites (AFTER INSERT ON auth.users) linked a new account to
-- every pending invitation for its email AND set status 'active'. That made the
-- invitee a member without an Accept tap: an owner could invite an address before its
-- owner had a Samaroh account and have their business appear, active, in that
-- person's switcher the moment they signed up for something else. 015 closed every
-- owner path; this closes the sign-up path (kupraki: "Require Accept after sign-up
-- too").
--
-- From here on, sign-up only links user_id; status stays 'invited' and the person
-- accepts on the join / invitations screen, exactly like an account that already
-- existed when the invitation was made (004 link_invited_member). Both apps already
-- show invited rows linked to the account (web SignInForm join step and invitations
-- list, Android onboarding invite-only fork) and accept through the 004
-- self-activation policy.
--
-- Additive only: the function body is replaced, the trigger is unchanged, and no
-- existing row is touched (memberships activated at sign-up before this stay active).

create or replace function activate_pending_invites()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  update business_members
     set user_id = new.id
   where lower(invited_email) = lower(new.email)
     and status = 'invited'
     and user_id is null
     and deleted_at is null;
  return new;
end;
$$;
