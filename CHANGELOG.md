# Változásnapló

A formátum a [Keep a Changelog](https://keepachangelog.com/) ajánlását követi, a verziószámok a [Semantic Versioning](https://semver.org/lang/hu/) szerint változnak. A MINOR szám a legutolsó kész fejezet sorszáma.

## [0.10] – 2026-12-10

### Változott

- A 0–10. fejezet szövege és ábrái utólag egységesítve: megegyeznek a 0.12-es kiadás megfelelő fejezeteivel (2. fejezet: tipikus hiba az egyező rajzolási sorrendről (2.4. pont); 4. fejezet: a hős collidere két képponttal a fűbe engedi a talpat; 7. fejezet: az Animator gráfja keresztező nyilak nélkül). Ez az állapot a mintaprojekt `v0.10` címkéjének párja.
- A jegyzet és a mintaprojekt Unity 6.7 LTS-re (6000.7.0f1) állt át. A 0–5. fejezet lépései, menünevei és ablakszövegei a 6.7-es szerkesztőhöz igazodnak, és minden képernyőkép újra készült.
- 1. fejezet: a sablon maradékainak (`Readme`, `TutorialInfo`, `Scenes`) eltávolítása a 6.7 szerint; az új jelenet a **New Scene** ablakból, a *Lit 2D (URP)* sablonból készül; a Build Profiles ablak új elrendezése.
- 3. fejezet: a Sprite Editor 6.7-es eszköztára és mentési ablaka; a prefab-példány Inspector-sora és az Overrides panel új szövegei.
- 5. fejezet: az átmenetnél előbb a feltétel, utána a **Has Exit Time** kikapcsolása (fordított sorrendben a Console figyelmeztet); a **Samples** mező a fogaskerék menüből kapcsolható be.
- `gdd-template.md`: a motor sora Unity 6.7 LTS.
- A fejezetek végi állapotlinkek az 1–3. fejezetnél a mintaprojekt megfelelő commitjára mutatnak.

### Hozzáadva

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

[Unreleased]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.5...HEAD
[0.5]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/compare/v0.4...v0.5
[0.4]: https://github.com/JuhaszZoltan/Unity2DGameDev2026/releases/tag/v0.4
