# AGENTS.md — samaroh-shared

Instructions for AI agents (and humans) working in this repo. This is the **contracts
repo**: string catalogs, Supabase schema, brand, invoice layout, permissions schema and
event types consumed by `samaroh-android` and `samaroh-web` as a `shared/` git submodule.

## Commands

```bash
node scripts/validate-catalogs.mjs    # catalog shape, key parity (en↔hi↔hi-Latn), placeholder parity
node scripts/test-catalogs.mjs        # fixture-driven validator + codegen tests
bash scripts/legal-check.sh           # legal-hygiene denylist scan (base64-embedded list)
node scripts/validate-help.mjs        # help/guide.json: schema, en/hi/hi-Latn parity, catalog labels, routes, no PII
node scripts/export-help-markdown.mjs # regenerate help/guide.{en,hi,hi-Latn}.md after editing guide.json (--check in CI)

# codegen smoke (what the app repos run at build time):
node codegen/gen-android.mjs /tmp/res-out
node codegen/gen-web.mjs /tmp/msg-out
```

Run the validator + legal check before **every** commit. CI runs both, smoke-tests the
generators, and applies `supabase/migrations/` + `seed.sql` to a scratch Postgres.

## Hard rules

1. **Legal hygiene — never name third-party reference products** in strings, docs,
   comments or commit messages. Allowed third-party names: Google, Supabase, WhatsApp
   (share target), OSS attributions. `scripts/legal-check.sh` is CI-blocking.
2. **Key parity is absolute** for translatable entries: every key exists in all three
   locales `en`, `hi` and `hi-Latn` (base catalog and every fragment triple). The one
   exception: entries marked `"translatable": false` (data-like values — URIs, technical
   identifiers) live **only** in `en`; a `hi` / `hi-Latn` entry for one is a hard error. See
   `strings/README.md`. The validator, `scripts/test-catalogs.mjs` and both app builds fail
   otherwise. `hi-Latn` is **Hinglish** (Hindi grammar in Roman script, English nouns, polite
   `aap` register, NO Devanagari) — write it fresh from the English using the terminology
   table in `docs/hinglish.md`; never romanise the `hi` string.
3. **Schema changes are additive migrations only**: never edit an existing
   `supabase/migrations/00N_*.sql`; add the next-numbered file. Contract-level changes
   (schema, invoice layout, permissions shape, key-namespace structure) also require an
   ADR entry in the affected app repos' `docs/decisions.md`. (One historical exception:
   in Aug 2026 the original migrations 001–007 were consolidated into a 3-file
   baseline as part of a deliberate full-schema rebuild via
   `scripts/destroy-everything.sql`; the net schema was verified identical by
   old-vs-new pg_dump diff. From that baseline the additive rule applies again —
   `004_invite_activation.sql` is the first such additive migration.)

## Conventions

- **User guide is single-source**: every how-to lives in `help/guide.json` (schema in
  `help/README.md`; every text in `en`, `hi` and `hi-Latn`). Button names in steps must be the catalog labels and list their `keys`;
  never invent UI - read the feature code first. Edit `guide.json`, never the generated
  `help/guide.*.md`. The public help site (GitHub Pages) and the Android assistant context
  (`docs/assistant-context.md`) are built from it; screen ids are public URLs - never rename.

- **Fragments per namespace**: new feature strings go in
  `strings/fragments/<namespace>.{en,hi,hi-Latn}.json` — one fragment triple per feature namespace
  (e.g. `booking`, `web-auth`). This keeps parallel feature agents merge-conflict-free;
  never add feature keys to another feature's fragment or to the base catalog.
- **Descriptions matter**: every entry carries a `description` used by translators and
  the app repos' catalog-usage audits.
- **App-shell nav model is a cross-platform contract**: `docs/files-tab-design.md` D15 /
  §6 "Navigation" (revised 2026-09-29) — bottom bar = the member's visible modules only
  (Booking, Expenses, Inventory, Notes, Files; cap 5) and no bar/rail at all with fewer than
  two (amended 2026-11-30), the Menu opens from a title-bar
  kebab placed right of the sync indicator (`common.nav.menu`), sign-out lives only on the
  Menu identity row. Change it there first; both app repos then follow with an ADR.
- **Presentation rules shared by both apps** (e.g. metadata lines = small + monospace +
  muted, rendered only via each platform's `MetadataText`) live in
  `docs/ui-conventions.md`. Same process: change it there first, then each app with an ADR.
- **Other cross-platform behaviour contracts** live next to it: `docs/calendar-day-color.md`
  (day fill = most severe booking colour, never blended), `docs/reports-range-filter.md`
  (−12m/−3m/This month/+3m/+12m/Custom), `docs/expense-against-event.md` (Record expense
  from a booking card → event party `{EventTypeLabel} - {dd-MMM-yyyy} - {Customer}` with
  `parties.booking_id` (014) + per-expense `expenses.booking_id` (012); Show event; Expenses
  history on the card), `docs/invoice-layout.md` (change notes on
  top of `invoice/layout-spec.md`).
- **Shared-push coordination**: commit and push here **first**, then bump the submodule
  in each app repo. Always `git pull --ff-only` before pushing — both app tracks bump
  this repo and the remote may have advanced mid-task. Never force-push.
- Conventional Commits, imperative, ≤50-char subject (`feat(strings): …`,
  `feat(schema): …`, `feat(scripts): …`).
- Operational scripts live in `scripts/` (`cleanup-data.sql` for data rows —
  item photos/bills live in Google Drive and the only Storage bucket, `logos`,
  is setup, so there is no storage companion; `destroy-everything.sql` for a
  full schema drop + rebuild via `supabase db push`;
  `alter-drop-image-path.sql` converges an existing deployment on the final
  image architecture). One-time `alter-*.sql` scripts move to `scripts/archive/`
  once their change is folded into the baseline (see `scripts/archive/README.md`).
  Keep the header comments (what's
  kept vs deleted) accurate when editing. Event-type presets are seeded
  CLIENT-SIDE at business creation (both apps, from `event-types.json`); the
  booking import script backfills — migrations never seed them.
