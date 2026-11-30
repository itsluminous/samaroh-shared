# Hinglish (`hi-Latn`) - the third app language

**Decision (2026-10-25).** Samaroh ships a third UI language, **Hinglish**: Hindi grammar
written in Roman (Latin) letters with the everyday English nouns North-Indian users
actually say - "Payment record karein", "Stock update karein", "Invoice share karein". It
is a *register*, not a transliteration of the Hindi catalog: a Hinglish string is written
fresh from the English source, never by romanising `hi`.

## Locale tag: `hi-Latn`

| Surface | Value | Why |
|---|---|---|
| Catalog files | `strings/catalog.hi-Latn.json`, `strings/fragments/<ns>.hi-Latn.json` | `codegen/lib.mjs` already accepted `xx-Subtag` locale names |
| BCP-47 tag | `hi-Latn` (language `hi`, script `Latn`) | the standard, registry-defined tag for Hindi in Latin script - no private-use (`x-`) tag needed, so every platform understands it |
| Android resources | `values-b+hi+Latn/strings.xml` (written by `gen-android.mjs` via `androidValuesQualifier`) | a script subtag has no two-letter resource qualifier, so Android's BCP-47 form `b+<lang>+<Script>` is required. Needs API 24+; `samaroh-android` `minSdk` is 26. `LocaleListCompat.forLanguageTags("hi-Latn")` / `Locale.forLanguageTag("hi-Latn")` resolve to this directory, and AGP's `generateLocaleConfig` advertises it in the Android 13+ per-app language picker |
| Web (next-intl) | `messages/hi-Latn.json`, routes `/hi-Latn/…` | next-intl accepts arbitrary BCP-47 strings in `routing.locales`; `hasLocale` / the cookie handle it unchanged |
| Help site | `https://itsluminous.github.io/samaroh-shared/help/hi-Latn/<screenId>.html`, `help/guide.hi-Latn.md`, `help/gemini/saved-info.hi-Latn.md` | directory = tag, like `en/` and `hi/` |
| Catalog keys naming the language | `settings.language.name_hi_latn`, `common.language.hi_latn` = `Hinglish` (identical value in every locale, same pattern as `name_en` / `name_hi`) | keys are `snake_case`, so the tag's hyphen becomes `_`. Display name is "Hinglish" (what users call it), not CLDR's "Hindi (Latin)", which would suggest a romanised `hi` |

Rejected: a private tag such as `x-hinglish` (Android/ICU/next-intl would not treat it as
Hindi; no `b+` directory possible), and `hi-IN-Latn`-style region tags (the region adds
nothing - every Hindi catalog here is for India).

### App-repo pitfalls (for the Android / web bumps)

- Android `LocaleManager.supportedLocales` must list `"hi-Latn"` **after** `"hi"`, and any
  `selectedTag?.startsWith(tag)` comparison in the language picker must become an exact
  tag match - `"hi-Latn".startsWith("hi")` is `true` and would tick the Hindi row.
- `locales_config.xml` needs `<locale android:name="hi-Latn"/>`.
- Web `routing.locales` becomes `['en', 'hi', 'hi-Latn']`; anywhere the code does
  `locale === 'hi' ? … : …` for display names must gain the third branch.
- Devanagari-capable invoice fonts are still needed for `hi`; Hinglish renders with the
  Latin font.

## Validation contract

- `scripts/validate-catalogs.mjs` check 7: a value in a `-Latn` locale must not contain
  Devanagari - unless it is identical to the canonical (`en`) value, which is how the
  own-script language names (`हिन्दी`) stay locale-invariant.
- `scripts/validate-help.mjs`: every `hi-Latn` title/summary/step must be present, must
  contain the exact `hi-Latn` catalog label for each key in `keys`, and may contain
  Devanagari only inside such a label.
- Key parity, placeholder parity and plural shape apply to `hi-Latn` exactly as to `hi`.
- `scripts/test-catalogs.mjs` covers the `-Latn` rules and the `values-b+hi+Latn/` output.

## Style guide

Write for the owner of a marriage hall who texts in Hinglish every day.

1. **Polite `aap` register, always.** Imperatives end in `-ein`: *karein, chunein, likhein,
   kholein, dekhein, hatayein, dein*. Never *kar, karo, karna*.
2. **English nouns stay English** when that is what people say: Booking, Payment, Invoice,
   Stock, Item, Folder, File, Settings, Reports, Members, Account, Notification, Backup,
   Sync, Date, Amount, Total, Status, Permission, Download, Upload, Share, Edit, Delete,
   Cancel, Save, Search, Sort, Theme, Colour, Icon, Photo, Camera, Gallery, PDF, UPI,
   Cash, Cheque, Bank transfer, WhatsApp, Google Drive.
3. **Hindi for grammar, connectives and the words everyone says in Hindi**: *mein, par,
   se, ke liye, ya, aur, phir, abhi, baad mein, pehle, wapas, naya/nayi, koi … nahi, sab,
   har, kuch, yeh/woh, is/us, kaise, kahan, kab*.
4. **Fixed spellings** (do not vary): *hai, hain, nahi, karein, chunein, kholein, likhein,
   dekhein, hatayein, phir se, ke liye, baad mein, abhi, kuch, sab, yeh, woh, aur, bhi,
   wapas, jaayein, jaata/jaati/jaate, ho gaya/gayi, mila/mile, diya, baaki, mahina/mahine,
   din, saal, naam, khali, saari/saare, nayi/naya, pehla/pehli, doosra/doosri, sirf,
   zyada, kam, poora/poori, apna/apni/apne*.
5. **No Devanagari** anywhere in a `hi-Latn` file (validator-enforced), no diacritics,
   no capitalised Hindi words mid-sentence except sentence starts and proper nouns.
6. **Placeholders and plurals are identical to `en`** (names, `{count, plural, …}` shape);
   Hindi word order is free to move them: `{name} ne {date} ko add kiya`.
7. **Short labels may equal English** (`Booking`, `Settings`, `Cash`). That is correct
   Hinglish, not an untranslated string - the validator deliberately does not require a
   difference from `en`.
8. **Help steps name buttons exactly as the `hi-Latn` catalog spells them** (the
   validator checks `keys`), and write "tap karein" for tap, "dabakar rakhein" for
   press-and-hold, "upar right" / "neeche right" for positions.

## Terminology table

Use these consistently in catalogs and the guide (the validator cannot check vocabulary).

| English | Hinglish | Notes |
|---|---|---|
| due / outstanding / balance due | **baaki** | `Baaki`, `Baaki amount`, `Baaki payments` (report) |
| paid / received (by you) | **mila / mile** | `Mila` label, `Aapko mila`, `Advance mila` |
| gave / paid out | **diya** | `Aapne diya` |
| party (ledger counterparty) | **party / parties** | never "vyakti" |
| customer | **customer** | |
| expense(s) | **kharcha / kharche** | tab = `Kharche`; `Kharcha record karein` |
| booking | **booking / bookings** | |
| tentative | **Tentative** | |
| confirmed | **Confirm** | status chip |
| completed | **Ho gaya** | status; notes: `Complete` |
| cancelled | **Cancel** | status chip; action `Booking cancel karein` |
| record (a payment / expense / transaction) | **… record karein** | |
| add | **add karein** | `Booking add karein`; new item: `Naya/Nayi …` |
| remove (stock) | **Nikaalein** | inventory `Add` vs `Nikaalein` |
| remove / clear (an attachment, block, time) | **hatayein** | `Block hatayein`, `Photo hatayein` |
| delete | **Delete karein** | permanent: `Hamesha ke liye delete karein` |
| restore | **restore karein** | |
| edit / rename | **edit karein / naam badlein** | |
| save / cancel / close | **Save karein / Cancel / Band karein** | |
| retry | **Phir se try karein** | |
| back | **Wapas** | |
| yes / no | **Haan / Nahi** | |
| today / this month / this year | **Aaj / Is mahine / Is saal** | all time = `Ab tak ka sab` |
| start date / end date | **Shuru hone ki date / Khatam hone ki date** | |
| language | **Bhasha** | `Bhasha chunein`; language names stay own-script |
| current stock / item list | **Abhi ka stock / Item list** | web: `Master list` |
| no … yet (empty states) | **Abhi koi … nahi** | |
| signed in / signed out | **Sign in hain / Sign out hain** | actions `Sign in karein` / `Sign out karein` |
| synced / pending | **Sync ho gaya / Pending** | `Sync ka wait` for queued items |
| offline | **Offline** | `Offline - changes baad mein sync honge` |
| Help / Show me / Help for this screen | **Help / Mujhe dikhayein / Is screen ki help** | "Help for this screen" unused since 2026-11-30 (help moved into the Menu) |
| more options (kebab) | **Aur options** | |
| wedding / engagement | **Shaadi / Engagement** | other event types keep their names (Tilak, Lagan, Muh Dikhayi, Birthday …) |
