# Változásnapló

A formátum a [Keep a Changelog](https://keepachangelog.com/) ajánlását követi, a verziószámok a [Semantic Versioning](https://semver.org/lang/hu/) szerint változnak. A MINOR szám a legutolsó kész fejezet sorszáma.

## [Unreleased]

## [0.40.2] – 2026-12-29

Az 1–36. és a 38–40. fejezetet végigépítettük, mindegyiket a saját kiinduló állapotából, kizárólag a szöveg alapján. (A 37. fejezetben nincs szerkesztőmunka; a 35. és a 36. fejezet kész csomagjait most nem építettük meg újra.) Ami közben hiányzott vagy nem fordult le, az most a helyén van. A mintaprojekt nem változott. A PDF 696 helyett 699 oldal.

### Javítva

- 1.7. pont: a repó `main` ággal indul (`git init -b main`), a Git neve és e-mail-címe be van állítva, és a szöveg kiírja a két feltöltő parancsot. A „Ha valami nem megy” táblázat két új sort kapott.
- 5.2. és 5.4. pont: a halál animációja a 12. fejezetben készül, nem a 11.-ben.
- 13.6. pont: a `Goblin` elágazásából kikerült a `Hurt` ág, mert a metódusa csak a 13.7. pontban készül el; ott kerül be.
- 24.6. pont: a `MainMenu` minden változása kódban is szerepel, a **Saves Panel** mező bekötése külön lépés, a második és a harmadik sort a jelenetben kell másolni.
- 26. fejezet: a Unity 6.7-ben az új **Light 2D** alapból árnyékot vet, ezért a **Shadows** pipáját ki kell venni; eddig a szöveg üresnek írta.
- 26.13. pont: hiányzott egy `using` sor és a **Horizontal Layout Group** két beállítása.
- 28.3–28.6. és 28.14. pont: a `GameSession`, a `MainMenu`, a `Mana` és a `ManaBar` változásai kódban. A mentés formátumának száma marad `2`, ahogy a mintaprojektben.
- 32.5. pont: a főellenség életcsíkjával létrejövő, felesleges `EventSystem` törlése; e nélkül a Console több ezer figyelmeztetést ír.
- 33.6. és 39.4. pont: a `VictoryScreen`, a `PlayerMovement` és a `HeroAction` új sorai kódban; a 39.6. pont a teljes `HintZone` scriptet adja.
- 34.4–34.6. pont: a `PlayerMelee`, a `GameFlow` és a `DamageFlash` új mezői, feliratkozásai és `using` sorai kódban.

### Változott

- Beállítások, amelyek eddig csak a képen látszottak: félkövér feliratok (19.5., 19.7.), az üres szilánk színe (20.3.), a beállítópanel méretei és a kijelölés színe (23.4., 23.5.), a panelek színe (26.), a hideg parázstartó pivotja és a régi törlése (27.4., 27.7.), a beszélő neve (29.3.), az új ellenségek és a kapu hangjai (31.3., 31.4., 32.2.), a teleport fénye (32.6.), az érintőgombok képeinek importja és a várakozás képe (36.3.), a guggoló clipek táblázata (39.5.), a kidőlt fa útjából elvitt láda (39.6.).
- Három ártalmatlan, sárga Console-üzenet magyarázatot kapott: a `LiberationSans.ttf.meta` (15.4.), a `SendMessage cannot be called…` (19.4.) és a `Cross scene references are not supported` (22.4.).

## [0.40.1] – 2026-12-29

A jegyzet tartalma és a mintaprojekt nem változott; a kódok elrendezése igen. A PDF 703 helyett 696 oldal.

### Változott

- A hosszú scripteket darabokban adjuk meg, mindegyik darab után a saját magyarázatával: 8., 11–16., 18–30., 32., 35., 38–40. fejezet. A darabok egymás után a kész fájlt adják. 60 sornál hosszabb kódblokk nincs többé (29 volt).
- Ami egy már leírt scriptet egy kis változás miatt teljes egészében megismételt, abból csak a változás és a kész fájl linkje maradt: 6.7., 7.7., 11.6., 22.3., 22.8., 28.8. és 40.4. pont.
- A fejezetek végén link vezet az új és a megváltozott scriptekre, a fejezet címkéjén; a 9., 10., 12–14. és 28–40. fejezet eddig csak a címkét nevezte meg. Az A.2. pont táblázatában mind a 113 script neve a kész fájlra mutat.
- A letölthető képek és dokumentumok (10., 17., 18., 20., 26., 27., 29., 34., 35. fejezet) neve is link. A GDD linkje a `main` ág helyett a `v0.40` címkére mutat.

### Javítva

- 27.2. és 27.6. pont: a `LevelProgress` két mentő metódusa a `SaveData` új mezői után következik. Az eddigi sorrendben a projekt a 27.2. ponttól a 27.6. pontig nem fordult le.

## [0.40] – 2026-12-28

### Hozzáadva

- 40. fejezet: az első nyilvános playteszt kritikája a kameráról. Tünet és javaslat szétválasztása, mérés javítás előtt, a talajszinthez igazodó célpont (`CameraTarget`), lefelé nézés eséskor és guggoláskor, egész számú nagyítás (20 × 11,25 unit), nagyobb háttér, új mérés és kiadás. Ábrák, feladatok, ellenőrzőlista és hibatábla.
- A GDD új pontja (13.5. Playtest results): az első két playteszt észrevételei, amit mértünk, és amit eldöntöttünk. A GDD-sablonban is van helye.

### Változott

- 9.5. pont: előreutalás a 40. fejezetre. Az A és a B függelék az új témákkal és scripttel bővült.

## [0.39.1] – 2026-12-25

### Javítva

- 35.5. pont: új rész arról, miért lehet a kész játékban lyukas a padló, ha a szerkesztőben ép (elavult **Composite Collider 2D**). A mintaprojektben a `Level02` és a `Boss` jelenet javítva; a pont felsorolja, melyik korábbi címkék érintettek.
- 35.7. pont: a web sablonban `devicePixelRatio: 1`, mért képkockaszámokkal.
- A függelék: a `VictoryScreen` és a `SaveSlotRow` a `GameSession` scriptet is kéri; egy tűzgolyó átviteléhez kilenc fájl kell, nem hat.
- B függelék: a sárga `UAL0013` (nem az `UAL0012`), a `TakeDamage` teljes aláírása, a példa útvonala.
- D.10. pont: a `Launch` hívása a mintaprojekt metódusához igazítva.
- 39.3. pont: miért nem fogták meg a méréseink a falnál elakadó hőst.
- 35.9. pont: a mintaprojekt cégneve a kiadás után.
- K.5. pont: a GitHub Pages lépései kipróbálva; a mintajáték a böngészőben: <https://juhaszzoltan.github.io/cinderwood/>.
- B függelék: a talajon áteső hős sorában a 35. fejezet is szerepel, ha a hiba csak a kész játékban jön elő.

## [0.39] – 2026-12-25

### Hozzáadva

- 39. fejezet: guggolás. Alacsonyabb kapszula, a fejtér vizsgálata (`PlayerCrouch`), küszöb a bemeneten, két egymástól független sebességszorzó, szinkronizált Animator-rétegek, guggoló képkockák a meglévő lapokból átszabva; két hely a pályákon (kidőlt fa felirattal, rejtett járat); mérések. Ábrák, feladatok, ellenőrzőlista és hibatábla.
- A függelék: hol találom? 62 kérdés a pontok számával, a mintaprojekt mind a 112 scriptje (hol születik, hol változik, mi kell hozzá), és mit érdemes átvinni a saját játékodba.
- B függelék: hibakereső. A Console és a fordító üzenetei magyarázattal, töréspont a Visual Studióban, tünet szerinti mutató.
- C függelék: gyorsbillentyűk, a szerkesztő saját listájával egyeztetve.
- D függelék: tizenöt C#-minta a játékból, mindegyiknél a szokásos csapdával.
- E függelék: régi Unity-anyagok olvasása. Mire cseréld a régi hívásokat és menüpontokat, és egy teljes átírás.
- K kiegészítő: a játék a saját weboldaladon (`iframe`, ASP.NET Core és Apache beállítása, letöltési méretek).

### Változott

- A táblázatok első oszlopában a scriptnevek és a hibakódok nem törnek ketté.

### Javítva

- 38. fejezet: ha íjhúzás közben szünetet tartottál, és a gombot nyomva tartottad, a nyíl a folytatáskor magától elindult. Az `Attack` akción az **Initial State Check** kell hozzá.
- 39. fejezet: a falhoz vagy zárt kapuhoz simulva guggoló hős nem állt fel (`WallGap` a `PlayerCrouch` scriptben); a harcos guggoló kombójában a második vágás nem látszott.

## [0.38] – 2026-12-25

### Hozzáadva

- 38. fejezet: az íjász, a harmadik hős (új rész: **VI. Utómunka**). Nyomva tartással erősödő lövés (`PlayerBow`: `IsPressed`, `Mathf.InverseLerp`, `Mathf.Lerp`), ívben repülő és beleálló nyíl (`Arrow`), nyílzápor (`PlayerVolley`), hátraugrás új kód nélkül, Bool paraméterrel tartott Animator-állapot, a három szabálya; harcidők és a főellenség mérése. Ábrák, feladatok, ellenőrzőlista és hibatábla.
- A főellenség lövedékei átmennek az egyirányú platformokon (`EnemyProjectile`): az íjász eső nyilával a 32.10. pont biztonságos helye kihasználható lett volna (38.13. pont). A folyosóra harmadik életital került; a csata mindhárom hőssel újramérve.

### Javítva

- 32. fejezet: honnan és mikor a legbiztosabb elugrani a főellenség lövései elől.

## [0.37] – 2026-12-25

### Hozzáadva

- 37. fejezet: saját projekt csapatban. Mielőtt bárki megnyitja a Unityt (terjedelem, felelősök, függőleges szelet); közös repó, `.meta` fájlok; mit lehet egyszerre szerkeszteni, a mintaprojekt jelenetén kipróbálva; napi menet ágakkal és pull requesttel; ütközés feloldása; játékteszt jegyzőkönyvvel; leadandó és bemutató. Feladatok, ellenőrzőlista és hibatábla.

### Változott

- `gdd-template.md`: a 13.1. pont táblázata új sort kapott (*Not in this game*).

### Javítva

- 17. fejezet: a CC BY sorában mi kötelező, és mi nem. 35. fejezet: a `v0.35` címke mindkét eltérése a szövegtől.

## [0.36] – 2026-12-25

### Hozzáadva

- 36. fejezet: a játék a telefonodon. Android build és aláírás; képernyőgombok az Input System **On-Screen** componentjeivel, a játék kódjának átírása nélkül; platformonként más felület (`PlatformSwitch`), biztonságos rész (`SafeArea`), 60 képkocka, háttérbe kerülés, vissza gomb; egy csak telefonon jelentkező hiba megkeresése (**Pointer Behavior**); mérések emulátoron. Ábrák, feladatok, ellenőrzőlista és hibatábla.

### Változott

- 35. fejezet: rövid út a webes mentéshez a gyári sablon másolatával; a saját sablon idézőjeles cégnévvel is működik; mit ér a nyitókép kikapcsolása, megmérve.

### Javítva

- 34. fejezet: a megállás nélküli mérés a javított scripttel.
- 17. fejezet: a CC BY sor a licenc címével együtt teljes. 23., 35. és 36. fejezet: a végükről hiányzó hivatkozás a mintaprojekt állapotára.
- 35. fejezet: ki tölthet fel az itch.io oldalra, a *Draft* állapot és a titkos link, a CC BY licenc címe a **Credits** képernyőn, a `Builds` mappa helye, új feladat (állandó cím).

## [0.35] – 2026-12-25

### Hozzáadva

- 35. fejezet: build és közzététel. Mi kerül a csomagba; build profilok Windowsra és Webre; cégnév, verziószám, ikon; fejlesztői és kiadási build; füstpróba; az Editor Log leltára, és mit ér a csomagok kivétele meg a kódeltávolítás, mérve; Web build: tömörítés, hang, második szünetbillentyű, saját weboldal-sablon, hogy a mentés az újratöltés után is megmaradjon; README, közreműködők, GitHub Release, itch.io. Ábrák, feladatok, ellenőrzőlista és hibatábla.

### Javítva

- 34. fejezet: a nullára állított megállás tényleg kikapcsol (`GameFlow.StopTime`), és a szöveg elmondja, hogyan derült ki a hiba; új feladat (Melyik nyer?).

## [0.34] – 2026-12-25

### Hozzáadva

- 34. fejezet: játékérzet. Képernyőrázkódás Cinemachine Impulse componentekkel, kikapcsolható a beállításokban; megállított pillanat a `GameFlow` scriptben (`WaitForSecondsRealtime`); vörös keret kevés életerőnél; dallam a vereséghez; mérés megállással és nélküle. Ábrák, feladatok, ellenőrzőlista és hibatábla.

### Javítva

- A hős villogása a találattól számol, így a megállított képen mindig látszik (34.4. pont).
- 33. fejezet: a főellenség mért idejének magyarázata, a `Victory` jelenet lépése, a nehézség gombjának hangja, két új feladat.

## [0.33] – 2026-12-25

### Hozzáadva

- 33. fejezet: nehézségi szintek. Mit érdemes nehezíteni és mit nem; három szorzó adatlapban (`DifficultyData`, `DifficultyCatalog`), `null` helyett alapértelmezett objektum; a választó a menüben (`DifficultyPicker`), a gombok közti lépkedés kézi sorrendje; új mező a mentésben a régi mentések elrontása nélkül; a három szint mérése. Ábrák, feladatok, ellenőrzőlista és hibatábla.

### Változott

- 32. fejezet: az `EvilWizard` behúzandó mezőinek táblázata.

## [0.32] – 2026-12-25

### Hozzáadva

- 32. fejezet: a jelzőtűz terme, a főellenség és a játék vége. Coroutine (`IEnumerator`, `yield return`, `StartCoroutine`), és mikor jobb az állapotgép; két szakasz, legyezőben lőtt lövedékek, hívott segítők (`EvilWizard`, `BossPhase`); a `Spore` script átnevezése `EnemyProjectile` névre; második Cinemachine kamera; a csata rendezője (`BossFight`), kapu (`ArenaGate`), zeneváltás; a győzelem a tűz meggyújtása (`Beacon`); a csata számai mérés után. Ábrák, feladatok, ellenőrzőlista és hibatábla.

## [0.31] – 2026-12-25

### Hozzáadva

- 31. fejezet: két új ellenség. A közös rész kiemelése két absztrakt ősosztályba (`Enemy`, `WalkingEnemy`), működésváltozás nélkül; a repülő szem (`FlyingEye`: kinematikus lebegés, lecsapás, zuhanó tetem) és a csontváz (`Skeleton`: állapotgép, kard, pajzs, `IProjectileBlocker`); a helyük a második pályán, és mennyi idő alatt győzhetők le. Ábrák, feladatok, ellenőrzőlista és hibatábla.

### Változott

- 30. fejezet: az egyirányú platform collidere négy unit széles lett, mint a képe.

## [0.30] – 2026-12-25

### Hozzáadva

- 30. fejezet: más köntös. A második pálya régi őrtorony lett, a rajza nem változott: Rule Override Tile (`TowerGround`), tömeges csempecsere saját szerkesztőablakkal (`TileSwapWizard`), új háttérrétegek, sötétebb hangulat, pályánként más zene (`PersistentMusic`); mit kell ellenőrizni egy külsőcsere után. Ábrák, feladatok, ellenőrzőlista és hibatábla.

## [0.29] – 2026-12-25

### Hozzáadva

- 29. fejezet: párbeszéd. Az első barátságos szereplő, az öreg erdőkerülő: a beszélgetés papíron, csomópontok és válaszok adatlapként (`DialogueNode`, `DialogueChoice`), feltételes válasz, tárgy átadása, jutalom, emlékezet a mentésben (`Npc`); közvetítő két jelenet között (`PlayerTalk`), futás közben épülő gombok (`DialogueUI`), egy kis küldetés a lámpással. Ábrák, feladatok, ellenőrzőlista és hibatábla.

## [0.28] – 2026-12-25

### Hozzáadva

- 28. fejezet: karakterválasztó és a harcos. Adatlap és katalógus (`HeroData`, `HeroCatalog`), a hőst a `HeroSpawner` teszi a pályára; közös ősosztály a hős képességeinek (`HeroAction`); hősválasztó panel; a harcos képei (Fantasy Warrior, CC0), Animator Override Controller, háromütéses sorozat, vetődés, állóképesség; a pályák ellenőrzése a második hőssel. Ábrák, feladatok, ellenőrzőlista és hibatábla.

## [0.27] – 2026-12-25

### Hozzáadva

- 27. fejezet: ellenőrzőpont. Mi történt meg, és mi látszik: függő és végleges események (`LevelProgress`), a pálya tárgyainak azonosítója a helyükből (`LevelObject`), egyszeri zsákmány (**Is Unique**); a `Checkpoint` a parázstartó prefab variantja, örökölt objektumok kikapcsolása; a hős a tűznél éled újra; a mentés formátuma 2-es, a régi mentések olvashatók; hová érdemes ellenőrzőpontot tenni. Ábrák, feladatok, ellenőrzőlista és hibatábla.

### Változott

- Előszó és README: a fejezettábla a 27. fejezettől. A build, az Android és a csapatmunka fejezete a 35–37. lett; előttük a jegyzet a karakterválasztóval, párbeszéddel, új pályakülsővel, új ellenségekkel, főellenséggel, nehézségi szintekkel és a játékérzettel folytatódik.

## [0.26] – 2026-12-25

### Hozzáadva

- 26. fejezet: fények és hangulat. Megvilágított és önfényű anyag, a Light 2D típusai; két általános fény (a háttér és a játéktér külön, **Target Sorting Layers**); parázstartó lobogó fénnyel (`LightFlicker`, Perlin-zaj); fény a hősnél, a tűzgolyónál, a robbanásnál (`LightFade`), a szilánknál és a kapunál; önfényű anyag a felvehető tárgyakon; a fény mint útmutató; utómunka (Bloom, Vignette); a fények költsége (Light Batching Debugger). Ábrák, tizennégy feladat, ellenőrzőlista és hibatábla.
- 26.10–26.14. pont: végigjátszás és javítás. Egy próbajáték listája és az okok; talajérzékelés szűrővel (`ContactFilter2D`), hogy a hős a ládán is álljon; a lengő rönk teteje járható (`Platform Effector 2D`, `GetPointVelocity`); üzenet a felvett tárgyról (`PickupNotice`); a szilánkok helye a kapu ívében; gombjelzés a zárt kapunál (`InteractPrompt`, `GetBindingDisplayString`); a gyorssáv a D-paden.

### Változott

- Előszó: a fejezettábla 26. sora.
- A kiadásokhoz automatikusan készülő forráscsomagba csak a README, a licenc, a változásnapló és a GDD-sablon kerül (`.gitattributes`).

### Javítva

- 9.6. pont: a `ParallaxLayer` végrehajtási sorszáma 100 helyett 200. A Cinemachine Brain sorszáma is 100, ezért a hat háttérrétegből kettő egy képkockával a kamera mögött járt. A mintaprojektben a `v0.26` címkétől javítva; korábbi címkénél elég ezt az egy sort átírni.
- 17. fejezet: az ütemek táblázata szerint az ellenőrzőpont a 20. fejezetben érkezett volna; a helye egyelőre üres.

## [0.25] – 2026-12-25

### Hozzáadva

- 25. fejezet: fizikai játékszerek. Egyirányú platform (`Platform Effector 2D`), mozgó platform (kinematikus test, `MovingPlatform`), kötélhíd csuklók láncából, lengő rönk motorral és szöghatárral (`SwingingLog`), csapóajtó, ugrasztó gomba (`BounceMushroom`; miért nem effektor); a `PlayerMovement` három régi feltételezése, amely megdől (talajérzékelés egyirányú platformban, futás mozgó talajon, a gomb elengedése dobás közben). A második próbapálya 44 mezővel hosszabb. Ábrák, tíz feladat, ellenőrzőlista és hibatábla.

### Változott

- A fizikai játékszerek a fények és a karakterválasztó elé kerültek (25., 26. és 27. fejezet); az előszó fejezettáblája és az 1., 20. fejezet előreutalásai ehhez igazodnak.

### Javítva

- 23.4., 23.5., 23.6. és 24.6. pont: a beállítások és a mentések soraiban az elemek horgonya, mérete és helye pontosan szerepel.
- PDF: a számozott lépés nem marad az oldal alján a hozzá tartozó kód nélkül.

## [0.24] – 2026-12-25

### Hozzáadva

- 24. fejezet: mentés és betöltés. Mi tartozik a mentésbe, és mi nem; hivatkozás helyett állandó azonosító (`ItemData.Id`, `ItemCatalog`); a mentés dokumentuma (`SaveData`, `SavedSlot`, `JsonUtility`), fájlkezelés (`SaveStore`: `persistentDataPath`, `Path.Combine`, írás ideiglenes fájlon át, sérült és újabb formátumú fájl); a `GameSession` betöltése és az `Autosave` a pályák elején; mentéspanel a főmenüben három hellyel (`SavesPanel`, `SaveSlotRow`), törlés megerősítéssel; kitekintés: dokumentum-adatbázis (LiteDB). Ábrák, tíz feladat, ellenőrzőlista és hibatábla.

### Változott

- A mentés a karakterválasztó elé került (24., illetve 25. fejezet); az előszó fejezettáblája és a 20. fejezet előreutalása ehhez igazodik.

## [0.23] – 2026-12-25

### Hozzáadva

- 23. fejezet: beállítások. Mi kerül a `PlayerPrefs` tárba, és mi nem; `GameSettings` (egyetlen helyen a kulcsok, az alapértékek és az olvasás–írás); két potméter-csoport a keverőben (`MusicVolume`, `SoundVolume` kitett paraméter), a csúszka és a decibel átszámítása, `SettingsLoader` (miért a `Start`, és nem az `Awake`); teljes képernyő; a gombok átkötése futás közben (`PerformInteractiveRebinding`, `RebindButton`), a foglalt billentyű elutasítása, a kötések mentése JSON-ként; egyetlen `OptionsPanel` prefab a főmenüben és a szünetben. Ábrák, tíz feladat, ellenőrzőlista és hibatábla.

### Változott

- Előszó: a fejezettábla 23. sora.

### Javítva

- 22.7. pont: a rekesz és a panel scriptje egymásra hivatkozik, ezért a rekesz bekötése csak a panel scriptje után végezhető el; a szöveg most kimondja.

## [0.22] – 2026-12-25

### Hozzáadva

- 22. fejezet: közös felület és táska. A pályánként bekötött huszonöt hivatkozás számbavétele, és hogy melyik miért kell; kötés futás közben (`IPlayerBindable`, `PlayerBinder`), a nyolc HUD-script és a `GameFlow` átírása; több jelenet egyszerre (**Load additively**, `LoadSceneMode.Additive`), a `UI` jelenet, `UISceneLoader` a pályákon, jelenetek közötti hivatkozás, aktív jelenet; a táska új képességei (`Inventory.Swap`, `ItemData.Description` és `[TextArea]`, `PlayerItems.TryUse`); a táskapanel (`InventorySlot` prefab, **Grid Layout Group**, futás közben létrehozott rekeszek, `ISelectHandler`, felemelés és csere, a kijelölés visszaadása); a `GameFlow` negyedik állapota és az `Inventory` akció. Ábrák, tíz feladat, ellenőrzőlista és hibatábla.

### Változott

- Előszó: a fejezettábla 22. sora; a tervezett fejezetek közé két új került, ezért a karakterválasztótól kezdve minden szám kettővel nőtt (fények: 27., build: 28., csapatmunka: 30.). A korábbi fejezetek előreutalásai ehhez igazodnak (1., 15., 16., 19., 20., 21. fejezet).

### Javítva

- PDF: azoknak a táblázatoknak a fejsora, amelyekben egy cella üres volt, kimaradt a PDF-ből (a jegyzetben kilenc táblázat). A fejsor most megjelenik; a fejsorba írt kód kisbetűs marad.

## [0.21] – 2026-12-24

### Hozzáadva

- 21. fejezet: menük. A terv (GDD) képernyői és a játék folyamata; három script, amely a játék egészéhez nyúl, és a kézenfekvő megoldás hibája; a játék állapotai (játék, szünet, vereség) és az átmeneteik táblázata; a `PauseController` átnevezése `GameFlow` névre a Project ablakban (a `.meta` azonosítója és a jelenetbeli kötések megmaradnak), `enum GameState`, egyetlen `SetState` metódus; a `PlayerDeath` már nem tölt újra; a játékidő mérése (`GameSession.PlayTime`); a vereség panelje és a szünetpanel új Main Menu gombja a `HUD` prefabban, a kötések jelenetenként; a főmenü jelenete (vászon, háttér képekből, a Hierarchy sorrendje mint rétegrend, megmaradó zene); a gomb mint prefab (`MenuButton`); `MainMenu` script (új játék tiszta lappal, panelváltás, `Application.Quit`, `Application.platform`, `UI/Cancel`); az induló jelenet a Scene Listben; a közreműködők listája (Credits) és a CC BY feltétele; a győzelem jelenete (`VictoryScreen`, egész osztás és maradék, formátumjelölő); az `EventSystem` akciókészlete és a `UI` akciócsoport (`Navigate`, `Submit`, `Cancel`), a kijelölés megőrzése (*Deselect On Background Click*); tizenkét ábra, tíz feladat, ellenőrzőlista és hibatábla.

### Változott

- Előszó: a fejezettábla 21. sora; a 22–23. fejezet külön sorba került.

## [0.20] – 2026-12-24

### Hozzáadva

- 20. fejezet: több pálya. A terv (GDD) mondatai a pálya céljáról; `RuneShard` adatlap és `RuneShardPickup` prefab (új kód nélkül), három szilánk az első pályán; `Inventory.CountOf` és szilánkjelző a HUD-on (`ShardPips`); a kijárat (`ExitPortal`: feliratkozás a táska `Changed` eseményére, izzás és hang a nyitás pillanatában, `SceneManager.LoadScene` névvel; `Portal` prefab a `Pickup` layeren); a második pálya (`Level02`: a jelenet másolása, mi másolódik és mi nem, új pályarajz, szilánk a földön, ládában és goblinnál, alkonyi fény a Global Light 2D színével, Scene List); az első átlépés tanulsága és három út az adatok megőrzésére; statikus `GameSession` és `PlayerSession` (`Wallet.Set`, `Embers.Set`, `Inventory.CopySlots` és `Restore`), hivatkozás és másolat, mély másolat, pillanatkép, újrakezdés az érkezési állapottal; a statikus adat csapdája (Enter Play Mode Settings, `UAL0010`, `[AutoStaticsCleanup]` és `partial`, a `RuntimeInitializeOnLoadMethod` mint régebbi megoldás); megmaradó zene (`DontDestroyOnLoad`, `PersistentMusic`, az egyke minta); tizennégy ábra, tíz feladat, ellenőrzőlista és hibatábla.

### Változott

- Előszó: a fejezettábla 20. sora; a 21–23. fejezet külön sorba került.

## [0.19] – 2026-12-24

### Hozzáadva

- 19. fejezet: tárgyak és inventory. A terv (GDD) tárgyai, és ami közülük tárgy, ami nem; `ItemData` adatlap (ScriptableObject, `[CreateAssetMenu]`) és három asset (életital, manaital, vaskulcs); `ItemStack` (közönséges C# osztály) és `Inventory` (rekeszek, kötegelés, `TryAdd`, `TryRemove`, `Changed` esemény); új `Pickup` layer és `ItemPickup` (`OnValidate`), négy felvehető prefab; gyorssáv a HUD-on (`ItemSlotView`); `TryHeal` és `TryRestore`, négy új akció (`Item1`–`Item4`), `PlayerItems` (a `||` rövidzárának csapdája); érmék (`Wallet`, `CoinPickup`, `CoinCounter`) és az érme mint útjelző; zsákmány (`LootDrop`: esély, darabszám, súlyozás ismétléssel, a darabok sorba rendezése) a ládán és az ellenségeken, a terv szabálya két componenttel; interakció (`IInteractable`, `PlayerInteract`); zárt kapu (`LockedDoor`, `Vector3.MoveTowards`), a kulcsot az első goblin hordja (prefabpéldány felülírása). Ábrák, tíz feladat, ellenőrzőlista és hibatábla.

### Változott

- Előszó: a fejezettábla 19. sora.

### Javítva

- 18.5. pont: az `EmberReward` feltétele `Random.value > _chance` lett. A `Random.value` az 1-et is visszaadhatja, ezért a korábbi `>=` mellett az 1-es esély sem volt biztos.

## [0.18] – 2026-12-24

### Hozzáadva

- 18. fejezet: képességek. A terv (GDD) három erőforrása és három képessége, a képességek háromféle ára (idő, magától töltődő és gyűjtött erőforrás); `Mana` script (visszatöltődés, a `Try…` minta); közös `Ability` script a hős gyerekobjektumain (ár, cooldown időbélyeggel, számított tulajdonságok, `Denied` esemény), a `PlayerCaster` és a `PlayerMelee` átírása, a `&&` rövidzárának szerepe; manacsík a HUD-on; egy régi hiba, amelyet a mana tett láthatóvá (sorban álló trigger, az Animator állapotának lekérdezése); töltetek (`Embers`) és jutalom a legyőzött ellenségért (`EmberReward`, `Random.value`, `FindWithTag`); új `Burst` akció, az `Interact` átkötése; parázsrobbanás (`PlayerBurst`, területi sebzés, a robbanás látványa és hangja a meglévő prefabból, Pitch); töltetjelző (`EmberPips`); képességsáv három ikonnal (`AbilityIcon`, Radial 360 kitöltés, elszürkülés), elutasító hang és rázkódás (`unscaledDeltaTime`, `Mathf.Sin`); hangolás a terv hangolótáblája szerint. Nyolc új ábra, tíz feladat, ellenőrzőlista és hibatábla.
- `gdd-template.md`: a sablon három részre tagolva (játékterv, grafikai és hangi irány, gyártás), új 15. pont (piac és kiadás) és A függelék (hangolótábla). A pontok sorszáma nem változott.

### Változott

- Előszó: a fejezettábla 18. sora.

### Javítva

- 17. fejezet: a 17.10. pontban a koponyás karó tükrözésénél hibás volt a visszautalás (a hős a 6. fejezet óta a `flipX` tulajdonsággal fordul, nem a Scale előjelével); a Flip X kikerült az új fogalmak közül.

## [0.17] – 2026-12-21

### Hozzáadva

- 17. fejezet: Tilemap, az első kész pálya. A terv (GDD) szabályai és hét üteme pályarajzon; Grid, Tilemap, Tile és Tile Palette; a csempelap újraszeletelése rácsra (Grid By Cell Size, a Method értékei); paletta, ecset, Box Fill; Rule Tile öt szabállyal (a szabályok sorrendje); Tilemap Collider 2D és Composite Collider 2D (Composite Operation, Geometry Type, statikus Rigidbody 2D); a 140 mező hosszú pálya megépítése, új kamerahatár és KillZone; képek licence: CC0, CC BY és a megnevezés, licenc nélküli kép (engedélykérés, nyilvántartás a `CREDITS.md` fájlban); díszítés két sorting layeren, automatikus szeletelés, Flip X, több objektum értékének eltolása egyszerre (`-=`), nagyítás és képpontsűrűség; a láda képet kap és összetörik (`BreakOnDeath` script, dinamikus Rigidbody 2D, `simulated`, `IsTouchingLayers`); három hiba, amelyet az új pálya hozott elő (a tűzgolyó magassága, egymásnak feszülő goblinok, a `transform.position` és a `Rigidbody2D.position` különbsége Interpolate mellett); a háttér függőleges parallaxisa a kész pályán (`Vertical Follow`, `Rest Height`, kitöltő sávok); rendrakás a második mérföldkőnél, és a saját projekt első lépései. Húsz új ábra, tíz feladat, ellenőrzőlista és hibatábla.

### Változott

- Előszó: a fejezettábla 17. sora.

## [0.16] – 2026-12-21

### Hozzáadva

- 16. fejezet: hang. Audio Clip, Audio Source és Audio Listener; szabadon felhasználható (CC0) hangok és zene, a forrás és a licenc nyilvántartása; importbeállítások (Load Type); zene Play On Awake és Loop beállítással; Audio Mixer `Music` és `Sfx` csoporttal, a decibel, a forrás Output mezője; a hős hangjai külön `PlayerSounds` scriptben (`PlayOneShot`, a `PlayerMovement` új `Jumped` és `Landed` eseménye); lépés, suhintás és varázslat Animation Eventre, véletlen választás négy lépéshangból; Play On Awake forrás a lobbanás és a spóra prefabján; a sérülés és a halál hangja (`HealthSounds`) külön, rövid életű objektummal (`OneShotSound` prefab), amely túléli a megszűnő gazdáját; a felület hangjai az On Click () listából és a `PauseController` scriptből; keverés Play módban (Solo, Mute, Edit in Play Mode); a hangszóró ikonok elrejtése a Scene nézetben. Tizenhat új ábra, tíz feladat, ellenőrzőlista és hibatábla.

### Változott

- Előszó: a fejezettábla 16. sora.
- 15. fejezet: új sor a hibatáblában (az életcsík nem látszik, ha a Game nézet Scale csúszkája nagyít).

## [0.15] – 2026-12-21

### Hozzáadva

- 15. fejezet: a HUD és a szünetpanel. A Canvas és a Canvas Scaler (Scale With Screen Size), az EventSystem, a Rect Transform és a horgonyok; életcsík Filled típusú képpel és TextMeshPro felirattal; a `Health` új `HealthChanged` eseménye és a `HealthBar` script; sebzésjelző (`DamageFlash`): alfa, Raycast Target, rajzolási sorrend a Canvason, a `Color` mint `struct`; lebegő életcsík az ellenségek fölött World Space vászonnal, beágyazott prefabként, az első találatig rejtve; gombos szünetpanel (Resume, Restart): `Button`, On Click (), kijelölt gomb, kezelés billentyűzettel; a `HUD` prefab. Tizennégy új ábra, tíz feladat, ellenőrzőlista és hibatábla.

### Változott

- Előszó: a fejezettábla 15. sora.

## [0.14] – 2026-12-18

### Hozzáadva

- 14. fejezet: a lövő ellenség. A spóragomba képei (a Monsters Creatures Fantasy csomag és annak 1.3-as kiegészítése), új pipa a Layer Collision Matrixban (a spóra elakad a talajon), a `Spore` lövedék (Kinematic test, trigger, két clip, `Launch(direction)` metódus), a `SporeMushroom` objektum négy clippel és saját Animator Controllerrel, észlelés körrel (`Physics2D.OverlapCircle`) és időzítővel, célzás két pontból (irányvektor, `normalized`), lövés Animation Eventre, típusos prefab-hivatkozás, sérülés és halál (`CancelInvoke`, `Collider2D.enabled`), megszakítható lövés; pályatervezés: új kőpárkány, amelyet a bot nem ér el, az ugrás tetején leadott tűzgolyó igen; nyolc ábra, ellenőrzőlista, hibatábla.

### Változott

- Előszó: a fejezettábla 14. sora.

## [0.13.1] – 2026-12-10

### Változott

- A 2. fejezettől minden fejezet elején ott a kiindulóállapot: a mintaprojekt előző fejezet végi címkéje, klónozási paranccsal. Aki egy későbbi fejezetnél csatlakozik, ebből az állapotból indulva követheti a fejezetet.
- Előszó: új pont arról, hogyan nyitható meg egy címke állapota (klón vagy zip, Unity Hub, a jelenet megnyitása).
- Az 1–3. fejezet végi állapotlinkje commit helyett a mintaprojekt `v0.1`–`v0.3` címkéjére mutat.

### Javítva

- Az előszó linkje a Cinderwood game design documentjére újra él.

## [0.13] – 2026-12-10

### Hozzáadva

- 13. fejezet: az első ellenség és a szünet. A goblin képei a Monsters Creatures Fantasy csomagból (miért 32 a Pixels Per Unit, szeletelés, pivot), `Enemy` és `EnemyAttack` layer a Layer Collision Matrixban, a goblin objektuma (találati test, külön sebző zóna gyerekobjektumon), négy clip és saját Animator Controller, a `Goblin` script három lépésben: járőrözés peremfigyeléssel (`Physics2D.OverlapCircle`), állapotgép kódban (`enum`, `switch`, észlelési zóna, felvezetés, roham, pihenő), sérülés és halál a `Health` eseményeire (`Rigidbody2D.simulated`); szünet: `Pause` akció, `Time.timeScale`, a `Player` action map kikapcsolása; hat képernyőkép.

### Változott

- A fejezetterv 29 fejezetes (0–28): a mentés és betöltés külön fejezetet kap (23.), a későbbi fejezetek száma eggyel nőtt. Az előszó táblája és az 1. fejezet két hivatkozása ehhez igazodik.
- 4. fejezet: a 4.2. pont zárómondata már nem ígéri, hogy minden szereplő 48-as Pixels Per Unit értéket kap; az ellenségek méretét a 13. fejezet számolja ki.

## [0.12] – 2026-12-10

A `v0.6`–`v0.11` címke ugyanennek a szövegnek az adott fejezetig tartó állapota.

### Változott

- A jegyzet és a mintaprojekt Unity 6.7 LTS-re (6000.7.0f1) állt át. A 0–5. fejezet lépései, menünevei és ablakszövegei a 6.7-es szerkesztőhöz igazodnak, és minden képernyőkép újra készült.
- 1. fejezet: a sablon maradékainak (`Readme`, `TutorialInfo`, `Scenes`) eltávolítása a 6.7 szerint; az új jelenet a **New Scene** ablakból, a *Lit 2D (URP)* sablonból készül; a Build Profiles ablak új elrendezése.
- 3. fejezet: a Sprite Editor 6.7-es eszköztára és mentési ablaka; a prefab-példány Inspector-sora és az Overrides panel új szövegei.
- 5. fejezet: az átmenetnél előbb a feltétel, utána a **Has Exit Time** kikapcsolása (fordított sorrendben a Console figyelmeztet); a **Samples** mező a fogaskerék menüből kapcsolható be.
- `gdd-template.md`: a motor sora Unity 6.7 LTS.
- A fejezetek végi állapotlinkek az 1–3. fejezetnél a mintaprojekt megfelelő commitjára mutatnak.
- 4. fejezet: a hős Capsule Collider 2D **Offset** Y értéke 0.9125 (eddig 0.85): a talp két képponttal a fűbe süllyed, a talajon álló hős Position Y értéke -2.5575. A magyarázat, a feladatok, a hibatábla és a két képernyőkép értékei ehhez igazodnak.
- 7. fejezet: az Animator állapotait a nyilak húzása előtt el kell rendezni, hogy az átmenetek ne keresztezzék egymást (Any State fent, alatta balra a `Player_Jump`, jobbra a `Player_Fall`). A 7., a 8. és a 10. fejezet képernyőképein az Animator gráfja az új elrendezést mutatja.

### Hozzáadva

- 12. fejezet: közelharc és akcióanimációk. A támadás három szakasza (felvezetés, találat, lecsengés), második Animator-réteg (`Actions`, Override, Weight) üres alapállapottal, négy új clip a Project ablakból létrehozva, Trigger paraméterek és `SetTrigger`, a `PlayerMelee` script (`Physics2D.OverlapCircleAll`, `LayerMask`, találati kör gizmóval), Animation Event a botütés és a tűzgolyó időzítésére, a sérülés és a halál mozdulata; nyolc képernyőképpel.
- 2. fejezet: „Tipikus hiba” doboz a 2.4. pontban arról, hogy egyező Sorting Layer és Order in Layer mellett a rajzolási sorrend nincs eldöntve (a szerkesztőben jó, Play módban vagy a buildben más takarhat), és új sor a hibatáblában; a 11. fejezet tüskéi erre hivatkoznak.
- 11. fejezet: sebzés és élet. Az `IDamageable` interface és a `TryGetComponent`, általános `Health` script (életerő, védett idő `Time.time` időbélyeggel, `Kill`), tüskék helykitöltő sprite-okból és a `DamageOnTouch` script (`OnTriggerStay2D`), az alvó Rigidbody 2D és a Sleeping Mode, C# események (`event`, `Action`, fel- és leiratkozás), visszalökés és villogás (`PlayerHurt`, `PlayerMovement.Knockback`), halál és újraindítás (`PlayerDeath`), az egyszerűsített `KillZone`, az Inspector Debug módja; öt képernyőképpel.
- 10. fejezet: az első játék. Vesztési feltétel és kill zone, a `KillZone` objektum és script (`OnTriggerEnter2D`, `CompareTag`, korai kilépés), a jelenet újratöltése (`SceneManager`, `LoadScene`, build index), késleltetés `Invoke` és `nameof` segítségével; rendrakás az első mérföldkőnél (Scene List, **Find References In Scene**, a nem használt scriptek törlése, visszaállítási próba) és a saját játék one-pagere; öt képernyőképpel.
- 9. fejezet: kamera. Saját követő kamera (`LateUpdate`, `Vector3.SmoothDamp`, `ref`), csomagok és a Package Manager, a Cinemachine telepítése, Cinemachine Brain és Cinemachine Camera, Position Composer (holtsáv, csillapítás, előretekintés), a háttér függőleges követése és a scriptek futási sorrendje, pályahatár Confiner 2D-vel és saját layerrel; tíz képernyőképpel.
- 8. fejezet: tűzgolyó. Saját `Cast` akció az Input Actions Editorban, `Player` és `PlayerAttack` layer a Layer Collision Matrixszal, Kinematic test és trigger collider, `OnTriggerEnter2D`, `Instantiate` és `Destroy`, két részecskerendszer (csóva és lobbanás), szétlőhető láda saját taggel, `PlayerCaster` script cooldownnal; hat képernyőképpel.
- 7. fejezet: ugrás. A *Jump* akció mint esemény, Gravity Scale és az ugrás magassága, talajérzékelés (`Physics2D.OverlapBox`, `LayerMask`, gizmo), `Player_Jump` és `Player_Fall` clip Any State átmenetekkel, coyote time, jump buffer, változó magasságú ugrás, `[Header]` és `[Tooltip]`; hat képernyőképpel.
- 6. fejezet: az első script, mozgás. A `PlayerMovement` négy lépésben (sebesség a Rigidbody 2D-n, irány a nyers bemenetből, `flipX`, az Animator `Speed` paramétere), az `Update` és a `FixedUpdate` munkamegosztása, a falra tapadó hős és a súrlódásmentes Physics Material 2D, a prefab frissítése; három képernyőképpel.
- 1. fejezet: elnevezési szabály a GameObjectekre (angol, PascalCase, szóköz nélkül); a kamera és a fény neve minden jelenetben `MainCamera` és `GlobalLight2D`.
- 2. fejezet: 2.7. pont, a háttérrétegek kijelölésének tiltása a Hierarchyben (Scene picking), képernyőképpel.
- 3. fejezet: a kamera és a fény elrejtése a Scene nézetből a pályaépítés idejére (Scene visibility), képernyőképpel.

## [0.5] – 2026-12-09

### Hozzáadva

- 5. fejezet: animáció. Az Animation és az Animator ablak, az `Idle` és a `Run` clip a felszeletelt sprite-okból, Animator Controller a `Speed` paraméterrel és két átmenettel, kézi próba Play módban, a prefab frissítése.
- 1. fejezet: a sablon `SampleScene` jelenetének törlése és a Scene List kitakarítása; a hibatáblában új sor arra az esetre, ha a projekt megnyitás után üres jelenetet mutat.
- 2. fejezet: a `Level01` felvétele a Scene Listbe (**File > Build Profiles**), képernyőképpel.

## [0.4] – 2026-12-08

Az első kiadás: a 0–4. fejezet.

### Hozzáadva

- Jegyzet (`unity-notes.md`): előszó, fejezettábla és öt fejezet. Minden fejezet felépítése: cél és új fogalmak, lépések a szerkesztőben magyarázattal, képernyőképek, „Próbáld ki” feladatok, „Ellenőrizd” lista, hibaelhárító táblázat.
- 0. fejezet: hogyan gondolkodik a Unity (GameObject, komponens, scene, életciklus).
- 1. fejezet: környezet, a projekt létrehozása, a szerkesztő ablakai, az első script.
- 2. fejezet: sprite-ok importálása, sorting layerek, parallaxis háttér.
- 3. fejezet: a csempelap darabjainak kivágása, 9-slicing, prefabok, az első pályaszakasz.
- 4. fejezet: a hős: sprite sheet szeletelése, Rigidbody 2D, Capsule Collider 2D.
- A fejezetek végén link a mintaprojekt ([Unity2DCinderwood2026](https://github.com/JuhaszZoltan/Unity2DCinderwood2026)) megfelelő címkéjére.
- `gdd-template.md`: üres game design document sablon a saját projekthez.
- PDF-építés: `tools/build.sh` (pandoc és Chromium).

[Unreleased]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.40.2...HEAD
[0.40.2]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.40.1...v0.40.2
[0.40.1]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.40...v0.40.1
[0.40]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.39.1...v0.40
[0.39.1]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.39...v0.39.1
[0.39]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.38...v0.39
[0.38]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.37...v0.38
[0.37]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.36...v0.37
[0.36]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.35...v0.36
[0.35]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.34...v0.35
[0.34]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.33...v0.34
[0.33]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.32...v0.33
[0.32]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.31...v0.32
[0.31]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.30...v0.31
[0.30]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.29...v0.30
[0.29]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.28...v0.29
[0.28]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.27...v0.28
[0.27]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.26...v0.27
[0.26]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.25...v0.26
[0.25]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.24...v0.25
[0.24]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.23...v0.24
[0.23]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.22...v0.23
[0.22]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.21...v0.22
[0.21]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.20...v0.21
[0.20]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.19...v0.20
[0.19]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.18...v0.19
[0.18]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.17...v0.18
[0.17]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.16...v0.17
[0.16]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.15...v0.16
[0.15]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.14...v0.15
[0.14]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.13.1...v0.14
[0.13.1]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.13...v0.13.1
[0.13]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.12...v0.13
[0.12]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.5...v0.12
[0.5]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.4...v0.5
[0.4]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/releases/tag/v0.4
