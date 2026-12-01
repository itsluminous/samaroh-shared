# Samaroh - User guide

Samaroh app (Android aur web) mein roz ke kaam kaise karein. Buttons ke naam bilkul waise hi likhe hain jaise app mein dikhte hain. help/guide.json se banaya gaya - haath se na badlein.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/index.html

## Vishay-soochi

- [App mein ghoomna-phirna](#app_shell)
- [Booking calendar](#booking_calendar)
- [Booking form (booking add ya edit karein)](#booking_form)
- [Booking card](#booking_card)
- [Payment record karne ka form](#record_payment)
- [Kharche - parties ki list](#expenses_home)
- [Party ka ledger](#expenses_ledger)
- [Kharcha add karein (ledger entry form)](#add_expense)
- [Inventory - abhi ka stock](#inventory_stock)
- [Item list (master list)](#inventory_masterlist)
- [Item page (transaction history)](#inventory_item)
- [Notes aur checklists](#notes)
- [Files](#files)
- [Menu](#menu)
- [Settings](#settings)
- [Members (staff aur permissions)](#members)
- [Reports](#reports)
- [Sign in aur pehli baar ka setup](#sign_in)

<a id="app_shell"></a>

## App mein ghoomna-phirna

Neeche ki bar mein main sections hain: Booking, Kharche, Inventory, Notes aur Files (sirf ek section ki permission ho to bar nahin dikhti). Menu (settings, reports, members, help) upar right ke teen-dot button se khulta hai. Doosre business par jaane ke liye upar left mein business ka naam tap karein. Phone par bahut se buttons sirf icon hain - kisi bhi icon ko dabakar rakhein, uska naam dikh jaata hai.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/app_shell.html

### Booking, Kharche, Inventory, Notes ya Files par jaayein

1. Screen ke neeche ki bar dekhein.
2. Calendar ke liye Booking, paise ke ledger ke liye Kharche, stock ke liye Inventory, notes ke liye Notes, ya documents ke liye Files tap karein.
3. Sirf woh sections dikhte hain jinki permission aapke paas hai. Koi section na dikhe to owner se poochein.
4. Agar aap sirf ek hi section use kar sakte hain, to bar dikhti hi nahin: app seedha usi section par khulta hai, aur Menu ab bhi upar right ka teen-dot button hai.
5. Web par, tab Menu mein sabse upar ‘Aur’ heading ke neeche aapka section dikhta hai - wapas jaane ke liye us par tap karein. *(web)*
6. Phone par, apne section par wapas jaane ke liye Menu mein upar left ka back arrow (Band karein) tap karein. *(phone)*

### Menu kholein (settings, reports, members, help)

1. Screen ke upar right mein, cloud sync icon ke bagal mein, Menu naam ka teen-dot button tap karein.
2. Menu mein Settings, Reports, Members, Help aur About hain.

### Pata karein ki koi icon button kya karta hai *(Sirf phone app mein)*

1. Icon ko dabakar rakhein (ungli na uthayein) - lagbhag ek second.
2. Button ke naam ka ek chhota message dikhta hai, jaise Payment record karein.

### Jis screen par hain uski help lein

1. Screen ke upar right mein, cloud sync icon ke bagal mein, Menu naam ka teen-dot button tap karein.
2. Computer par, jahan sections ki list left mein ho, iske bajaye us list ki aakhri row Menu par tap karein. *(web)*
3. Help par tap karein. Guide usi screen ke section par khulta hai jis par aap the. Steps dekhne ke liye kisi kaam par tap karein.
4. Kisi kaam ke neeche Mujhe dikhayein tap karein, app aapko us screen par le jaata hai jahan se woh kaam shuru hota hai.
5. Agar Menu kisi doosri screen se nahin khola gaya, to Help guide ki shuruaat se khulta hai. Usmein kabhi bhi Help mein search karein box se search karein.

### Bina internet kaam karein

1. Bina internet bhi aap bookings, payments aur kharche add karte reh sakte hain. Ek banner dikhta hai: Offline - changes baad mein sync honge.
2. Internet wapas aane par sab apne aap upload ho jaata hai. Check karne ke liye Menu, phir Settings, phir Sync status kholein.

### Doosre business par jaayein

1. Upar left mein business ka naam tap karein. Business badlein list khulti hai.
2. List mein woh saare business hain jinke aap owner hain ya jinmein aap member hain. Jo abhi khula hai us par Current likha hota hai.
3. Jo invitations aapne abhi accept nahi kiye, woh Naya business banayein ke upar Invitations mein dikhte hain. Woh business apne account mein jodkar kholne ke liye Accept karke join karein tap karein.
4. Jo business chahiye us par tap karein. App use khol deta hai, aur bookings, kharche aur stock ab usi business ke dikhte hain.
5. Doosre business ke jo changes abhi sync hone baaki hain, woh bane rehte hain. Internet hone par woh apne aap upload ho jaate hain.

### Ek aur business banayein

1. Business badlein kholne ke liye upar left mein business ka naam tap karein.
2. Naya business banayein tap karein. Yeh hamesha list ki aakhri row hoti hai.
3. Guest mode mein pehle sign in karne ko kaha jaata hai, kyunki naye business ke liye account chahiye. *(web)*
4. Business ka naam aur Owner ka naam bharein, phir Business banayein tap karein.
5. Naya business khul jaata hai aur aap uske owner hain. Aapke baaki business Business badlein list mein bane rehte hain.

<a id="booking_calendar"></a>

## Booking calendar

Booking tab mein mahine ka calendar dikhta hai. Rangeen dinon par bookings hain; calendar ke neeche ki list mein is mahine ki bookings hain, mile aur baaki paise ke saath. Bookings dekhne ya add karne ke liye kisi din par tap karein.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/booking_calendar.html

### Doosra mahina dekhein

1. Mahine ke naam ke bagal ke arrows use karein: left mein Pichhla mahina, right mein Agla mahina. Phone par aap calendar ko side mein swipe bhi kar sakte hain.
2. Kisi bhi mahine par jaane ke liye mahine ke naam par tap karein (Mahina chunein).

### Booking kholein (booking card)

1. Calendar par rangeen din tap karein, ya calendar ke neeche list mein booking par tap karein.
2. Agar us din ek se zyada bookings hain, to ek list khulti hai - jo chahiye us par tap karein.
3. Booking card khulta hai: customer, dates, amounts aur Payment record karein, Invoice jaise buttons ke saath.

### Nayi booking add karein

*Permission chahiye: `booking.create`*

1. Calendar par koi khali din tap karein, ya neeche right ka gol plus button (Booking add karein) tap karein.
2. Agar us din pehle se booking hai, to ek list khulti hai - uske neeche Naya event add karein tap karein.
3. Booking form bharein (Booking form page dekhein) aur Save karein tap karein.

### Dates block karein (koi booking nahi)

*Permission chahiye: `booking.edit`*

1. Calendar ke upar teen-dot button (Aur options) tap karein.
2. Dates block karein tap karein.
3. Shuru hone ki date aur Khatam hone ki date chunein, chahein to Reason likhein, aur Save karein tap karein.
4. Block hatane ke liye blocked din par tap karein aur Block hatayein tap karein.

### Saari bookings list mein dekhein

1. Calendar ke upar teen-dot button (Aur options) tap karein.
2. Events view tap karein. Saari bookings list mein dikhti hain, aaj ki pehle. Calendar par wapas jaane ke liye Month view tap karein.

### Calendar par payment reminder ka jawab dein *(Sirf phone app mein)*

*Permission chahiye: `booking.record_payment`*

1. Event ke baad Pending confirmations naam ka card poochta hai ki customer ne payment di ya nahi. Poora baaki aa gaya ho to Haan, poore tap karein.
2. Mili hui amount likhne ke liye Kuch mile… tap karein, ya baad mein phir yaad dilane ke liye Abhi nahi.

<a id="booking_form"></a>

## Booking form (booking add ya edit karein)

Yeh form hai jahan aap customer ki details, event ka type, dates aur amounts likhte hain. Baaki amount apne aap nikal jaata hai: Total amount minus Advance mila.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/booking_form.html

### Booking bharein

1. Customer ka naam (zaroori) aur Phone number likhein. Phone par type karne ki jagah Contacts se chunein tap kar sakte hain.
2. Event ka type chunein (shaadi, birthday waghera). Apna Event ka naam aur Icon likhne ke liye Custom chunein.
3. Shuru hone ki date aur Khatam hone ki date set karein. Khatam hone ki date shuru hone ki date se pehle nahi ho sakti.
4. Total amount aur Advance mila likhein. Baaki (apne aap calculate) line apne aap update hoti hai.
5. Status set karein: Tentative (abhi final nahi) ya Confirm.
6. Optional: Notes, calendar ke liye Colour, aur Invoice number (khali chhodein to apne aap banega).
7. Save karein tap karein. Agar us date par pehle se booking hai, to app warn karta hai - Phir bhi save karein ya Wapas jaayein tap karein.

### Purani booking badlein

*Permission chahiye: `booking.edit`*

1. Booking card kholein (calendar par booking tap karein).
2. Edit karein tap karein (phone par pencil icon). Form Booking edit karein title ke saath khulta hai.
3. Jo badalna hai badlein aur Save karein tap karein.

### Form mein security deposit, booking source aur event time nahi dikh rahe

*Permission chahiye: `settings.manage_business`*

1. Yeh optional fields hain. Menu, phir Settings, phir Booking form ke fields kholein.
2. Security deposit, Booking kahan se aayi ya Event ka time on karein. Phir yeh booking form mein dikhte hain.

<a id="booking_card"></a>

## Booking card

Ek booking poori detail mein: customer aur phone, dates, Total, Mila aur Baaki, payment history aur kharche ki history. Neeche ke buttons se aap payment record kar sakte hain, kharcha record kar sakte hain, invoice bana sakte hain, WhatsApp reminder bhej sakte hain, edit ya cancel kar sakte hain. Phone par yeh buttons icon hain - kisi ko dabakar rakhein, naam dikh jaata hai.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/booking_card.html

### Customer se mili payment record karein

*Permission chahiye: `booking.record_payment`*

1. Calendar se booking card kholein.
2. Payment record karein tap karein (phone par: card ke neeche rupee ₹ icon).
3. Amount likhein, Date check karein, Method chunein (Cash, UPI, Bank transfer, Cheque ya Other) aur Save karein tap karein.
4. Payment record ho gayi message dikhta hai aur Baaki amount kam ho jaata hai.

### Galti se daali payment hatayein

*Permission chahiye: `booking.record_payment`*

1. Booking card par Payment history ke neeche payment dhundhein.
2. Uske bagal ka dustbin icon (Payment delete karein) tap karein, phir Payment delete karein se confirm karein.
3. Baaki phir se calculate hota hai. Yeh wapas nahi ho sakta - zaroorat ho to payment phir se record karein.

### Invoice (bill) banayein aur share karein

*Permission chahiye: `booking.generate_invoice`*

1. Booking card kholein aur Invoice tap karein (phone par: printer icon).
2. Bill PDF file ke roop mein bhejne ke liye (WhatsApp, email waghera) PDF share karein chunein, ya saadhe message ke roop mein bhejne ke liye Text mein share karein.
3. Jis app ya contact ko bhejna hai woh chunein.

### WhatsApp par payment reminder bhejein

1. Booking card kholein aur WhatsApp tap karein (phone par: share icon).
2. WhatsApp ek taiyaar message ke saath khulta hai jismein customer, event aur Baaki amount likha hota hai. WhatsApp mein send tap karein.

### Customer ko call karein

1. Booking card par customer ke number ke bagal ka phone icon (Call karein) tap karein.

### Is event ka kharcha record karein

*Permission chahiye: `expenses.create`*

1. Booking card kholein aur Kharcha record karein tap karein (phone par: wallet icon).
2. Kharche ka form Kharche section mein khulta hai, event pehle se bhara hua. Amount (₹) likhein, chahein to bill ki photo lagayein, aur Save karein tap karein.
3. Kharcha phir card par Kharche ki history ke neeche dikhta hai.

### Booking cancel karein

*Permission chahiye: `booking.delete`*

1. Booking card kholein aur laal Booking cancel karein button tap karein.
2. Confirm karein. Booking cancel mark ho jaati hai aur date phir se khali ho jaati hai. Yeh delete nahi hoti - aap ise baad mein bhi dhundh sakte hain.

### Cancel booking wapas layein, ya hamesha ke liye delete karein

*Permission chahiye: `booking.edit`*

1. Cancel booking kholein (list mein woh kati hui dikhti hai).
2. Ise phir se active karne ke liye hara Booking restore karein button tap karein.
3. Ya har device se hatane ke liye Hamesha ke liye delete karein tap karein. Yeh wapas nahi ho sakta.

<a id="record_payment"></a>

## Payment record karne ka form

Woh chhota form jo booking card par Payment record karein tap karne par khulta hai: Amount, Date, Method aur Notes.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/record_payment.html

### Payment bharein

1. Amount: mile hue rupaye likhein. Poora Baaki amount pehle se suggest hota hai - customer ne kam diya ho to badal dein.
2. Date: aaj ki bhari hoti hai. Doosra din chunne ke liye us par tap karein.
3. Method: Cash, UPI, Bank transfer, Cheque, Other mein se ek tap karein.
4. Notes optional hain. Save karein tap karein. Bina save kiye band karne ke liye Cancel tap karein.

<a id="expenses_home"></a>

## Kharche - parties ki list

Kharche tab ek ledger hai, party-wise (party matlab supplier, worker ya koi bhi jiske saath aapka len-den hai). Har row mein party aur kitna Aapne diya ya Aapko mila dikhta hai. Ledger kholne ke liye party par tap karein.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/expenses_home.html

### Party dhundhein

1. Upar ke search box (Naam se search karein) mein naam likhein. *(phone)*
2. Upar ke search box (Parties search karein) mein naam likhein. *(web)*
3. Ledger kholne ke liye party ki row tap karein.

### Nayi party add karein

*Permission chahiye: `expenses.manage_parties`*

1. Neeche right ka gol plus button (Party add karein) tap karein.
2. Naam likhein. Phone (optional) type kar sakte hain ya Contacts se chunein se le sakte hain. *(phone)*
3. Naam aur Phone (optional) likhein. *(web)*
4. Business wale sawaal ka jawab dein: party business ke liye hai to Haan, personal kharcha hai to Nahi. Personal parties business reports se bahar rehti hain.
5. Save karein tap karein. Agar us naam ki party pehle se hai, to app purani wali khol deta hai.

### Is mahine, is saal ya ab tak ka total dekhein *(Sirf phone app mein)*

1. List ke upar Is mahine, Is saal ya Ab tak ka sab tap karke Aapne diya / Aapko mila ke totals badlein.

### List sort karein *(Sirf phone app mein)*

1. Sort karein tap karein aur Last update, Naam (A se Z) ya Naam (Z se A) chunein.

<a id="expenses_ledger"></a>

## Party ka ledger

Ek party ki saari entries, nayi pehle, chalte balance ke saath. Neeche do bade buttons: Aapne diya ₹ (jo paisa aapne diya) aur Aapko mila ₹ (jo paisa aapko mila). Entry ke teen-dot se aap use edit ya delete kar sakte hain.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/expenses_ledger.html

### Diya ya mila paisa record karein

*Permission chahiye: `expenses.create`*

1. Kharche ki list se party ka ledger kholein.
2. Aapne unhe diya ho to Aapne diya ₹ (laal) tap karein, unhone aapko diya ho to Aapko mila ₹ (hara).
3. Form bharein (Amount, Date, Notes, bill ki photo) aur Save karein tap karein. Kharcha add karein page dekhein.

### Entry badlein ya delete karein

*Permission chahiye: `expenses.edit`*

1. Entry ke teen-dot (Entry ke options) tap karein.
2. Amount, date ya notes badalne ke liye Edit karein tap karein, phir Save karein.
3. Entry hatane ke liye Delete karein tap karein aur confirm karein. Balance phir se calculate hota hai.

### Entry ke saath laga bill dekhein

1. Entry par bill ki chhoti picture (Laga hua invoice) tap karein. Woh full screen khulti hai. *(phone)*
2. Entry par attachment chip tap karein. Woh Google Drive mein khulta hai (Google Drive mein khulega). *(web)*
3. Agar bill upload ka wait dikhaye, to Settings mein apna Google account connect karein taaki bills Google Drive mein save hon.

### Kharcha jis booking ka hai woh kholein

1. Booking card se record ki gayi entries par ek event chip hota hai. Us booking par jaane ke liye Event dikhayein tap karein.

### Party ka naam badlein ya delete karein

*Permission chahiye: `expenses.manage_parties`*

1. Ledger ke upar right mein teen-dot (Party ke options) tap karein.
2. Naam, phone ya business Haan/Nahi badalne ke liye Party edit karein tap karein, phir Save karein.
3. Party aur uski SAARI entries aur bills hatane ke liye Party delete karein tap karein. Yeh wapas nahi ho sakta.

<a id="add_expense"></a>

## Kharcha add karein (ledger entry form)

Woh form jo Aapne diya ₹ / Aapko mila ₹ se ya booking card par Kharcha record karein se khulta hai. Amount likhein, date check karein, aur bill ki photo lagayein. Bill ki photos sirf phone se lag sakti hain; woh aapki Google Drive mein rehti hain.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/add_expense.html

### Entry bharein

1. Amount (₹) likhein - sirf number.
2. Date aaj ki hai; badalne ke liye us par tap karein.
3. Notes: paisa kis liye tha (optional).
4. Save karein tap karein. Entry ledger ke upar dikhti hai.

### Bill ki photo ya PDF lagayein

1. Invoice attach karein ke neeche abhi photo lene ke liye Camera, phone se photo chunne ke liye Gallery, ya PDF file chunne ke liye PDF tap karein. *(phone)*
2. Zyada se zyada 4 files lag sakti hain. Save karne se pehle hatane ke liye thumbnail par X tap karein. *(phone)*
3. Pehli baar app poochta hai Invoices ka backup Google Drive mein lein? Bills apni Drive mein safe rakhne ke liye Google connect karein tap karein, ya baad mein decide karne ke liye Baad mein. *(phone)*
4. Web par bills nahi lag sakte - form kehta hai Bills mobile app se attach karein. Uske liye phone use karein. *(web)*

<a id="inventory_stock"></a>

## Inventory - abhi ka stock

Inventory tab mein har item aur abhi kitna stock hai dikhta hai. Transaction record karein se stock add ya nikaalein. Item list (master list) mein items ke naam, units aur photos rehte hain.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/inventory_stock.html

### Stock add karein ya nikaalein (ginti update karein)

*Permission chahiye: `inventory.create`*

1. Neeche right ka gol plus button (Transaction record karein) tap karein. *(phone)*
2. Transaction record karein button tap karein. *(web)*
3. Item mein naam likhna shuru karein aur suggestions se item chunein. Abhi ka stock dikhta hai.
4. Add (stock aaya) ya Nikaalein (stock use hua ya bika) chunein.
5. Quantity aur Unit price (ek unit ka daam) likhein. Notes optional hain.
6. Save karein tap karein. Stock se zyada nahi nikaal sakte.

### Kisi item ka stock check karein

1. Upar ke Items search karein box mein naam likhein. *(phone)*
2. Upar ke Items search karein box mein naam likhein. *(web)*
3. Row mein quantity unit ke saath dikhti hai. Item ki poori history dekhne ke liye row tap karein.

### Item list (master list) kholein

1. Inventory screen ke upar right mein list icon (Item list) tap karein. Wapas aane ke liye phir tap karein (Abhi ka stock). *(phone)*
2. Inventory page ke upar Master list button tap karein. *(web)*

<a id="inventory_masterlist"></a>

## Item list (master list)

Saare items ke naam unki unit (pieces, kg, litre…) aur photo ke saath. Item yahan ek baar add karein; uske baad sirf uski transactions record karein.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/inventory_masterlist.html

### Naya item add karein

*Permission chahiye: `inventory.manage_master_items`*

1. Item list kholein (Inventory - abhi ka stock dekhein).
2. Neeche right ka gol plus button tap karein. Item add karein form khulta hai. *(phone)*
3. Item add karein button tap karein. *(web)*
4. Naam likhein. Agar aisa naam pehle se hai to app dikhata hai Kya aapka matlab inmein se koi tha? - duplicate banane ki jagah suggestion tap karein. *(phone)*
5. Naam likhein. Agar aisa naam pehle se hai to app dikhata hai Aise items pehle se hain: - duplicate banane ki jagah wahi chunein. *(web)*
6. Unit chunein (Pieces, Kg, Litre, Boxes… ya apni likhne ke liye Custom). *(phone)*
7. Unit chunein (Pieces, Kg, Litre ya Custom…). *(web)*
8. Optional: item ki picture lagane ke liye Photo chunein tap karein (sirf phone par). *(phone)*
9. Save karein tap karein.

### Item ka naam, unit ya photo badlein

*Permission chahiye: `inventory.manage_master_items`*

1. Item list mein item (ya uska Edit karein action) tap karein.
2. Naam, Unit ya photo (Photo hatayein / Photo chunein) badlein aur Save karein tap karein. *(phone)*
3. Naam ya Unit badlein aur Save karein tap karein. Photos phone se badalti hain (Photos mobile app se add karein). *(web)*

### Item delete karein

*Permission chahiye: `inventory.manage_master_items`*

1. Item kholein aur Delete karein tap karein, phir confirm karein.
2. Jis item ki transactions pehle se hain woh delete nahi ho sakta - pehle item page se uski transactions delete karein.

<a id="inventory_item"></a>

## Item page (transaction history)

Stock list mein item tap karne par khulta hai: abhi ki quantity, total value aur har Add / Nikaalein transaction. Yahan se aap transaction theek ya delete kar sakte hain, ya item edit aur delete kar sakte hain.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/inventory_item.html

### Transaction theek karein ya delete karein

*Permission chahiye: `inventory.edit`*

1. Transaction history ke neeche transaction ke teen-dot (Transaction ke options) tap karein. *(phone)*
2. Transaction history ke neeche transaction ke teen-dot (Transaction ke options) tap karein. *(web)*
3. Quantity, price, date ya notes badalne ke liye Edit karein tap karein, phir Save karein. Hatane ke liye Delete karein tap karein aur confirm karein.
4. Stock phir se calculate hota hai. Jo change stock ko kabhi bhi zero se neeche le jaaye, woh nahi hota.

### Item ko uske page se edit ya delete karein *(Sirf phone app mein)*

*Permission chahiye: `inventory.manage_master_items`*

1. Upar right ke teen-dot (Aur options) tap karein.
2. Item edit karein ya Item delete karein tap karein.

<a id="notes"></a>

## Notes aur checklists

Team ke saath share hone wale quick notes aur tick karne wali checklists. Pinned notes upar rehte hain. Delete kiye notes 30 din tak Trash mein rehte hain.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/notes.html

### Naya note likhein

*Permission chahiye: `notes.create`*

1. Notes screen ke neeche Naya note tap karein.
2. Title aur note ka text likhein. Optional: Color aur Tags chunein. *(phone)*
3. Title aur note ka text likhein. Optional: Color aur Tags chunein. *(web)*
4. Save karein tap karein.

### Checklist banayein aur items tick karein

*Permission chahiye: `notes.create`*

1. Notes screen ke neeche Nayi checklist tap karein.
2. Title likhein, phir har line ke liye Item add karein tap karein. Save karein tap karein. *(phone)*
3. Title likhein, phir har line ke liye Item add karein tap karein. Save karein tap karein. *(web)*
4. Baad mein checklist kholein aur item ke bagal ke box par tap karke tick karein. Sab ho jaaye to Complete mark karein tap karein.

### Note upar rakhein (pin)

*Permission chahiye: `notes.edit`*

1. Note kholein aur Pin karein tap karein. Woh Pinned section mein chala jaata hai. Wapas karne ke liye Unpin karein tap karein.

### Note dhundhein; complete notes ya trash dekhein

1. Notes search karein box mein likhein - yeh title, text aur tags mein search karta hai.
2. Upar left ki menu lines (Notes menu kholein) tap karke Notes, Complete aur Trash ke beech badlein, ya tag se filter karein.

### Note delete karein, ya Trash se wapas layein

*Permission chahiye: `notes.edit`*

1. Note kholein aur Delete karein tap karein. Woh Trash mein chala jaata hai aur 30 din baad hat jaata hai.
2. Wapas laane ke liye notes menu se Trash kholein, note kholein aur Restore karein tap karein. Hamesha ke liye delete karein use turant hata deta hai.

### Note share karein

1. Note kholein aur Share karein tap karein. Phone par share sheet khulti hai (WhatsApp, email…); web par text copy ho jaata hai.

### Tags ka naam badlein ya delete karein

*Permission chahiye: `notes.edit`*

1. Notes menu (upar left) kholein aur Tags manage karein tap karein.
2. Tag ke bagal Tag ka naam badlein ya Tag delete karein tap karein. Tag delete karne se notes kabhi delete nahi hote.

<a id="files"></a>

## Files

Aapke business ki shared file almari: folders aur files (contracts, menus, photos, PDFs) jo Google Drive mein rehti hain aur team ko dikhti hain. Upar ka path (Saari files › …) batata hai aap kahan hain.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/files.html

### File upload karein

*Permission chahiye: `files.upload`*

1. Jis folder mein file jaani hai woh kholein (folder tap karein; Saari files sabse upar hai).
2. Neeche right ka gol upload button (Upload karein) tap karein. *(phone)*
3. Upar Upload karein button tap karein. *(web)*
4. Pehli baar app Google Drive connect karein poochta hai - Connect karein tap karein. Files aapki Google Drive mein rehti hain.
5. Phone ya computer se ek ya zyada files chunein. Har file 25 MB se chhoti honi chahiye. Ek message upload confirm karta hai.

### WhatsApp par aayi file Files mein save karein *(Sirf phone app mein)*

*Permission chahiye: `files.upload`*

1. WhatsApp (ya kisi bhi app) mein file kholein aur uska share button tap karein.
2. Samaroh mein save karein chunein, phir Files mein save karein.
3. Folder chunein (Kahan save karein?) aur Yahan upload karein tap karein.

### Naya folder banayein

*Permission chahiye: `files.manage_folders`*

1. Jis folder ke andar banana hai woh kholein, phir upar right ka new-folder icon (Naya folder) tap karein.
2. Folder ka naam likhein aur Save karein tap karein.

### File kholein ya download karein

1. Kholne ke liye file tap karein. Pictures app ke andar khulti hain; baaki files phone ke matching app mein khulti hain.
2. Aur options ke liye file ko dabakar rakhein: Kholein, Google Drive mein kholein, Link copy karein, Download karein. *(phone)*
3. Aur options ke liye file ke teen-dot tap karein: Kholein, Google Drive mein kholein, Link copy karein, Download karein. *(web)*

### File ya folder ka naam badlein, move karein ya delete karein

*Permission chahiye: `files.manage_folders`*

1. File ya folder ko dabakar rakhein (phone) ya uske teen-dot tap karein (web).
2. File ka naam badlein / Folder ka naam badlein tap karein, naya naam likhein aur Save karein tap karein.
3. Move karein… tap karein, destination folder chunein (Kahan move karein?) aur Move karein tap karein.
4. File delete karein / Folder delete karein tap karein aur confirm karein. Yeh har member ke liye hat jaata hai aur wapas nahi aa sakta.

### Folder sirf kuch members ko kholne dein

*Permission chahiye: `files.manage_folders`*

1. Folder ko dabakar rakhein (phone) ya uske teen-dot tap karein (web), phir Access manage karein tap karein.
2. Files access wale sab ya Sirf chune hue members chunein aur members tick karein. Save karein tap karein. Folder par Restricted badge dikhta hai.

### File dhundhein

1. Files aur folders search karein box mein naam ka hissa likhein. Results mein har file ka folder bhi dikhta hai.

<a id="menu"></a>

## Menu

Upar right ke teen-dot button se khulta hai. Dikhata hai kaun sign in hai, phir Settings, Reports, Members aur About. Sign out upar identity row par hai.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/menu.html

### Menu mein kya hai

1. Settings - Bhasha, theme, reminders, backup.
2. Reports - Charts aur summaries.
3. Members - Staff ko invite karein aur permissions set karein.
4. About - Version aur licenses.
5. Help - Har screen kaise use karein, step by step. Har kaam ke saath Mujhe dikhayein button hai jo aapko sahi screen par le jaata hai.
6. Upar ka Menu search karein box koi bhi setting naam se dhundh deta hai.

### Sign out karein

1. Menu mein, jis row par Sign in hain likha hai, us par Sign out karein tap karein.
2. Confirm karein. Aapka data aapke account mein safe rehta hai. Kuch changes abhi sync na hue hon to app warn karta hai - pehle internet se connect karein.

<a id="settings"></a>

## Settings

Menu, phir Settings. Bhasha aur theme, business profile (naam, address, logo), booking form ke fields, event types, Google account, backup, image quality, reminders aur sync status.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/settings.html

### Bhasha badlein (English / Hindi / Hinglish)

1. Menu, phir Settings, phir Bhasha kholein.
2. English, हिन्दी ya Hinglish tap karein. Phone par aap Device ki bhasha use karein bhi chun sakte hain.

### Light ya dark look

1. Menu, phir Settings, phir Theme kholein, aur Light, Dark ya System chunein.

### Business ka naam, address ya logo badlein

*Permission chahiye: `settings.manage_business`*

1. Menu, phir Settings, phir Business profile kholein.
2. Business ka naam, Owner ka naam, Address ya Invoice prefix edit karein aur Save karein tap karein. Yeh invoices par dikhte hain.
3. Nayi logo picture chunne ke liye Logo badlein tap karein (sirf phone par). *(phone)*

### Event types add ya badlein (shaadi, birthday…)

*Permission chahiye: `settings.manage_business`*

1. Menu, phir Settings, phir Event types kholein.
2. Add karne ke liye plus button tap karein (Naya event type): Naam likhein, Icon aur Colour chunein. Kiske liye ke neeche Bookings ke liye chunein, ya calendar par sirf din mark karne ke liye Sirf marker.
3. Edit karne ke liye kisi purane type par tap karein. Upar le jaayein / Neeche le jaayein se booking form mein order badalta hai.

### Google account connect ya disconnect karein (Drive, Calendar)

1. Menu, phir Settings, phir Google account kholein.
2. Google account link karein tap karein aur apna Google account chunein. Phir bills, item ki photos aur files aapki Google Drive mein save hoti hain. Disconnect karne ke liye Unlink karein tap karein.
3. Bookings Google Calendar mein bhi bhejne ke liye Google Calendar sync on karein. *(phone)*

### Data ka backup lein *(Sirf phone app mein)*

1. Menu, phir Settings, phir Backup kholein. Abhi backup lein tap karein.
2. Backup kitni baar ke neeche Roz, Har hafte, Har mahine ya Sirf manual chunein. Backups aapki Google Drive mein jaate hain (pehle Google connect karein). Sirf owner backup le sakta hai.

### Booking reminders (notifications) *(Sirf phone app mein)*

1. Menu, phir Settings, phir Booking reminders kholein.
2. Chunein ki aane wale events aur baaki payments ke baare mein kab yaad dilaya jaaye, aur Reminder ki aawaz. Phone pooche to notifications allow karein.

### Event ke 1 ghante pehle reminder paayein *(Sirf phone app mein)*

1. Menu, phir Settings, phir Booking reminders kholein. Event shuru hone se pehle ke neeche Start time se pehle yaad dilayein on rakhein. Yeh sirf un bookings par kaam karta hai jinmein start time bhara hai; Lagan ya Tilak jaise marker din bhi shaamil hain.
2. Kitna pehle ke neeche 15 minute, 30 minute, 1 ghanta (aam taur par yahi), 2 ghante ya 3 ghante chunein - ya minute khud likhne ke liye Custom… tap karein.
3. Agar phone Sahi minute par yaad dilayein? pooche to Allow karein tap karein aur Samaroh ke liye Alarms & reminders on karein. Iske bina reminder kuch minute late aa sakta hai - allow hone tak is section ke neeche ek hint yahi batata hai.
4. Reminder mein event aur uska start time dikhta hai. Booking card kholne ke liye us par tap karein, hatane ke liye swipe karein, ya thodi der baad phir yaad dilane ke liye Snooze tap karein.

### Check karein ki changes sync hue

1. Screen ke upar cloud icon tap karein, ya Menu, phir Settings, phir Sync status kholein.
2. Sab sync ho gaya matlab saare changes aapke account mein save hain. Changes wait kar rahe hon to internet se connect karein aur Abhi sync karein tap karein.

<a id="members"></a>

## Members (staff aur permissions)

Menu, phir Members. Staff ko email se invite karein aur theek-theek chunein ki har insaan kya dekh aur kar sakta hai. Sirf owner members manage kar sakta hai.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/members.html

### Staff member ko invite karein

1. Menu, phir Members kholein, phir Member add karein tap karein.
2. Unka Email (jisse woh sign in karenge) aur Display name likhein.
3. Permissions ke neeche tick karein ki woh kya kar sakte hain - jaise Booking: dekhna aur payment record karna, par delete nahi.
4. Add karein tap karein. Member tab tak Invited dikhta hai jab tak woh us email se sign in karke Accept karke join karein tap nahi karte, phir Active. *(phone)*
5. Save karein tap karein. Member tab tak Invited dikhta hai jab tak woh us email se sign in karke Accept karke join karein tap nahi karte, phir Active. *(web)*

### Member kya kar sakta hai badlein

1. Member par tap karein. Member edit karein form khulta hai.
2. Permissions tick ya untick karein aur Save karein tap karein.

### Member ka access hatayein (ya wapas dein)

1. Member par tap karein, phir Access hatayein tap karein aur confirm karein. Unka access turant chala jaata hai.
2. Baad mein access wapas dene ke liye member par tap karein aur Access wapas dein tap karein. Unhe invitation phir se milta hai aur Accept karke join karein tap karne tak woh Invited dikhte hain. *(web)*

<a id="reports"></a>

## Reports

Menu, phir Reports. Das reports: Revenue summary, Baaki payments, Occupancy, Event types, Booking sources, Kharche ki summary, Profit, Inventory value, Collection speed aur Personal kharche. Har ek mein chart, table aur date range hai.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/reports.html

### Dekhein kiska paisa abhi baaki hai (aur baaki reports)

1. Menu, phir Reports kholein.
2. Kiska kitna aur kab se baaki hai dekhne ke liye Baaki payments tap karein. Mahine ke hisaab se mila vs baaki ke liye Revenue summary, ya income minus kharcha ke liye Profit tap karein.

### Report ki dates badlein

1. Report ke upar −12 mahine, −3 mahine, Is mahine, +3 mahine ya +12 mahine tap karein.
2. Apni Se aur Tak dates chunne ke liye Custom tap karein.

### Report share ya download karein

1. Report ke neeche document ke roop mein bhejne ke liye PDF share karein, ya spreadsheet file ke liye CSV share karein tap karein. *(phone)*
2. Table ko spreadsheet file mein save karne ke liye CSV download karein tap karein. *(web)*

<a id="sign_in"></a>

## Sign in aur pehli baar ka setup

Apne email aur password se sign in karein (ya phone par Google se continue karein). Naye users account banate hain, phir ya to business banate hain ya jismein invite hue hain woh join karte hain.

Online version: https://itsluminous.github.io/samaroh-shared/help/hi-Latn/sign_in.html

### Sign in karein

1. Apna Email aur Password likhein aur Sign in karein tap karein.
2. Ya Google se continue karein tap karein aur apna Google account chunein. *(phone)*
3. Abhi account nahi hai to Naye hain? Account banayein tap karein, phir Account banayein.

### Jis business mein invite hue hain woh join karein

1. USI email se sign in karein jise owner ne invite kiya hai.
2. Aap kaise shuru karna chahte hain? par Business join karein tap karein, phir invitation ke bagal Accept karke join karein. *(phone)*
3. Sign in ke baad Aapke invitations dikhta hai. Invitation ke bagal Accept karke join karein tap karein. *(web)*
4. Baad mein decide karne ke liye Abhi nahi tap karein. App us business ke bina khulta hai, aur agli baar app kholne par invitation phir se dikhta hai. *(web)*
5. Invitation nahi dikh raha? Owner se Members mein apna email add karwayein, phir Phir se check karein tap karein.

### Sign in ke baad business chunein

1. Agar aapke account mein do ya zyada aise business hain jinhe aap khol sakte hain, to sign in ke baad Business chunein dikhta hai.
2. Agar kisi ne aapko doosre business mein invite kiya hai, to sign in ke baad pehle Aapke invitations dikhta hai. Use jodne ke liye Accept karke join karein tap karein, ya aage badhne ke liye Abhi nahi tap karein; invitation Business badlein mein bana rehta hai.
3. Jo business abhi kholna hai us par tap karein.
4. Iski jagah naya shuru karna ho to list ke aakhir mein Naya business banayein tap karein.
5. Agli baar app wahi business kholta hai jo aapne aakhri baar use kiya tha. Doosra kholna ho to upar left mein business ka naam tap karein.
