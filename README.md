# samaroh-shared

[![CI](https://github.com/itsluminous/samaroh-shared/actions/workflows/ci.yml/badge.svg)](https://github.com/itsluminous/samaroh-shared/actions/workflows/ci.yml)

Single source of truth for everything Samaroh's Android app and web app must agree on:
strings, database schema, brand assets, invoice layout, permission shapes and event types.
Both app repos consume this repo as a **git submodule** mounted at `shared/`.

## Layout

```
strings/                  canonical string catalog (en + hi + hi-Latn Hinglish) + key conventions
  catalog.<locale>.json   base catalog (shared/common keys)
  fragments/              per-namespace fragment catalogs, merged by codegen
codegen/                  catalog → platform resource generators (pure Node, no deps)
supabase/
  migrations/             canonical Postgres schema, RLS and storage policies
  seed.sql                demo data for local development
brand/                    app icon (canonical, both platforms) + logo + palette tokens
invoice/                  invoice PDF layout contract (both renderers must match)
permissions/              JSON Schema for member permissions
event-types.json          SEED TEMPLATE for per-business event-type presets (key, emoji,
                          catalog label key, default calendar color — a booking-colors.json
                          key). Presets live in the event_types table; BOTH apps seed a
                          NEW business from this file client-side at business creation,
                          and the booking import script backfills missing presets.
docs/                     shared decision notes (e.g. event-type presets model;
                          expense-against-event.md, invoice-layout.md (2026-10-12
                          change set), calendar-day-color.md, reports-range-filter.md;
                          files-tab-design.md = the FILES contract incl. the app-shell
                          nav model: bottom bar = modules only, Menu behind the title-bar
                          kebab right of the sync indicator; ui-conventions.md =
                          cross-platform presentation rules, e.g. metadata lines;
                          hinglish.md = the hi-Latn locale decision + style guide)
help/                     THE user guide (guide.json, en+hi+hi-Latn) consumed by the Android Help
                          screen, web /help, the public GitHub Pages help site and Gemini
                          (help/README.md = schema + help-site decision; help/gemini/ =
                          Saved-info + Gem setup; docs/assistant-context.md = Android
                          AssistContent contract)
scripts/                  CI validators + operational SQL (see below)
```

## String catalog & codegen

String keys are added **only here**, always to every locale — `en`, `hi` (Devanagari) and
`hi-Latn` (Hinglish: Hindi in Roman script, `docs/hinglish.md`)
(see `strings/README.md` for key, placeholder and plural conventions). The catalog is
split into a small base catalog plus **per-namespace fragment files**
(`strings/fragments/<namespace>.{en,hi,hi-Latn}.json` — booking, designsystem, expenses,
files, inventory, menu, notes, onboarding, reports, sync-invoice, and the web-track pairs
web-auth, web-booking, web-expinv, web-files, web-menu, web-perms).
Fragments exist so parallel feature work merges additively: each feature owns its own
fragment pair and never touches another feature's file. Codegen and the validator merge
base + all fragments into one catalog (currently **1097 keys × 3 locales**).

App repos never hand-edit generated resources — they are git-ignored and regenerated at
build time:

```bash
# Android resources: values/strings.xml + values-hi/strings.xml + values-b+hi+Latn/strings.xml
node codegen/gen-android.mjs <android-module>/src/main/res

# Web messages for the i18n runtime: en.json + hi.json + hi-Latn.json
node codegen/gen-web.mjs <web-app>/messages
```

- Android wires this as the `generateStrings` Gradle task; web as the `gen:i18n` npm script.
- Both generators exit non-zero if the locale catalogs ever diverge in keys, so a missing
  translation breaks the build instead of shipping.
- `gen-android.mjs` escapes Android-format specifiers (including literal `%`) so
  placeholder strings survive `getString(...)` formatting.

## Database

`supabase/migrations/` is the canonical schema — a **consolidated baseline of four
files** (the former migrations 001–007 were squashed into 001–003; the net schema is
identical. `004_invite_activation.sql` is a later, legitimately additive migration on
top of the consolidated baseline):

| File | Contents |
|---|---|
| `001_schema.sql` | extensions, enums, all tables in final shape (incl. `parties.business_related`, `bookings.color`, `event_types`), indexes, `updated_at` triggers, inventory helper |
| `002_rls.sql` | RLS helper functions, per-command policies on every table (incl. `event_types`), invite activation trigger on `auth.users` |
| `003_storage.sql` | private storage buckets (created idempotently) + membership-scoped object policies |
| `004_invite_activation.sql` | invite visibility + activation for EXISTING auth users: `auth_email()`/`is_invited_member()` helpers, invited-self SELECT/UPDATE policies, self-activation guard trigger, invite-time user linking + backfill |
| `005_notes.sql` | NOTES module: `notes`, `note_tags`, `note_tag_links` + RLS (`notes.*` permissions) |
| `006_invoice_counter_grant.sql` | `booking.generate_invoice` may bump `businesses.invoice_counter` (guard trigger) |
| `007_notes_fine_perms.sql` | `notes.view_checklists` / `notes.toggle_checklist` with inheritance (`has_notes_perm`) + toggle guard |
| `008_live_name_uniqueness.sql` | `parties` / `master_items` names unique over LIVE rows only, case-insensitive |
| `009_files_tab.sql` | FILES module: `folders`, `files`, `folder_access` (Drive-indexed file storage, restricted folders) + RLS (`files.*` permissions, `has_files_perm` / `can_access_folder`) — design in `docs/files-tab-design.md` |
| `010_files_rename_move.sql` | FILES: file rename + file/folder move (guard-trigger replacement, cycle/depth checks) |
| `011_retire_payment_reminders.sql` | `payment_reminders` RETIRED (android ADR-095): reminder rows are per-user, per-device state kept locally by Android ≥ 0.20.1; web never used the table. Comment-only (non-destructive) so lagging devices keep syncing; drop later with `scripts/drop-payment-reminders.sql` |
| `012_expense_booking_link.sql` | `expenses.booking_id uuid null references bookings(id) on delete set null` + partial index: an expense recorded from a booking card remembers its event (contract: `docs/expense-against-event.md`). RLS unchanged |
| `013_payment_tombstone_by_recorder.sql` | RLS only: `booking.record_payment` holders may soft-delete (tombstone) a live `booking_payments` row — the "Delete payment" action on the booking card uses the same gate as recording (android ADR-105). One additive UPDATE policy scoped to the live → tombstoned transition; `booking.edit` keeps the unrestricted update policy. Apply BEFORE the clients that carry the trash icon |

There is **no server-side seeding of event-type presets**: a fresh database has no
businesses. Both apps seed the presets **client-side from `event-types.json` when a
business is created**, and the booking import script backfills missing presets — see
`docs/event-type-presets.md`.

Apply with the Supabase CLI (`supabase db push` against a linked project, or
`supabase db reset` locally — which also loads `seed.sql`). Schema changes are made only by
adding a new migration file here, plus a decision-log entry in the affected app repos.
Apply new migrations **before** deploying app versions that read the new columns.

## Operational scripts

| Script | Purpose |
|---|---|
| `scripts/cleanup-data.sql` | **The** data-wipe script — wipe operational data for one business (or all, the default): hard-deletes bookings/payments/reminders/date blocks, expenses/parties/attachments, inventory transactions/master items (child tables first, FK-safe). **Keeps** accounts and setup (`auth.users`, `businesses`, `business_members`, `business_settings`, `google_accounts`, `event_types` — user config) and resets `businesses.invoice_counter` to 0. Run in the Supabase SQL editor (transactional, FK-ordered). Item photos/bills live in Google Drive and are not touched; the only Storage bucket (`logos`) is setup and kept. |
| `scripts/destroy-everything.sql` | ☢️ **Total schema destruction** — drops every Samaroh table (cascade), enum, function, the `auth.users` trigger and the storage policies, and clears the `supabase_migrations` history so `supabase db push` re-applies the baseline from scratch. Keeps `auth.users` rows and `storage.buckets`. |
| `scripts/alter-drop-image-path.sql` | One-time convergence of an EXISTING deployment on the final image architecture: recreates `get_current_inventory` without `image_path`, drops `master_items.image_path` (the column no longer syncs — item photos are referenced by `drive_image_id`; the local path is device-only), and removes the retired `inventory-images`/`booking-invoices` buckets + policies. Run AFTER all devices run an app version that no longer pushes `image_path`. |
| `scripts/clear-import-payment-notes.sql` | One-time: nulls every `booking_payments.notes` that starts with `Imported` (markers written by the 2026-08 booking import) so customer invoices stop printing "Imported — …" in the payment table (`docs/invoice-layout.md`). Genuine payment notes untouched; idempotent; bumps `updated_at` so clients pull the change. |
| `scripts/drop-payment-reminders.sql` | One-time retirement of the `payment_reminders` table + `reminder_status` enum (android ADR-095 / migration 011). Run ONLY after every device runs Android ≥ 0.20.1 — an older build's pull of the missing table would mark its replica inconsistent. |
| `scripts/archive/` | Retired one-time alter scripts, kept for the record after their change was folded into the baseline (see `scripts/archive/README.md`). Never run these against a current-baseline database. |

A full reset (data only) = run `cleanup-data.sql` in the SQL editor. Accounts and
business setup survive.

A **clean-slate rebuild** (drop and recreate the whole schema) =

1. `destroy-everything.sql` in the SQL editor,
2. `supabase db push` (re-applies the consolidated baseline),
3. recreate the business via app onboarding (presets seed client-side),
4. re-run the import scripts.

## Invoice layout contract

`invoice/layout-spec.md` is the pixel-level contract both PDF renderers implement — the
Android renderer (platform PDF API in `core:invoice`) and the web renderer (`pdf-lib`).
A4 portrait, fixed margins/typography, brand accent `#6750A4`, Devanagari-capable font,
rendered in the app's current language from this catalog. Any layout change requires a
`docs/decisions.md` entry in **both** app repos.

## App icon (brand/)

The launcher/PWA icon is **identical on both platforms** by contract:

- `brand/app-icon-foreground.svg` — the adaptive-icon FOREGROUND layer on Android's
  108×108dp grid (white three-arch hall). Its four `pathData` strings are copied verbatim
  into `samaroh-android/app/src/main/res/drawable/ic_launcher_foreground.xml`.
- `brand/app-icon.svg` — the flat COMPOSITE exactly as a launcher shows it: background
  `#6750A4` (`ic_launcher_background`) + foreground, cropped to the centre 72dp visible
  window and masked to a rounded square (20% radius). `samaroh-web` renders every web
  icon (favicon.ico, `icon.svg`, PWA 192/512 + maskable, apple-touch 180) from this file
  via `scripts/gen-icons.mjs`.
- `brand/logo.svg` — the wider brand mark (canopy + spark) for marketing/invoice use; it is
  **not** the app icon.

Change the icon here first (both SVGs, same paths), then mirror the paths into the Android
vector drawable and re-run the web generator.

## Booking calendar colors

`booking-colors.json` defines the curated 16-swatch picker palette. Every event-type
preset carries a distinct **default** color from that palette (its `color` — a
`booking-colors.json` key), stored on the preset's `event_types` row (seeded from
`event-types.json`). Both apps resolve a booking's calendar color the same way:

1. `bookings.color` if set (the user picked a swatch),
2. else the booking's event-type `color` default,
3. else the standard themed purple look.

## Permissions schema

`permissions/permissions-schema.json` (JSON Schema, draft-07) defines the shape of
`business_members.permissions`: per-section objects (`booking`, `expenses`, `inventory`,
`reports`, …) of boolean capabilities (e.g. `inventory.manage_master_items`). Every action
defaults to **false** when absent; owners bypass the object entirely (implicit full
access); backups are owner-only and deliberately not representable. Both clients gate UI
and writes from this shape.

## User guide & public help site

`help/guide.json` is the single source for every "how do I…" in both apps: screens → tasks →
numbered steps in en + hi + hi-Latn, naming buttons exactly as the string catalog does (`keys` on each
step are validated against the catalog). `scripts/export-help-markdown.mjs` writes
`help/guide.{en,hi,hi-Latn}.md` (Gemini Gem knowledge files); `.github/workflows/pages.yml` publishes
a static site to **https://itsluminous.github.io/samaroh-shared/help/** (one page per screen
per language) on every push to `main`. See `help/README.md`.

## Validation

```bash
node scripts/validate-catalogs.mjs   # catalog shape, key parity (en/hi/hi-Latn), placeholder parity, no Devanagari in hi-Latn
node scripts/test-catalogs.mjs       # fixture-driven validator + codegen tests
node scripts/validate-help.mjs       # help guide: schema, en/hi/hi-Latn parity, catalog labels, routes, no PII
node scripts/export-help-markdown.mjs --check   # guide.{en,hi,hi-Latn}.md are in sync with guide.json
bash scripts/legal-check.sh          # repo-wide denylist scan (legal hygiene)
```

CI (`.github/workflows/ci.yml`) runs all three, smoke-tests the generators, and applies
the migrations plus seed to a scratch Postgres.

## Making changes here

1. Commit in this repo first (Conventional Commits).
2. `git pull --ff-only` before pushing — multiple app repos bump this submodule, so the
   remote may have moved.
3. Push, then bump the `shared/` submodule pointer in each consuming app repo
   (`git -C shared pull origin main` there + a `chore(shared): bump …` commit).
