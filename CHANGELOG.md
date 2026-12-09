# Változásnapló

A formátum a [Keep a Changelog](https://keepachangelog.com/) ajánlását követi, a verziószámok a [Semantic Versioning](https://semver.org/lang/hu/) szerint változnak. A MINOR szám a legutolsó kész fejezet sorszáma.

## [Unreleased]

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

[Unreleased]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.5...HEAD
[0.5]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.4...v0.5
[0.4]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/releases/tag/v0.4
