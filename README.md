# Unity 2D játékfejlesztés

Jegyzet 2D játékfejlesztéshez Unityben, C# nyelven: egy platformer felépítése az első sprite-tól a kész játékig. Azoknak szól, akik programozni már tudnak, de játékmotorral még nem dolgoztak. A fejezetek lépésről lépésre építenek fel egy mintajátékot, a végén pedig a saját projekt következik.

**A mintajáték projektje:** [Unity2DCinderwood2026](https://github.com/JuhaszZoltan/Unity2DCinderwood2026). Minden fejezet végi állapota külön commit és címke (`v0.N` az N. fejezet vége), így bármelyik állapot megnézhető és letölthető; a játék terve (GDD) is ott van. A kész játék a böngészőben is játszható: [juhaszzoltan.github.io/cinderwood](https://juhaszzoltan.github.io/cinderwood/).

**Verzió:** [0.40.2](https://github.com/JuhaszZoltan/Unity2DGameDev2026/releases/tag/v0.40.2) (lásd [CHANGELOG.md](CHANGELOG.md)) · **Licenc:** [CC BY-NC-SA 4.0](LICENSE)

Legfrissebb verzió: https://github.com/JuhaszZoltan/Unity2DGameDev2026/releases/latest

## Jegyzet

[unity-notes.md](unity-notes.md)

| Rész | # | Fejezet | Állapot |
|---|---|---|---|
| I. Alapok | 0 | Hogyan gondolkodik a Unity | első változat |
| | 1 | Környezet, projekt, a szerkesztő ablakai | gépen ellenőrizve, képekkel |
| | 2 | Sprite-ok, jelenet, parallaxis | gépen ellenőrizve, képekkel |
| | 3 | Platformok és prefabok | gépen ellenőrizve, képekkel |
| | 4 | A hős: sprite sheet, Rigidbody 2D, collider | gépen ellenőrizve, képekkel |
| | 5 | Animáció | gépen ellenőrizve, képekkel |
| | 6 | Az első script: mozgás | gépen ellenőrizve, képekkel |
| | 7 | Ugrás | gépen ellenőrizve, képekkel |
| | 8 | Tűzgolyó | gépen ellenőrizve, képekkel |
| | 9 | Kamera | gépen ellenőrizve, képekkel |
| | 10 | Az első játék: lezuhanás, újraindítás | gépen ellenőrizve, képekkel |
| II. Harc | 11 | Sebzés és élet | gépen ellenőrizve, képekkel |
| | 12 | Közelharc és akcióanimációk | gépen ellenőrizve, képekkel |
| | 13 | Az első ellenség és a szünet | gépen ellenőrizve, képekkel |
| | 14 | A lövő ellenség | gépen ellenőrizve, képekkel |
| | 15 | A HUD és a szünetpanel | gépen ellenőrizve, képekkel |
| | 16 | Hang | gépen ellenőrizve, képekkel |
| | 17 | Tilemap: az első kész pálya | gépen ellenőrizve, képekkel |
| III. Rendszerek | 18 | Képességek: mana, töltetek, képességsáv | gépen futtatva, képekkel |
| | 19 | Tárgyak és inventory: adatlapok, táska, zsákmány, zárt kapu | gépen futtatva, képekkel |
| | 20 | Több pálya: kijárat, scene-váltás, megmaradó adatok | gépen futtatva, képekkel |
| | 21 | Menük: a játék állapota, főmenü, vereség, győzelem | gépen futtatva, képekkel |
| | 22 | Közös felület és táska: UI-jelenet, táskapanel | gépen futtatva, képekkel |
| | 23 | Beállítások: hangerő, teljes képernyő, gombkiosztás | gépen futtatva, képekkel |
| | 24 | Mentés és betöltés: mentési helyek, JSON, állandó azonosító | gépen futtatva, képekkel |
| IV. Világ | 25 | Fizikai játékszerek: egyirányú és mozgó platform, kötélhíd, lengő rönk, csapóajtó, ugrasztó gomba | gépen futtatva, képekkel |
| | 26 | Fények és hangulat: 2D fények, lobogó parázstartó, utómunka; végigjátszás és javítás | gépen futtatva, képekkel |
| | 27 | Ellenőrzőpont: mire emlékezzen a pálya, véglegesítés és visszavonás | gépen futtatva, képekkel |
| | 28 | Karakterválasztó: a második hős, közös ősosztály a képességeknek | gépen futtatva, képekkel |
| | 29 | Párbeszéd: szereplő, akivel beszélni lehet, elágazó válaszokkal | gépen futtatva, képekkel |
| | 30 | Új külső: a második pálya átöltöztetése toronnyá, Rule Override Tile | gépen futtatva, képekkel |
| | 31 | Új ellenségek: repülő szem, csontváz, közös ősosztály | gépen futtatva, képekkel |
| | 32 | Főellenség: szakaszok, coroutine, zárt terem, a játék vége | gépen futtatva, képekkel |
| | 33 | Nehézségi szintek | gépen futtatva, képekkel |
| | 34 | Játékérzet: képernyőrázkódás, megállított pillanat, vörös keret | gépen futtatva, képekkel |
| | 35 | Build és közzététel (Windows, Web) | gépen futtatva, képekkel |
| | 36 | Ráadás: a játék átvitele Androidra | gépen futtatva, képekkel |
| V. Saját projekt | 37 | Csapatmunka, játékteszt, bemutató | Git-próbák lefuttatva |
| VI. Utómunka | 38 | Az íjász, a harmadik hős: felhúzott lövés, ívben repülő nyíl | gépen futtatva, képekkel |
| | 39 | Guggolás: alacsony járat, szinkronizált Animator-rétegek | gépen futtatva, képekkel |
| | 40 | Az első kritika: a kamera a playteszt után, mérés és új kiadás | gépen futtatva, képekkel |
| Függelékek | A | Hol találom? Kérdés és script szerint | kész |
| | B | Hibakereső: üzenetek, töréspont, tünetek | kész |
| | C | Gyorsbillentyűk | kész |
| | D | C#-minták a játékból | kész |
| | E | Régi Unity-anyagok olvasása | kész |
| | K | Kiegészítő: a játék a saját weboldaladon | böngészőben kipróbálva, képekkel |

A jegyzet Unity 6.7 LTS-re (6000.7) készül, a Universal 2D sablonra. A képernyőképek a 6000.7.0f1 változatról valók.

## Mappaszerkezet

```text
Unity2DGameDev2026/
├── unity-notes.md            a jegyzet (ebből készül a PDF)
├── gdd-template.md           üres game design document sablon a saját projekthez (angolul)
├── img/
│   ├── school_crest.png      az iskola címere a fedőlaphoz
│   └── chNN-*.png, *.jpg     képernyőképek a Unity szerkesztőről, fejezetenként
├── tools/
│   ├── build.sh              a PDF újraépítése egy lépésben
│   └── pdf/
│       ├── build_collection.sh       Markdown → HTML (pandoc) → PDF (Chromium)
│       ├── collection_preprocess.py  PDF-előkészítés: fedőlap, oldaltörések, összetartozó blokkok
│       ├── build_pdf.js              HTML → PDF Playwrighttal, lábléccel
│       ├── test_sheet.css            alapstílus
│       ├── task_collection.css       fedőlap, dobozok, tördelés
│       ├── notes.css                 a jegyzetek közös kiegészítései
│       └── unity.css                 ennek a jegyzetnek a kiegészítései
├── CHANGELOG.md
├── LICENSE                   CC BY-NC-SA 4.0, teljes szöveg
└── README.md
```

A `<!-- pdf-… -->` megjegyzések csak a PDF-építést vezérlik, a Markdown nézetben nem látszanak.

## A fejezetek kipróbálása

Kell hozzá: Unity Hub, Unity 6.7 LTS szerkesztő, Visual Studio 2026 a *Game development with Unity* workloaddal, és Git. A telepítést az 1. fejezet írja le lépésenként. Minden eszköz ingyenes.

A grafika szabadon felhasználható (CC0) csomagokból való; a forrásokat a fejezetek és a mintaprojekt `CREDITS.md` fájlja sorolják fel.

## A PDF elkészítése

Kell hozzá: Python 3, [pandoc](https://pandoc.org/), Node.js és [Playwright](https://playwright.dev/) (Chromiummal), valamint az [Inter](https://rsms.me/inter/) betűtípus.

```sh
sh tools/build.sh
```

Az eredmény a `unity-notes.pdf`, amelyet a `.gitignore` kihagy a repóból. A kész PDF a kiadások (releases) oldaláról tölthető le.

## Verziószámozás

A verziószám a [Semantic Versioning](https://semver.org/lang/hu/) szerkezetét követi (MAJOR.MINOR.PATCH), egy jegyzetre alkalmazva:

- **MAJOR:** az 1.0 akkor jelenik meg, amikor minden fejezet kész és lektorált.
- **MINOR:** a legutolsó kész fejezet sorszáma. A 0.21 a 0–21. fejezetet tartalmazza, és a mintaprojekt `v0.21` címkéjével jár párban. A korábbi állapotok a `v0.4`–`v0.20` címkén érhetők el.
- **PATCH:** javítás, pontosítás, tördelés a meglévő fejezetekben (például 0.4.1).

A változások részletei a [CHANGELOG.md](CHANGELOG.md) fájlban vannak.

## Közreműködők

Összeállította: [Juhász Zoltán](https://www.linkedin.com/in/juhaszzoltan/).

Készült [Brian Sinasac](https://brian-sinasac.itch.io/) leckéi nyomán.

Készült a [BMSZC Verebélÿ László Technikum](https://www.verebelyszki.hu/) számára.

## Licenc

[Creative Commons Nevezd meg! – Ne add el! – Így add tovább! 4.0 Nemzetközi](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.hu) (CC BY-NC-SA 4.0). Szabadon felhasználható és átdolgozható nem kereskedelmi célra, a szerző megnevezésével, és az átdolgozás is csak ugyanezzel a licenccel adható tovább. A teljes szöveg a [LICENSE](LICENSE) fájlban van.
