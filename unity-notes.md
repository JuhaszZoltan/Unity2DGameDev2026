# Unity 2D játékfejlesztés

<!-- pdf-cover-begin -->
<!-- pdf-only
<div class="cover-school">
<img src="img/school_crest.png" alt="címer">
<p>Budapesti Műszaki Szakképzési Centrum<br><strong><a href="https://www.verebelyszki.hu/">Verebélÿ László Technikum</a></strong></p>
</div>
<p class="cover-title">Unity 2D játékfejlesztés</p>
<p class="cover-sub">Egy platformer felépítése az első sprite-tól a kész játékig · Unity 6.7 LTS</p>
-->

<div class="credits">

Összeállította: [Juhász Zoltán](https://www.linkedin.com/in/juhaszzoltan/)

Készült [Brian Sinasac](https://brian-sinasac.itch.io/) leckéi nyomán

Licenc: [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.hu)

</div>

<!-- pdf-only
<p class="cover-year">2026</p>
-->
<!-- pdf-cover-end -->

## A jegyzetről

**Mi a cél?** A jegyzet végére felépítesz egy teljes, kétdimenziós platformjátékot: a hős fut, ugrik, közelről üt és varázsol, az ellenségek járőröznek és lőnek, van életcsík, tárgylista, több pálya, főmenü, és a végén egy futtatható játék, amit bárkinek elküldhetsz. A játék Windowsra készül; a végén ráadásként a telefonodra is átvisszük. Közben megtanulod, hogyan működik a Unity, és eleget ahhoz, hogy utána a **saját játékodat** is megépítsd egy 2–3 fős csapatban, saját grafikával.

**Mire épít?** Arra, hogy programoztál már: tudod, mi a típus, a változó, a függvény, az osztály és a paraméter. Ezeket a jegyzet nem magyarázza. A Unityt viszont nulláról kezdjük, mert egy játékmotorban másképp kell gondolkodni, mint egy konzolos vagy ablakos programban. Erről szól a 0. fejezet; ne ugord át.

**A mintajáték.** A neve **Cinderwood**: egy varázslótanonc átverekszi magát egy elátkozott erdőn, hogy újra meggyújtsa az őrtorony jelzőtüzét. A játék teljes terve külön dokumentumban van: ez a **GDD** (game design document, játéktervezési dokumentum). Olvasd el az elején: ilyet fogsz írni te is a saját játékodhoz.

A játék projektje külön repóban épül, fejezetről fejezetre: [Unity2DCinderwood2026](https://github.com/JuhaszZoltan/Unity2DCinderwood2026). A GDD is ott van: [docs/cinderwood-gdd.pdf](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/main/docs/cinderwood-gdd.pdf).

**Hogyan használd?**

- A fejezeteket sorban dolgozd fel, a gépnél ülve. Minden lépésnél le van írva, **hol** kell kattintani, és **mit kell látnod** utána.
- A menüket így jelöljük: **Edit > Project Settings** azt jelenti: az *Edit* menüben a *Project Settings* pont.
- A jegyzet Unity 6.7 LTS-re (6000.7) készült, a képernyőképek is ezen a verzión. A te gépeden apróságok eltérhetnek. Ahol kép helyett szürke, szaggatott keretes doboz áll, ott a kép később kerül be: a doboz leírja, mit kell látnod.
- A **Próbáld ki** feladatoknál változtass meg valamit, és figyeld meg, mi történik. Itt tanulsz a legtöbbet.
- A fejezet végi **Ellenőrizd** listán menj végig, mielőtt továbblépsz.
- Ha elakadsz: a fejezetek végén ott a link a projekt **akkori állapotára**, a mintaprojekt repójának egy címkéjére (`v0.N` az N. fejezet vége). A link a böngészőben nyílik meg, ott megnézheted, mit írtál másképp.
- Ha később csatlakozol, vagy hiányoztál: a 2. fejezettől minden fejezet elején ott a **kiindulóállapot**, vagyis az előző fejezet végi címke, és a parancs, amellyel letöltheted. Git nélkül ugyanez zipként is letölthető a mintaprojekt README-jének táblázatából. A letöltött mappát a Unity Hub **Projects** lapján az **Add** gombbal add hozzá, és nyisd meg. Az első megnyitás percekig tart: a Unity ekkor építi fel a `Library` mappát, amely szándékosan nincs a repóban. Ha a megnyitás után üres jelenetet látsz, nyisd meg a jelenetet az `Assets/_Project/Scenes` mappából (1. fejezet, hibatábla). A fejezet közben behozandó grafikai csomagokat mindig a fejezet írja le.

**Eszközök.** Unity 6.7 LTS (az LTS a hosszú távú támogatású kiadást jelenti: két évig javítják, ezért egy csapat végig ugyanazzal dolgozhat), Visual Studio 2026, Git. Minden ingyenes.

**Elnevezés.** A kódban minden azonosító angol, ahogy a szakmában szokás. A stílus a Microsoft C#-konvencióját és a Unity ajánlását követi: az osztály, a metódus és a publikus tag `PascalCase`, a helyi változó és a paraméter `camelCase`, a privát mező `_camelCase`.

<!-- pdf-page-break -->

## Fejezetek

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
| | 24–25 | Karakterválasztó, mentés és betöltés | készül |
| IV. Világ | 26–28 | Fizikai játékszerek, fények, build és közzététel (Windows, Web) | készül |
| | 29 | Ráadás: a játék átvitele Androidra | készül |
| V. Saját projekt | 30 | Csapatmunka, játékteszt, bemutató | készül |

---

# 0. fejezet: Hogyan gondolkodik a Unity

Ebben a fejezetben még nem kell gép. Azt nézzük meg, miben más egy játék, mint azok a programok, amiket eddig írtál, és mit jelent az a néhány szó, amit a Unityben percenként hallani fogsz. Ha ezek megvannak, az 1. fejezettől kezdve minden lépésnél érteni fogod, mit miért csinálsz.

## 0.1 Egy játék soha nem vár rád

Egy konzolos program fentről lefelé fut, és a végén kilép. Ha adatot kér, megáll és vár. Egy ablakos program (például egy Windows Forms alkalmazás) eseményekre vár: amíg nem kattintasz, nem történik semmi.

Egy játék nem vár. Akkor is történik benne valami, ha hozzá sem érsz a billentyűzethez: az ellenség járőrözik, a lövedék repül, a hős zuhan. Ezért a játék egyetlen nagy ciklus, ami másodpercenként sokszor (jellemzően 60-szor vagy többször) lefut. Egy kör neve **képkocka (frame)**, a ciklusé **game loop**.

```
        +--------------------------------------------+
        |                                            |
        v                                            |
  bemenet olvasása  -->  a világ léptetése  -->  kirajzolás
  (mit nyomott meg       (mozgás, fizika,        (a képernyőre)
   a játékos?)            ütközés, szabályok)
```

Ezt a ciklust nem te írod meg. A ciklus a **játékmotoré (game engine)**, vagyis a Unityé. A Unityben nincs `Main` metódus, amit te írsz, és nincs `while (true)`. A motor fut, és a megfelelő pillanatokban **meghívja a te kódodat**. A te dolgod annyi, hogy megmondod: „minden képkockában ezt csináld ezzel az objektummal”.

> **Jegyezd meg:** a Unityben nem te hívod a motort, hanem a motor hív téged.

## 0.2 Scene, GameObject, component

Három szó, amire minden épül.

**Scene (jelenet).** A játék egy darabja: egy pálya, egy menü. Olyan, mint egy színpad: amit ráteszel, az van a játékban. A scene egy fájl a projektben.

**GameObject.** Minden, ami a scene-ben van: a hős, egy platform, a kamera, egy fény, de egy láthatatlan „itt kezd a játékos” pont is. A GameObject önmagában szinte semmi: egy **üres doboz**, aminek neve és helye van.

**Component (komponens).** Amit a dobozba teszel, attól lesz a GameObject valami. Minden component egyetlen képességet ad:

| Component | Mit ad a GameObjectnek |
|---|---|
| Transform | hely, forgás, méret (ez minden GameObjecten ott van, nem vehető le) |
| Sprite Renderer | kirajzol egy képet, vagyis látszik |
| Rigidbody 2D | hat rá a fizika: esik, lökhető, van sebessége |
| Box Collider 2D | van alakja, neki lehet ütközni |
| Animator | váltogatja az animációit |
| Audio Source | hangot ad ki |
| a te scripted | azt csinálja, amit te írtál |

Egy goblin tehát nem egy `Goblin` osztály, hanem egy GameObject, amin ezek vannak:

```
Goblin (GameObject)
 ├─ Transform             hol van
 ├─ Sprite Renderer       hogy néz ki
 ├─ Animator              mikor melyik animáció megy
 ├─ Rigidbody 2D          esik, mozog
 ├─ Capsule Collider 2D   neki lehet menni
 ├─ Health (script)       van élete, sebezhető
 └─ GoblinPatrol (script) járőrözik, rohamoz
```

Ha a `Health` scriptet ráteszed egy ládára, a láda is sebezhető lesz. Ha leveszed a goblinról a Rigidbody 2D-t, nem esik le többé. A képességeket **összerakod**, nem örökölteted. Ezt hívják kompozíciónak, és ez a Unity legfontosabb gondolata.

> **Miben más ez, mint amit eddig tanultál?** Eddig egy osztály leírta az adatot és a viselkedést is, és te hoztad létre a példányait: `new Goblin()`. A Unityben a „dolog” a GameObject, a viselkedése apró, újrafelhasználható darabokból áll, és a példányokat a motor hozza létre.

A GameObjectek egymásba is tehetők: a hős kezében lévő bot a hős **gyereke (child)**, a hős a **szülője (parent)**. Ha a szülő mozog, a gyerek vele megy. Ezt a 0.8. pontban még előveszzük.

## 0.3 A script is component

A saját kódod is component. Úgy lesz az, hogy az osztályod a `MonoBehaviour` osztályból származik:

```csharp
using UnityEngine;

public class Spinner : MonoBehaviour
{
    [SerializeField] private float _degreesPerSecond = 90f;

    private void Update()
    {
        transform.Rotate(0f, 0f, _degreesPerSecond * Time.deltaTime);
    }
}
```

Ha ezt a scriptet ráteszed egy GameObjectre, az forogni fog. Négy dolgot érdemes észrevenni rajta, mert mind eltér attól, amit megszoktál.

**1. Nincs `new`.** Soha nem írsz olyat, hogy `new Spinner()`. A példányt a motor hozza létre, amikor a GameObject létrejön. Egy script annyi példányban él, ahány GameObjecten rajta van: ha tíz érmén van `Spinner`, tíz példánya van, mindegyik a saját érméjét forgatja.

**2. Nincs konstruktor.** Mivel nem te példányosítasz, nem tudsz paramétert átadni. A kezdőértékek máshonnan jönnek: lásd a 0.5. pontot.

**3. A `transform` a „saját” GameObjected.** A scriptben a `transform` annak a GameObjectnek a Transform componentje, amelyiken a script éppen ül; a `gameObject` pedig maga a GameObject. Nem kell megkeresned: ezt minden `MonoBehaviour` örökli.

**4. Az `Update` metódust senki nem hívja a kódodban.** Mégis lefut, minden képkockában. A motor hívja, a neve alapján. Ez a következő pont témája.

> **Szabály:** a fájl neve és az osztály neve egyezzen (`Spinner.cs` és `class Spinner`), és egy fájlban egy `MonoBehaviour` legyen. Így a Unity biztosan megtalálja az osztályt a fájlban, te pedig a fájlt az osztály neve alapján.

## 0.4 Az életciklus: mikor mi fut le

A `MonoBehaviour` osztályban megírhatsz néhány **megadott nevű** metódust. A motor ezeket keresi, és a megfelelő pillanatban meghívja. A nevük **üzenetmetódus (message)** vagy eseményfüggvény (event function).

```
  a GameObject létrejön
          |
          v
       Awake()        egyszer: saját magam előkészítése
          |
       OnEnable()     minden bekapcsoláskor
          |
       Start()        egyszer, az első képkocka előtt
          |
          v
   +--> FixedUpdate()   fix időközönként (alapból másodpercenként 50-szer): fizika
   |      |
   |    OnTriggerEnter2D(), OnCollisionEnter2D() ...   ha a fizika ütközést talált
   |      |
   |    Update()        minden képkockában: bemenet, játéklogika
   |      |
   |    LateUpdate()    minden képkockában, az összes Update után: kamera
   |      |
   +------+   (kirajzolás, aztán jön a következő képkocka)

       OnDisable()    minden kikapcsoláskor
          |
       OnDestroy()    egyszer, amikor a GameObject megszűnik
```

A leggyakoribbak, és hogy mi kerül beléjük:

| Metódus | Mikor fut | Mire való |
|---|---|---|
| `Awake` | egyszer, amikor a GameObject létrejön | a saját componentek megkeresése (`GetComponent`), saját mezők beállítása |
| `Start` | egyszer, az első `Update` előtt | minden, amihez már **más** objektum is kell (azok `Awake`-je addigra lefutott) |
| `Update` | minden képkockában | bemenet olvasása, időzítők, döntések |
| `FixedUpdate` | fix időközönként, a fizika lépése előtt | minden, ami a Rigidbody-t mozgatja: sebesség, erő |
| `LateUpdate` | minden képkockában, az összes `Update` után | ami másokat követ, például a kamera |
| `OnTriggerEnter2D`, `OnCollisionEnter2D` | amikor ez a GameObject ütközik valamivel | találat, felvétel, sebzés |
| `OnDestroy` | amikor a GameObject megszűnik | leiratkozás, takarítás |

Három dolog, amin a kezdők el szoktak csúszni:

- **A név betűre számít.** Ezek nem `override` metódusok, a fordító nem ellenőrzi őket. Ha `update`-et vagy `OnTriggerEnter2d`-t írsz, a program lefordul, hibaüzenet nincs, a metódus pedig soha nem fut le. Ha valami „egyszerűen nem történik meg”, először a metódus nevét nézd meg.
- **Az `Update` és a `FixedUpdate` nem ugyanannyiszor fut.** Az `Update` annyiszor, ahány képkockát a gép ki tud rajzolni (egy erős gépen 300-szor, egy gyengén 40-szer másodpercenként). A `FixedUpdate` mindig ugyanannyiszor, mert a fizikának egyenletes lépések kellenek. Ebből lesz az egyik legfontosabb szabályunk a 6. fejezetben: **a bemenetet az `Update`-ben olvassuk, a fizikát a `FixedUpdate`-ben mozgatjuk.**
- **Egy képkocka nem mindig ugyanannyi ideig tart.** Ezért van a `Time.deltaTime`: az előző képkocka óta eltelt idő másodpercben. A fenti `Spinner` azért szoroz vele, hogy a forgás **másodpercenként** legyen 90 fok, ne képkockánként. Ha kihagynád, egy gyors gépen gyorsabban forogna az érme.

> **Jegyezd meg:** amit az `Update`-ben „sebességként” használsz, azt mindig szorozd `Time.deltaTime`-mal. Így a játék minden gépen ugyanolyan gyors.

## 0.5 Az Inspector a konstruktor helyett

Ha nincs konstruktor, honnan tudja a goblin, hogy mennyi az élete, és honnan a főellenség, hogy neki tízszer annyi?

A válasz a `[SerializeField]`. A fenti scriptben ez áll:

```csharp
[SerializeField] private float _degreesPerSecond = 90f;
```

Az így megjelölt mező megjelenik a Unity szerkesztőjében, az **Inspector** ablakban, „Degrees Per Second” néven, és ott **GameObjectenként** átírható. Az egyik érme forog 90 fokot másodpercenként, a másik 360-at, pedig ugyanaz a script van rajtuk. A beállított értéket a Unity elmenti a scene-be: ezt jelenti a **szerializálás (serialization)**.

Három következmény:

- **A kódban lévő érték csak alapérték.** Azt kapja a mező, amikor a scriptet először ráteszed egy GameObjectre. Ha utána az Inspectorban átírod, az Inspector értéke számít. Ha később a kódban írod át a `90f`-et `180f`-re, a már meglévő GameObjecteken **nem változik semmi**. Ez az első hetek leggyakoribb „miért nem működik?” kérdése.
- **A játék hangolása nem programozás.** A sebességet, az ugrás erejét, az életet az Inspectorban állítod, a kód újrafordítása nélkül, akár játék közben is.
- **Amit játék közben (Play módban) állítasz át, az a játék leállításakor elvész.** Erről az 1. fejezetben lesz szó.

Miért `private`, ha kívülről állítjuk? Mert csak a **szerkesztő** állítja, más script ne nyúljon bele. A `public` mező is megjelenne az Inspectorban, de azt bármelyik másik osztály átírhatná. A `[SerializeField] private` a kettőt szétválasztja: az Inspector látja, a többi kód nem.

## 0.6 Hogyan találják meg egymást az objektumok

Egy script ritkán dolgozik egyedül. A mozgató scriptnek kell a Rigidbody, a lövedéknek kell tudnia, kit talált el, a HUD-nak kell a hős élete. Három alapeset van.

**1. Component ugyanazon a GameObjecten: `GetComponent`.**

```csharp
private Rigidbody2D _rigidbody;

private void Awake()
{
    _rigidbody = GetComponent<Rigidbody2D>();
}
```

Egyszer kérjük el, az `Awake`-ben, és eltesszük egy mezőbe. Nem kérjük el újra minden képkockában.

**2. Másik GameObject, amit előre ismerünk: behúzzuk az Inspectorban.**

```csharp
[SerializeField] private Transform _firePoint;
[SerializeField] private GameObject _fireboltPrefab;
```

Ezek a mezők az Inspectorban üres rekeszként jelennek meg, és a megfelelő GameObjectet egérrel beléjük lehet húzni. Ez a Unity saját „függőségátadása”: nem a kód keresi meg, amire szüksége van, hanem a szerkesztőben kötöd össze.

**3. Másik GameObject, amivel a játék közben találkozunk: az ütközés adja át.**

```csharp
private void OnTriggerEnter2D(Collider2D other)
{
    if (other.CompareTag("Player"))
    {
        // az "other" az, aki belénk jött
    }
}
```

Ha egy behúzandó rekeszt üresen felejtesz, a mező értéke `null`, és a játék futás közben hibát ír a Console ablakba (`UnassignedReferenceException` vagy `NullReferenceException`). A hibaüzenetre duplán kattintva a Unity megmutatja a sort. Ez lesz a leggyakoribb hibaüzeneted; a megoldás szinte mindig az, hogy valamit nem húztál be az Inspectorban.

## 0.7 Prefab: a GameObject mint minta

Egy pályán húsz goblin van. Ha mindegyiket külön raknád össze, és utána kiderülne, hogy túl gyorsak, húsz helyen kellene átírni.

A **prefab** egy elmentett GameObject-minta: egyszer összerakod a goblint a componentjeivel és a beállításaival, elmented prefabként, és a pályára a **példányait (instance)** teszed. Ha a mintát módosítod, minden példány követi.

A prefab a kódból is létrehozható játék közben. Így lesz lövedék, robbanás, zsákmány:

```csharp
Instantiate(_fireboltPrefab, _firePoint.position, _firePoint.rotation);
```

Megszüntetni pedig így lehet:

```csharp
Destroy(gameObject);          // ez a GameObject tűnjön el
Destroy(gameObject, 2f);      // 2 másodperc múlva
```

> **Miben más ez?** GameObjectet nem `new`-val hozol létre, hanem `Instantiate`-tel, egy mintából. És nem „elengeded”, hogy a szemétgyűjtő majd eltakarítsa, hanem kimondod: `Destroy`.

## 0.8 Hely, méret, irány

- A 2D világban az **x tengely jobbra**, az **y tengely felfelé** nő. (A képernyő-koordinátáknál megszokott „y lefelé nő” itt nem érvényes.)
- A távolság mértékegysége a **unit**. A fizika úgy számol vele, mintha 1 unit 1 méter lenne. A mi játékunkban 1 unit egy pályacsempe (tile) szélessége lesz.
- Egy pontot vagy irányt a `Vector2` (x, y) vagy a `Vector3` (x, y, z) ír le. A 2D játék is háromdimenziós térben él; a z-t ritkán használjuk.
- A `Transform` három dolgot tárol: `position` (hely), `rotation` (forgás), `localScale` (méret).

A gyerek GameObject helye a szülőjéhez képest értendő. Ha a hős a (10, 2) ponton áll, és a botja végén lévő „innen indul a tűzgolyó” pont helyi helye (0,8; 0,3), akkor az a világban a (10,8; 2,3) ponton van, és ha a hős továbbmegy, megy vele. A `transform.position` mindig a világbeli helyet adja, a `transform.localPosition` a szülőhöz viszonyítottat.

## 0.9 Összefoglaló: amit máshogy kell gondolni

| Eddig így csináltad | A Unityben így van |
|---|---|
| a program a `Main`-ben indul | a motor fut, és meghívja a scriptjeid metódusait |
| `new Goblin()` | prefab és `Instantiate` |
| a konstruktor állítja be a kezdőértéket | az Inspector (`[SerializeField]`), a többit az `Awake` és a `Start` |
| az objektum megszűnik, ha nincs rá hivatkozás | `Destroy` |
| egy nagy osztály mindent tud | sok kis component, mindegyik egy dolgot tud |
| az osztály metódusait te hívod | az üzenetmetódusokat (`Update`, `OnTriggerEnter2D`) a motor hívja, név szerint |
| a paramétert átadod | a hivatkozást az Inspectorban behúzod, vagy `GetComponent`-tel elkéred |
| a ciklusod addig fut, amíg kell | egy `Update` egy képkocka; ami „idővel” történik, azt képkockánként kell léptetni (`Time.deltaTime`) |

<!-- pdf-page-break -->

## Ellenőrző kérdések

Válaszolj fejben vagy a füzetedbe, mielőtt továbblépsz.

1. Miért nincs `Main` metódus egy Unity-projektben?
2. Egy GameObjecten nincs Sprite Renderer. Mit jelent ez a játékban?
3. Ugyanaz a `Spinner` script van öt érmén. Hány példánya van a `Spinner` osztálynak? Ki hozta létre őket?
4. Megírtad az `Update` metódust, a játék lefordul, de a metódus nem csinál semmit. Mi az első, amit megnézel?
5. A kódban `_speed = 5f` áll. Átírod `8f`-re, de a hős ugyanolyan gyors maradt. Miért?
6. Melyik metódusba teszed: (a) a billentyűzet figyelését, (b) a Rigidbody sebességének beállítását, (c) a kamera mozgatását a hős után?
7. Miért szorozzuk a sebességet `Time.deltaTime`-mal az `Update`-ben?
8. Mi a különbség a `transform.position` és a `transform.localPosition` között?

---

# 1. fejezet: Környezet, projekt, a szerkesztő ablakai

A fejezet végére fent lesz a gépeden minden, ami kell, létrejön a Cinderwood projekt, kiismered magad a Unity szerkesztőjében, és lefut az első saját scripted. A játékból még semmi nem látszik majd, de innentől minden fejezet ebbe a projektbe épít.

**Új fogalmak:** Unity Hub, projektsablon (template), Hierarchy, Scene és Game nézet, Inspector, Project és Console ablak, Play mód.

## 1.1 Telepítés

Három program kell. Ha az iskolai gépen dolgozol, valószínűleg már fent vannak; otthonra így telepítsd.

| Program | Mire való | Honnan |
|---|---|---|
| **Unity Hub** | innen telepíted a Unity szerkesztőt, és innen nyitod meg a projekteket | unity.com/download |
| **Unity 6.7 LTS** (a verziószáma 6000.7-tel kezdődik) | maga a szerkesztő (Unity Editor) | a Hubból |
| **Visual Studio 2026 Community** | ebben írod a C# scripteket | visualstudio.microsoft.com |

A lépések:

1. Telepítsd a **Unity Hubot**, és indítsd el.
2. Jelentkezz be egy Unity-fiókkal (Unity ID). Ha nincs, a Hubból ingyen létrehozható. A Hub ezután felajánlja az ingyenes **Personal** licencet; fogadd el. Tanuláshoz és hobbiprojekthez ez elég.
3. A Hub bal oldalán válaszd az **Installs** lapot, és jobb felül kattints az **Install Editor** gombra.
4. Az **Official releases** lapon keresd meg a **Unity 6.7 LTS** sort, és kattints a mellette lévő **Install** gombra. Most ez áll a lista tetején, **Recommended** jelzéssel. Ha nálad már egy újabb kiadás van legfelül, akkor is a 6.7 LTS-t válaszd: ez a hosszú távon támogatott (LTS, Long Term Support) változat, és a jegyzet minden lépése ezen készült. Fontos, hogy a csapatban mindenki **ugyanazt** a verziót telepítse.
5. A következő ablak a modulokat kínálja fel. Ezeket pipáld be:
   - **Web Build Support**: ezzel lesz a játékból böngészőben futó változat;
   - a Visual Studio telepítését **csak akkor**, ha még nincs a gépeden.
6. Kattints az **Install** gombra. A letöltés több gigabájt, eltart egy ideig; az állását a Hub felső sávjában, a letöltések ikonjánál látod.

Ha egy modul kimaradt, később is pótolható: az **Installs** lapon a verzió soránál **Manage > Manage modules**.

**Képernyőkép:** a Hub **Installs** lapja telepítés után. A verzió sorában kis címkék mutatják a telepített modulokat (itt Android, Web és Windows); jobbra a **Manage** gomb.

<p class="figure"><img class="shot" src="img/ch01-hub-installs.png" alt="Unity Hub, Installs lap a telepített Unity 6.7 LTS sorával" width="560"></p>

Ha a Visual Studio már korábban fent volt, ellenőrizd, hogy telepítve van-e hozzá a Unity-támogatás: indítsd el a **Visual Studio Installer** programot, a Visual Studio 2026 soránál kattints a **Modify** gombra, és pipáld be a **Game development with Unity** workloadot. E nélkül a Visual Studio nem ismeri a Unity osztályait, és nem segít a kódkiegészítéssel.

## 1.2 Az új projekt

1. A Hubban válaszd a **Projects** lapot, és kattints a **New project** gombra.
2. Bal felül ellenőrizd, hogy az **Editor version** a 6.7 LTS (6000.7-tel kezdődik).
3. A sablonok közül válaszd a **Universal 2D** kártyát. Ez az első a sorban, de a Hub előre a mellette lévő **Universal 3D** kártyát jelöli ki, ezért kattints át rá. Ha nem látod, a kereső melletti legördülő listát állítsd **Core**-ra. Ha a kártyán letöltés ikon van, a sablont előbb le kell tölteni: kattints rá, és várd meg.
4. Jobb oldalon:
   - **Project name:** írd be, hogy `Cinderwood`. Gépelés közben a mező alatt lenyílik egy lista három lehetőséggel: **Create new Unity project ID**, **Create new local project**, **Link to existing Unity project ID**. Te a **Create new local project** sort válaszd (ha nem ez van kijelölve): a projekt a saját gépeden lesz, a megosztásáról a Git gondoskodik majd. A mező elején ilyenkor egy kis monitor ikon áll.
   - **Location:** kattints a mezőre, és a mappaválasztóban jelölj ki egy olyan mappát, amit megtalálsz, és aminek az útvonalában nincs ékezet és szóköz, például `C:\UnityProjects`. A Unity ezen belül maga hozza létre a `Cinderwood` mappát.
   - a **Use AI Assistant** és a **Use Unity CLI** jelölőnégyzet maradjon üres;
   - a **Source control provider** beállításnál ne válassz szolgáltatót. A projektet az 1.7. pontban saját kezűleg tesszük Gitbe, hogy lásd, mi történik.
5. Kattints a **Create project** gombra.

A Hub gyakran frissül, ezért ez az oldal nálad kicsit másképp nézhet ki. Régebbi Hubban a jelölőnégyzetek helyén a **Connect to Unity Cloud** és a **Use Unity Version Control** áll: mindkettőből vedd ki a pipát. Ha a Location alatt piros hibaüzenet jelenik meg (a Hub oda nem hozhat létre projektet), válassz másik mappát, például egy sajátot a Dokumentumok alatt.

A szerkesztő a legelső indításakor megmutatja a felhasználási feltételeket (**Unity Editor Software Terms**): pipáld be, hogy elolvastad és elfogadod, majd kattints az **Accept and Continue** gombra.

Az első megnyitás percekig tart, mert a Unity ilyenkor tölti le és dolgozza fel a sablon csomagjait.

**Képernyőkép:** a Hub **New project** oldala kitöltve. Bal felül a Universal 2D kártya van kijelölve; jobbra a projekt neve (előtte a monitor ikon jelzi, hogy helyi projekt), a két üres jelölőnégyzet és a beállítatlan Source control provider. (A szervezet nevét és a mappa útvonalát a képről letakartuk.)

<p class="figure"><img class="shot" src="img/ch01-hub-new-project.png" alt="Unity Hub, New project oldal a Universal 2D sablonnal" width="747"></p>

**Miért ez a sablon?** A „Universal” az **URP**-re (Universal Render Pipeline) utal: ez a Unity mai rajzolórendszere. A „2D” azt jelenti, hogy a projekt eleve 2D-re van beállítva: a kamera síkban néz, a képeket a Unity sprite-ként importálja, és fent vannak a 2D-s csomagok (sprite-szerkesztő, tilemap, animáció). Régebbi oktatóanyagokban a „2D (Built-In Render Pipeline)” sablont látod. Ez a lista végén még megvan, de a kártyáján figyelmeztető háromszög áll: a Built-In Render Pipeline a Unity 6.5 óta kivezetés alatt áll (deprecated), új projektet nem építünk rá.

## 1.3 Mi van a projekt mappájában

Nyisd meg a projekt mappáját a Fájlkezelőben. Ezt látod:

| Mappa | Mi van benne | Git |
|---|---|---|
| `Assets` | **minden, amit te adsz a játékhoz:** képek, hangok, scriptek, scene-ek, prefabok | igen |
| `Packages` | a projektben használt Unity-csomagok listája | igen |
| `ProjectSettings` | a projekt beállításai (fizika, bemenet, minőség, build) | igen |
| `Library` | a Unity saját, feldolgozott másolata mindenről; több gigabájt lehet | **nem** |
| `Temp`, `Logs`, `obj` | átmeneti fájlok | **nem** |
| `UserSettings` | a te szerkesztőbeli beállításaid (ablakelrendezés) | **nem** |

Két szabály, amit már most érdemes megjegyezni:

- **A `Library` mappa bármikor törölhető,** a Unity a következő megnyitáskor újra felépíti (csak sokáig tart). Ha a projekt megmagyarázhatatlanul viselkedik, ez az egyik első gyógymód. Ezért nem is kerül Gitbe.
- **Az `Assets` mappában minden fájl mellett van egy `.meta` fájl.** Ebben tartja a Unity a fájl azonosítóját és importbeállításait. A `.meta` fájl a fájl **része**: együtt kell mozgatni, együtt kell Gitbe tenni. Ezért az `Assets` mappában fájlt mozgatni, átnevezni és törölni **mindig a Unityben** kell, nem a Fájlkezelőben; a Unity így a `.meta` fájlt is viszi vele, és a hivatkozások nem szakadnak el.

## 1.4 A szerkesztő ablakai

Amikor a projekt megnyílik, ezt az elrendezést látod. Ha valamit elhúztál vagy bezártál, az alapelrendezést a jobb felső sarokban lévő **Layout** listából a **Default** pont állítja vissza (ugyanez a főmenüben: **Window > Layouts > Default**). Ha a gépen korábban már volt Unity, a szerkesztő a régi ablakelrendezést is örökölheti: a Default ilyenkor is segít.

```
+------------------------------------------------------------------------+
| File  Edit  Assets  GameObject  Component  Services  Jobs  Window  Help|
|                          [ > ]  [ || ]  [ >| ]                         |
+---------------+----------------------------------+---------------------+
|  Hierarchy    |   Scene   |   Game               |   Inspector         |
|               |                                  |                     |
|  SampleScene  |                                  |   (a kijelölt       |
|   Main Camera |        (a jelenet képe)          |    GameObject       |
|   Global      |                                  |    componentjei)    |
|   Light 2D    |                                  |                     |
+---------------+----------------------------------+                     |
|  Project   |   Console                           |                     |
|  Assets > Scenes, Settings, TutorialInfo ...     |                     |
+--------------------------------------------------+---------------------+
```

**Képernyőkép:** a szerkesztő alapelrendezése az új projekttel; a Hierarchyben a Main Camera van kijelölve, ezért az Inspector a kamera componentjeit mutatja. A Project ablakban a sablon mappái: `Scenes`, `Settings`, `TutorialInfo`, mellettük a `Readme` fájl.

<p class="figure"><img class="shot" src="img/ch01-editor-layout.jpg" alt="A Unity szerkesztő alapelrendezése számozott jelölőkkel" width="747"></p>

① Hierarchy ② Scene nézet ③ a Game nézet füle ④ Inspector ⑤ Project ⑥ a Console füle ⑦ Play, Pause, Step

| Ablak | Mit mutat | A 0. fejezet szavaival |
|---|---|---|
| **Hierarchy** | a megnyitott scene összes GameObjectje, fa szerkezetben | a „színpadon” lévő dobozok listája |
| **Scene** | a jelenet szerkeszthető képe: itt rakod, mozgatod, méretezed az objektumokat | a színpad felülről, a rendező szemével |
| **Game** | amit a játékos látni fog, vagyis a kamera képe | a színpad a nézőtérről |
| **Inspector** | a kijelölt GameObject (vagy fájl) componentjei és azok értékei | a doboz tartalma |
| **Project** | az `Assets` mappa tartalma | a kelléktár |
| **Console** | üzenetek, figyelmeztetések, hibák | amit a program „kiír” |

Felül középen három gomb van: **Play** (indítás), **Pause** (szünet) és **Step** (egy képkocka léptetése).

Az új scene-ben két GameObject van. A **Main Camera** adja a Game nézet képét. A **Global Light 2D** egy fény, ami az egész jelenetet egyenletesen megvilágítja. A fényekről a 27. fejezet szól; addig ne töröld és ne állítgasd. Kattints rájuk a Hierarchyben, és nézd meg az Inspectorban, milyen componentekből állnak. (A nevüket az 1.5. pontban mindjárt átírjuk.)

### Mozgás a Scene nézetben

| Mit szeretnél | Hogyan |
|---|---|
| a nézet eltolása | húzás a lenyomott középső egérgombbal (görgővel) vagy a jobb gombbal |
| közelítés, távolítás | görgő (vagy **Alt** + jobb gombbal húzás) |
| a kijelölt objektum középre hozása | **F** (az egér a Scene nézet fölött legyen); a menüben: **Edit > Frame Selected in Scene** |
| objektum kijelölése | kattintás a Scene nézetben vagy a Hierarchyben |

A Scene nézet eszköztárán a **2D** gombnak bekapcsolva kell lennie. Ha véletlenül kikapcsolod, a jelenetet térben, ferdén látod; kapcsold vissza.

A kijelölt objektumot a Scene nézet eszközeivel alakítod. A gyorsbillentyűik a billentyűzet bal felső sorában vannak:

| Billentyű | Eszköz | Mit csinál |
|---|---|---|
| **Q** | View | csak a nézetet tolja, semmit nem módosít |
| **W** | Move | mozgatás a nyilakkal |
| **E** | Rotate | forgatás |
| **R** | Scale | méretezés |
| **T** | Rect | mozgatás és méretezés a sarkoknál fogva; 2D-ben ezt használjuk a legtöbbet |

## 1.5 Az első GameObject

Mielőtt a játékhoz nyúlnánk, kell egy hely, ahol bármit kipróbálhatsz. Ezt a „homokozót” a jegyzet végéig megtartjuk.

**A mappák.** A Project ablakban kattints jobb gombbal az `Assets` mappára, és válaszd a **Create > Folder** pontot. A mappa neve `_Project` legyen (az aláhúzás miatt mindig a lista elejére kerül). Ezen belül hozd létre a `Scenes` és a `Scripts` mappát. A saját munkád ezentúl mind az `Assets/_Project` alá kerül, így soha nem keveredik össze a letöltött csomagokkal.

**A scene.** Válaszd a **File > New Scene** pontot (**Ctrl+N**). A felugró **New Scene** ablakban a **Lit 2D (URP)** sablon van kijelölve: ez kell nekünk, kattints a **Create** gombra. A listában **Built-in** nevű sablonok is vannak **Deprecated** jelzéssel; ezek a régi rajzolórendszerhez tartoznak, ne válaszd őket. Mentsd el a **Ctrl+S** billentyűvel az `Assets/_Project/Scenes` mappába `Sandbox` néven.

**A nevek.** Az új jelenetben megint ott a kamera és a fény, `Main Camera` és `Global Light 2D` néven. Nevezd át őket: jelöld ki a Hierarchyben, nyomd meg az **F2** billentyűt, és írd be: `MainCamera`, illetve `GlobalLight2D`. A jegyzet innentől így hivatkozik rájuk, és minden új jelenetben ez lesz az első lépés. A szabály, amelyet a projektben végig tartunk:

- a GameObject neve **angol**, a szavak nagybetűvel kezdődnek, **szóköz nélkül** (PascalCase): `MainCamera`, `Player`;
- ha egy üres objektum csak arra való, hogy másokat összefogjon, a szerepéről kapja a nevét: `Background`, `Level`;
- ha ugyanabból több van a pályán, aláhúzás után betűjelet kapnak: `Ground_A`, `Ground_B`;
- a fájlok neve azt mondja meg, kié és mi: `Player_Idle`, `Woods_Ground`.

Miért nem jó a szóköz? A nevekre keresni fogsz, kódból is hivatkozol majd rájuk, és a csapatban mindenkinek ugyanúgy kell leírnia őket. Az egységes név ezt teszi könnyűvé. Az átnevezés semmit nem ront el: a Unity a kamerát nem a neve, hanem a `MainCamera` **tag** alapján találja meg (a tagekről a 4. fejezetben lesz szó).

**A sablon maradékai: ki velük.** A sablon hozott magával egy üres jelenetet, ez volt megnyitva az első indításkor: `Assets/Scenes/SampleScene`. Mellette ott van egy `Readme` fájl és a hozzá tartozó `TutorialInfo` mappa, amelyek csak a sablont mutatják be. Egyikkel sem dolgozunk, és ha a projektben maradnak, később csak bajt okoznak. Aki a projektet megnyitja (te egy újratelepítés után, vagy a csapattársad, aki a GitHubról töltötte le), jó eséllyel a mintajelenetet találja meg elsőnek, üresnek látja, és azt hiszi, elveszett a munka. Most, hogy már a `Sandbox` van megnyitva, szabadulj meg tőlük:

1. A Project ablakban kattints az `Assets` mappában a `Readme` fájlra. Az Inspectorban megjelenik a sablon leírása, az alján a **Remove Readme Assets** gomb. Kattints rá. A Unity megkérdezi: *All contents under Assets/TutorialInfo will be removed, are you sure you want to proceed?* Válaszd a **Proceed** gombot: a `Readme` és a `TutorialInfo` mappa eltűnik.
2. Kattints jobb gombbal az `Assets/Scenes` mappára, és válaszd a **Delete** pontot. A megerősítő ablak (*Delete selected asset?*) kiírja a mappa útvonalát, és figyelmeztet, hogy a törlés nem vonható vissza: ellenőrizd, hogy `Assets/Scenes` áll benne, és hagyd jóvá. **Ne** az `Assets/_Project/Scenes` mappát töröld: abban van a `Sandbox`.
3. Nyisd meg a **File > Build Profiles** ablakot, és bal oldalt legfelül kattints a **Scene List** sorra. Ez a lista mondja meg, mely jelenetekből áll majd a kész játék. A sablon ide is beírta a mintajelenetet: a `Scenes/SampleScene` sor most szürke, a végén a **Deleted** felirat áll. Kattints rá jobb gombbal, és válaszd a **Remove Selection** pontot.
4. A lista most üres. Ez így jó: az első pálya a 2. fejezetben kerül bele. Zárd be az ablakot.

Az `Assets` mappában ezután két mappa marad: a saját `_Project` mappád és a sablon `Settings` mappája (ehhez ne nyúlj, a rajzolórendszer beállításai vannak benne). Később ide kerül még a letöltött csomagok mappája.

**Egy négyzet.**

1. A felső menüben válaszd a **GameObject > 2D Object > Sprites > Square** pontot. A Hierarchyben megjelenik egy `Square` nevű GameObject, a Scene nézetben egy fehér négyzet.
2. Jelöld ki, és nézd meg az Inspectort. Két component van rajta: a **Transform** és a **Sprite Renderer**. A 0. fejezet szerint: van helye, és látszik. Mást nem tud.
3. A Sprite Renderer **Color** mezőjére kattintva adj neki színt.
4. Nevezd át `Box`-ra: az Inspector tetején, a névmezőben, vagy a Hierarchyben kijelölve az **F2** billentyűvel. (Az új objektum neve a létrehozás pillanatában is szerkeszthető: ha rögtön begépeled a nevet, és Entert nyomsz, ez a lépés már kész is.)
5. A Transform **Position** mezőjébe írd be: X = 0, Y = 3.

**Legyen rá hatással a fizika.**

6. Az Inspector alján kattints az **Add Component** gombra, kezdd el gépelni: `rigid`, és válaszd a **Rigidbody 2D** componentet. (Figyelj a „2D”-re: a találatok élén a sima **Rigidbody** áll, és az van kijelölve. Az a 3D fizikához tartozik, és 2D-ben nem működik.)
7. Nyomd meg a **Play** gombot.

A szerkesztő magától a **Game** nézetre vált, a négyzet leesik, és kizuhan a képből. Nem írtál egyetlen sor kódot sem: a dobozba beletetted a „hat rám a fizika” képességet. Állítsd le a játékot ugyanazzal a Play gombbal.

**Legyen min megállnia.**

8. Hozz létre még egy négyzetet (**GameObject > 2D Object > Sprites > Square**), a neve legyen `Ground`.
9. Transform: Position X = 0, Y = -3; Scale X = 10, Y = 1.
10. **Add Component > Box Collider 2D.**
11. Jelöld ki a `Box` objektumot, és arra is tegyél egy **Box Collider 2D** componentet.
12. Play.

Most a doboz megáll a talajon. Vedd észre, hogy a `Ground` nem esik le, pedig nincs alatta semmi: nincs rajta Rigidbody 2D, tehát a fizika nem mozgatja. Collidere viszont van, tehát neki lehet ütközni.

**Képernyőkép:** a `Sandbox` scene Play módban. A doboz a talajon áll; a Hierarchyben a négy objektum (`MainCamera`, `GlobalLight2D`, `Box`, `Ground`), az Inspectorban a `Box` componentjei egymás alatt: Transform, Sprite Renderer, Rigidbody 2D, alatta folytatódik a Box Collider 2D.

<p class="figure"><img class="shot" src="img/ch01-sandbox-play.jpg" alt="A Sandbox scene Play módban, a doboz a talajon áll" width="747"></p>

### Play mód: amit itt állítasz, elvész

Indítsd el a játékot, és **játék közben** írd át a `Box` Rigidbody 2D componentjén a **Gravity Scale** értékét 1-ről 0.1-re. A doboz lassabban esik. Állítsd le a játékot: az érték visszaugrik 1-re.

Ez szándékos. Play módban bármit szabadon kipróbálhatsz, a Unity a leállításkor mindent visszaállít. A baj akkor van, ha elfelejted, hogy éppen Play módban vagy, és tíz percig „dolgozol”. Hogy ez ne fordulhasson elő, színezd át a szerkesztőt Play módban:

1. **Edit > Preferences**, bal oldalon **Colors**.
2. Nyisd le a **General** csoportot (a csoportok csukva jelennek meg), és a **Playmode tint** színt állítsd valami feltűnőre, például halvány pirosra.

Innentől ha a szerkesztő piros, tudod: amit most állítasz, az el fog veszni.

> **Tipp:** ha Play módban találtál egy jó értéket, írd fel, állítsd le a játékot, és utána írd be újra. Egy teljes component értékei át is menthetők: a component jobb felső sarkában a három pont menüjében **Copy Component**, leállítás után ugyanott **Paste Component Values**.

## 1.6 Az első script

1. A Project ablakban lépj be az `Assets/_Project/Scripts` mappába.
2. Jobb gomb, **Create > MonoBehaviour Script**. (Ugyanez megvan a **Create > Scripting** almenüben is, a többi scriptfajta mellett.) A fájl neve szerkeszthető állapotban jelenik meg (`NewMonoBehaviourScript`): írd át `Spinner`-re, és nyomj Entert. A nevet **most** add meg jól: ebből lesz az osztály neve is. Ha később nevezed át a fájlt, az osztály neve a kódban nem változik vele.
3. Kattints duplán a fájlra. Megnyílik a Visual Studio.

Ha nem a Visual Studio nyílik meg: **Edit > Preferences > External Tools**, és az **External Script Editor** listából válaszd a Visual Studiót (a sor neve *Visual Studio*, mögötte szögletes zárójelben a verziószám).

A Unity egy kész vázat ad. Írd át erre:

```csharp
using UnityEngine;

public class Spinner : MonoBehaviour
{
    [SerializeField] private float _degreesPerSecond = 90f;

    private void Update()
    {
        transform.Rotate(0f, 0f, _degreesPerSecond * Time.deltaTime);
    }
}
```

Mentsd el (**Ctrl+S**), és válts vissza a Unityre. A Unity ilyenkor néhány másodpercig dolgozik: újrafordítja a scripteket. Ezt egy felvillanó kis ablak jelzi (*Reloading Domain*); várd meg, amíg eltűnik.

4. Hozz létre egy harmadik négyzetet, a neve legyen `Coin`, a helye X = 4, Y = 0.
5. A `Spinner` scriptet húzd rá a Project ablakból a `Coin` objektumra a Hierarchyben. (Ugyanezt éri el az **Add Component** gomb is, ha beírod: `Spinner`.)
6. Play.

A négyzet forog. Az Inspectorban a `Spinner` componenten ott a **Degrees Per Second** mező: ez a `_degreesPerSecond`. Írd át 360-ra, majd -90-re.

**Képernyőkép:** az Inspector a `Coin` objektummal. Legalul a saját componented: **Spinner (Script)**, rajta a **Degrees Per Second** mező. A szürke Script sor azt mutatja, melyik fájlból jön a component.

<p class="figure"><img class="shot" src="img/ch01-coin-inspector.png" alt="Az Inspector a Coin objektummal és a Spinner componenttel" width="300"></p>

### Mikor mi fut le? Nézzük meg

A 0. fejezet életciklus-ábráját most a saját szemeddel is láthatod. Egészítsd ki a `Spinner` osztályt három metódussal:

```csharp
private void Awake()
{
    Debug.Log($"{name}: Awake");
}

private void Start()
{
    Debug.Log($"{name}: Start");
}

private void OnDestroy()
{
    Debug.Log($"{name}: OnDestroy");
}
```

A `Debug.Log` a Console ablakba ír; ez a Unityben a `Console.WriteLine` megfelelője. A `name` a GameObject neve.

Kattints a **Console** fülre (ha nem látod: **Window > General > Console**), indítsd el, majd állítsd le a játékot. Ezt látod:

```
Coin: Awake
Coin: Start
Coin: OnDestroy
```

A Console minden sor elé odaírja az időpontot, alá pedig szürkével azt, hogy a kód melyik pontjáról jött az üzenet. Az utolsó üzenet a szerkesztő legalsó sorában, az állapotsorban is látszik.

Az `Update`-be **ne** tegyél `Debug.Log`-ot próbaképp sem úgy, hogy ott felejted: másodpercenként több százszor írna, és lelassítaná a szerkesztőt. A Console **Clear** gombja törli az üzeneteket, a **Collapse** az azonosakat egy sorba vonja.

### Ha a kód hibás

Rontsd el szándékosan: töröld ki a pontosvesszőt a `transform.Rotate(...)` sor végéről, mentsd el, és válts a Unityre. A Console-ban piros hibaüzenet jelenik meg a fájl nevével és a sor számával (például `Assets\_Project\Scripts\Spinner.cs(9,69): error CS1002: ; expected`), a Play gombra pedig a játék helyett csak egy felirat jelenik meg a Scene nézet közepén: *All compiler errors have to be fixed before you can enter playmode!* Vagyis: **amíg egyetlen script is fordítási hibás, a játék nem indítható.** A hibaüzenetre duplán kattintva a Visual Studio a hibás sorra ugrik. Javítsd ki.

## 1.7 A projekt első mentése Gitbe

A Unity-projekt sok ezer fájlból áll, és a nagy része (a `Library`) nem való verziókezelőbe. Ezt egy `.gitignore` fájl intézi el.

1. Zárd be a Unityt.
2. A projekt gyökérmappájába (ahol az `Assets` mappa van, **nem** az `Assets` mappába) tedd be a GitHub hivatalos Unity-`.gitignore` fájlját. Itt találod: `github.com/github/gitignore`, a fájl neve `Unity.gitignore`. Mentés után nevezd át erre: `.gitignore`.
3. A projekt mappájában nyiss parancssort, és add ki:

```
git init
git add .
git commit -m "Empty Universal 2D project with sandbox scene"
```

4. Hozz létre egy üres repót a GitHubon, és töltsd fel a projektet a GitHub által kiírt két paranccsal (`git remote add origin …`, `git push -u origin main`).

Ellenőrizd a GitHubon: az `Assets`, a `Packages` és a `ProjectSettings` mappa van fent, a `Library` nincs. Ha a `Library` is felment, a `.gitignore` rossz helyen van, vagy rossz a neve.

A jegyzet a Gitet parancssorból mutatja, mert így látszik, mi történik. Ha grafikus klienst (például GitHub Desktop) vagy a fejlesztőkörnyezeted beépített Gitjét szereted, ugyanezeket a lépéseket ott is megteheted.

A csapatmunkáról (ki mit szerkeszthet egyszerre, mi a teendő ütközésnél) a 30. fejezet szól. Addig elég ennyi: **minden fejezet végén commit.**

## Próbáld ki

1. Tegyél a `Box` objektumra is `Spinner` scriptet. Mi történik Play módban, és miért? (A Rigidbody 2D és a te scripted ugyanazt a Transformot akarja mozgatni.)
2. Játék közben húzd arrébb a `Ground` objektumot a Scene nézetben. Mi történik a rajta álló dobozzal?
3. Kapcsold ki a `Coin` objektumon a `Spinner` componentet a neve előtti jelölőnégyzettel, játék közben. Mit ír ki a Console? Egészítsd ki a scriptet `OnEnable` és `OnDisable` metódussal, és nézd meg újra.
4. Másold le a `Coin` objektumot ötször (**Ctrl+D**), rakd szét őket, és mindegyiknek adj más forgási sebességet. Hány példánya van most a `Spinner` osztálynak?
5. Nevezd át a `Spinner` osztályban az `Update` metódust `update`-re. Lefordul? Forog? Állítsd vissza.

## Ellenőrizd

| | |
|---|---|
| ☐ | A Hubban a projekt mellett 6000.7-tel kezdődő verziószám áll. |
| ☐ | A projekt az `Assets/_Project` mappában tartja a `Scenes` és a `Scripts` mappát. |
| ☐ | Az `Assets/Scenes` mappa (benne a `SampleScene`), a `Readme` és a `TutorialInfo` már nincs a projektben, és a **Scene List** üres. |
| ☐ | A `Sandbox` scene-ben a kamera neve `MainCamera`, a fényé `GlobalLight2D`. |
| ☐ | A `Sandbox` scene-ben a doboz leesik és megáll a talajon. |
| ☐ | A szerkesztő Play módban más színű. |
| ☐ | A scriptre duplán kattintva a Visual Studio nyílik meg, és a `transform.` begépelése után felajánlja a `Rotate` metódust. |
| ☐ | Meg tudod mutatni, melyik ablakban látod: a scene GameObjectjeit, egy GameObject componentjeit, a projekt fájljait, a hibaüzeneteket. |
| ☐ | A projekt fent van a GitHubon, a `Library` mappa nélkül. |

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A Visual Studio megnyílik, de a `MonoBehaviour` pirossal alá van húzva, nincs kódkiegészítés | hiányzik a Unity-workload, vagy a Unity nem a Visual Studiót ismeri szerkesztőként | Visual Studio Installer: **Game development with Unity**; a Unityben **Edit > Preferences > External Tools**: External Script Editor, majd **Regenerate project files** |
| A scriptet nem lehet GameObjectre húzni | fordítási hiba van, vagy a fájl neve és az osztály neve eltér | nézd meg a Console-t; egyeztesd a két nevet |
| A Play gombra a játék nem indul el, csak egy angol felirat jelenik meg a Scene nézetben | fordítási hiba | Console, piros sorok |
| A doboz átesik a talajon | az egyiken nincs collider, vagy nem 2D-s component került rá | mindkettőn **Box Collider 2D** legyen, a dobozon **Rigidbody 2D** |
| A négyzet nem látszik a Game nézetben | kívül van a kamera képén | jelöld ki, nézd meg a Position értékét; a kamera a (0, 0) körül néz |
| Megnyitottad a projektet (új gépen, újratelepítés vagy letöltés után), és a jelenet üres, a címsorban *Untitled* áll | a Unity nem tudja, melyik jelenetben dolgoztál, ezért egy új, névtelen jelenettel indult | semmi nem veszett el: a Project ablakban nyisd meg az `Assets/_Project/Scenes` mappát, és kattints duplán a jelenetedre |

**Állapot a fejezet végén:** a mintaprojekt repójában minden fejezet végét egy commit rögzíti, és ez a commit címkét kap (`v0.N` az N. fejezet vége). Ennek a fejezetnek az állapota: [Unity2DCinderwood2026, `v0.1` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.1).

---

# 2. fejezet: Sprite-ok, jelenet, parallaxis

A fejezet végére megvan a játék első pályájának díszlete: egy hatrétegű, mélységében mozgó erdő. Közben megtanulod, hogyan kerül egy kép a projektbe, mi dönti el, mekkora lesz a világban, mi rajzolódik mi elé, és megírod az első olyan scriptet, ami már a játék része.

**Új fogalmak:** sprite, importbeállítás, Pixels Per Unit, ortografikus kamera, sorting layer, parallaxis, Input System (első találkozás), Scene picking.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.1` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.1). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.1 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 2.1 A grafika: honnan van, és szabad-e használni

A Cinderwood grafikáját nem mi rajzoljuk: szabadon felhasználható csomagokból rakjuk össze. Az erdőhöz ezt használjuk:

| | |
|---|---|
| Csomag | **FREE Pixel Art Woods Tileset and Background** |
| Szerző | karsiori |
| Honnan | `karsiori.itch.io/woods-tileset-and-background` |
| Fájl | `Pixel Art Tiles and Backgrounds - Woods.zip` (kb. 110 kB) |
| Licenc | CC0 (közkincs): bármire használható, módosítható, a szerző megnevezése nem kötelező |

Az itch.io oldalon a **Download Now** gomb fizetést ajánl fel („Name your own price”). A csomag ingyenes: a **No thanks, just take me to the downloads** linkkel továbbléphetsz.

Bontsd ki a zipet. Ezt találod benne:

| Mappa | Tartalom |
|---|---|
| `Backgrounds` | 7 kép, mindegyik 512 × 288 képpont: az erdő rétegei a legtávolabbitól a legközelebbiig |
| `Tiles` | `Tilesheet - WOODS.png`: a talaj és a platformok csempéi (a 3. fejezetben kell) |
| `Decorations` | 16 apró kép: bokrok, fű, gombák |

> **A licenc nem formaság.** Amit a netről letöltesz, az valakié. Mielőtt bármit a játékodba teszel, nézd meg a csomag oldalán, mit enged meg a szerző. A CC0 a legszabadabb; a „free” szó önmagában semmit nem jelent. Amit egyszer a GitHubra feltöltesz, azt terjeszted, tehát ott ez már jogi kérdés.

**A CREDITS.md fájl.** A projekt gyökérmappájában (ahol a `.gitignore` van) hozz létre egy `CREDITS.md` nevű szövegfájlt, és írd bele:

```
# Credits

| Asset | Author | Source | Licence |
|---|---|---|---|
| Woods Tileset and Background | karsiori | https://karsiori.itch.io/woods-tileset-and-background | CC0 |
```

Ezentúl minden idegen kép, hang és betűtípus kap ide egy sort, **aznap, amikor bekerül**. A saját játékodnál ugyanígy.

## 2.2 Importálás

**A mappa.** A Project ablakban hozd létre az `Assets/ThirdParty` mappát, benne a `KarsioriWoods` mappát. A saját munkád az `Assets/_Project` alatt van, a másoktól kapott anyag az `Assets/ThirdParty` alatt: így mindig látszik, mi kié.

**Behúzás.** A Fájlkezelőből húzd rá a kibontott `Backgrounds`, `Tiles` és `Decorations` mappát a Project ablakban a `KarsioriWoods` mappára. A Unity átmásolja és **importálja** a képeket: mindegyikhez elkészíti a `.meta` fájlt és a saját, feldolgozott változatát.

Másik út, ha a húzás nem megy: a Project ablakban hozd létre kézzel a három mappát, kattints jobb gombbal az egyikre, válaszd az **Import New Asset…** pontot, és a megnyíló ablakban jelöld ki a képeket. Ez egyszerre csak fájlokat hoz be, mappát nem. A képeket mindkét esetben **kibontott** mappából vedd: a zipen belülről a Unity nem importál, és hibát sem jelez.

Kattints az egyik háttérképre. Az Inspector most nem egy GameObject componentjeit mutatja, hanem a fájl **importbeállításait (import settings)**. A Universal 2D projektben a képek eleve sprite-ként érkeznek (**Texture Type: Sprite (2D and UI)**), de pixelgrafikához öt értéket át kell állítani.

1. A `Backgrounds` mappában jelöld ki mind a hét képet (kattints az elsőre, majd **Shift** nyomva tartásával az utolsóra).
2. Az Inspectorban állítsd be:

| Beállítás | Érték | Miért |
|---|---|---|
| **Sprite Mode** | Single | egy fájl egy kép; a Unity az új képet Multiple módban hozza be (a több képet tartalmazó lapokról a 3. és 4. fejezetben lesz szó) |
| **Pixels Per Unit** | 32 | lásd lent |
| **Mesh Type** | Full Rect | a képet teljes téglalapként kezelje; a csempézett kirajzoláshoz kell (2.4. pont) |
| **Filter Mode** | Point (no filter) | nagyításkor ne mossa el a képpontokat |
| **Compression** | None | a tömörítés a pixelgrafika színeit elrontja; ezek a fájlok úgyis aprók |

3. Kattints az **Apply** gombra a beállítások alatt, jobb oldalon.

Ismételd meg a `Decorations` mappa képeivel (ott a Mesh Type maradhat).

A többi sorhoz ne nyúlj. Amíg a Mesh Type értéke Tight, alatta egy **Mesh Triangulation** sor is látszik; Full Rect mellett eltűnik, mert ott nincs mit beállítani rajta.

**Képernyőkép:** az Inspector a hét kijelölt háttérképpel (a fejlécben: *7 Texture 2Ds Import Settings*), a beállított értékekkel, közvetlenül az **Apply** előtt.

<p class="figure"><img class="shot" src="img/ch02-import-settings.png" alt="Importbeállítások az Inspectorban hét kijelölt képpel" width="300"></p>

**Mit jelent a Pixels Per Unit?** Azt, hogy a kép hány képpontja tesz ki egy unitot a világban. A 0. fejezetben megbeszéltük: nálunk 1 unit egy pályacsempe. A csomag csempéi 32 × 32 képpontosak, ezért a szám 32. Ebből minden más következik:

- egy csempe 1 × 1 unit;
- egy háttérkép 512 / 32 = **16 unit** széles és 288 / 32 = **9 unit** magas.

Ha ezt a számot az alapértelmezett 100-on hagyod, minden harmadakkora lesz, és a fizika is furcsán viselkedik (a világ „méterben” gondolkodik). A projektben a környezet minden képe 32-es értéket kap.

> **Ha elmosódott egy sprite,** a Filter Mode maradt Bilinear. Ha a színei csíkosak, foltosak, a Compression nincs None-on. Ezt a két hibát minden új képnél el lehet követni: importálás után mindig nézz rá az Inspectorra.

## 2.3 Az első pálya jelenete és a kamera

1. **File > New Scene**, **Lit 2D (URP)** sablon, **Create**. Mentsd el `Level01` néven az `Assets/_Project/Scenes` mappába. Az 1. fejezet szabálya szerint nevezd át a két objektumot: `MainCamera`, `GlobalLight2D`.
2. Vedd fel a játék jelenetei közé: **File > Build Profiles**, bal oldalt **Scene List**, majd az **Add Open Scenes** gomb. A listában megjelenik a `_Project/Scenes/Level01` sor, a végén a 0-s sorszámmal: a kész játék a 0-s jelenettel indul. A `Sandbox` szándékosan nincs a listában, mert a homokozó nem része a játéknak. Zárd be az ablakot.
3. Jelöld ki a `MainCamera` objektumot. Az Inspectorban a Camera componenten:
   - **Projection:** Orthographic (2D projektben ez az alapérték);
   - **Size:** `4.5`;
   - a háttérszín (az **Environment** részben a **Background**) legyen az erdő egének színe: a színmezőre kattintva megnyílik a színválasztó, ennek a **Hexadecimal** mezőjébe írd be: `63C1C4`.
4. A **Game** nézet tetején a képarány-választóban (alapból *Free Aspect*) válaszd a **16:9 Aspect** értéket.

**Képernyőkép:** a **Build Profiles** ablak a 2. lépés után. Bal oldalt a **Scene List** van kijelölve, a listában egyetlen jelenet áll, a `Level01`, a sor végén a sorszámával.

<p class="figure"><img class="shot" src="img/ch02-scene-list.png" alt="Build Profiles ablak, a Scene Listben a Level01 jelenet" width="480"></p>

**Mi az az ortografikus kamera?** Olyan kamera, amelyben nincs távlat: ami messzebb van, nem látszik kisebbnek. 2D játékhoz ez kell, különben a rétegek torzulnának. A mélység érzetét nem a kamera adja, hanem mi csináljuk meg a 2.5. pontban.

**Miért 4.5?** Az ortografikus kamera **Size** értéke a látott kép **fél magassága** unitban. A háttérképünk 9 unit magas, tehát a fele 4,5. 16:9-es képarány mellett a szélesség 9 × 16 / 9 = 16 unit: a kamera pontosan egy háttérképnyit lát. A játékos tehát egyszerre **16 × 9 csempényi** világot lát; ehhez fogjuk tervezni a pályákat.

Az egyszínű `BACKGROUND.png` képet nem tesszük a jelenetbe: ugyanezt a színt a kamera háttérszíne adja, eggyel kevesebb objektummal.

<!-- pdf-page-break -->

## 2.4 Rétegek: mi van mi előtt?

**Az első réteg.**

1. A Hierarchyben: jobb gomb az üres részen, **Create Empty** (billentyűvel: **Ctrl+Shift+N**). A neve rögtön írható: legyen `Background`. A helye (0, 0, 0). Ez csak egy „mappa” a rétegeknek.
2. Húzd a `WOODS - Fourth` képet a Project ablakból a Hierarchyben a `Background` objektumra. A Unity a `Background` gyerekeként létrehoz egy GameObjectet Sprite Renderer componenttel; a neve a kép neve, a helye (0, 0, 0). Nevezd át `Woods4`-re (kijelölve: **F2**).
3. Tedd ugyanezt a többi réteggel, ebben a sorrendben és ezekkel a nevekkel:

| Kép | A GameObject neve |
|---|---|
| `WOODS - Fourth` | `Woods4` |
| `WOODS - Third` | `Woods3` |
| `WOODS - Second` | `Woods2` |
| `VINES - Second` | `Vines` |
| `WOODS - First` | `Woods1` |
| `BUSH - BACKGROUND` | `Bushes` |

Ha most a Game nézetre nézel, valószínűleg rossz a kép: a rétegek összevissza takarják egymást. Mind a hat ugyanott van, és a Unitynek senki nem mondta meg, melyik van elöl.

**A rajzolási sorrendet két érték dönti el,** mindkettő a Sprite Renderer **Additional Settings** részében van:

- **Sorting Layer:** a nagy csoport (háttér, pálya, szereplők, előtér). A lejjebb lévő csoport rajzolódik később, tehát **az takar**.
- **Order in Layer:** a csoporton belüli sorszám. A nagyobb szám takar.

A sprite-ok sorrendjét **nem** a Z koordinátával állítjuk, és nem azzal, hogy a Hierarchyben hol állnak.

> **Tipikus hiba: „a szerkesztőben még jó volt”.** Ha két egymást fedő sprite-nak a Sorting Layere **és** az Order in Layer értéke is egyezik, a Unity további szempontok alapján dönt (például a kamerától mért távolság szerint). Ha azok is egyeznek, marad egy belső sorrend, amelyről a dokumentáció annyit mond: nem garantált, és nem tudod befolyásolni. A gyakorlatban ez azt jelenti, hogy ami ma a Scene nézetben jól néz ki, az Play módban, a projekt újranyitása után vagy a kész buildben fordítva is megjelenhet: a hős egyszer a láda előtt áll, másszor mögötte. Ez nem a Unity hibája, hanem egy ki nem mondott döntés. A szabály: **ha két sprite fedheti egymást, legyen különböző a Sorting Layerük vagy az Order in Layer értékük.** Ha valami „magától jó”, attól még nincs eldöntve.

**A játék sorting layerei.** Hozzuk létre most mindet, később nem kell ide visszajönni.

1. **Edit > Project Settings > Tags and Layers**, nyisd le a **Sorting Layers** részt.
2. A lista alatti **+** gombbal vedd fel ezeket, ebben a sorrendben (a `Default` marad legfelül). Az új sor `New Layer 1` néven jön létre; kattints a név mezőjébe, és írd át.

| Sorting layer | Mi kerül rá |
|---|---|
| `Background` | az erdő távoli rétegei |
| `Midground` | díszítés közvetlenül a pálya mögött |
| `World` | talaj, platformok, tárgyak |
| `Characters` | a hős és az ellenségek |
| `Effects` | lövedékek, szikrák, robbanások |
| `Foreground` | ami a hős elé lóg: közeli bokrok, köd |

**Képernyőkép:** a **Project Settings** ablak **Tags and Layers** oldala a kész listával. A szürke `Default` nem írható át; a sorok a bal szélükön lévő fogantyúval húzhatók más helyre.

<p class="figure"><img class="shot" src="img/ch02-sorting-layers.png" alt="Project Settings, Tags and Layers, a hét sorting layer" width="480"></p>

Később ide rövidebb úton is eljutsz: bármelyik Sprite Renderer **Sorting Layer** listájának alján ott az **Add Sorting Layer…** pont.

3. Jelöld ki egyszerre a `Background` hat gyerekét, és a **Sorting Layer** értéküket állítsd `Background`-ra.
4. Az **Order in Layer** értékét egyenként add meg a lenti táblázat szerint.

**Csempézés.** Egy háttérkép pontosan egy képernyőnyi. Amint a kamera megmozdul, a kép széle beúszik, és mögötte üresség van. Ezért minden réteget három képernyőnyi szélesre veszünk, úgy, hogy a kép önmaga mellé ismétlődik:

5. A hat réteg legyen még kijelölve. A Sprite Rendereren a **Draw Mode** értékét állítsd **Tiled**-re, a megjelenő **Size** mezőbe: Width = `48`, Height = `9`. A **Tile Mode** maradjon Continuous.

(Ha itt sárga figyelmeztetést látsz arról, hogy a sprite nem Full Rect, a 2.2. pontban kimaradt a Mesh Type.)

| GameObject | Order in Layer | Follow Factor (2.5. pont) |
|---|---|---|
| `Woods4` | 0 | 0.9 |
| `Woods3` | 1 | 0.8 |
| `Woods2` | 2 | 0.65 |
| `Vines` | 3 | 0.65 |
| `Woods1` | 4 | 0.45 |
| `Bushes` | 5 | 0.3 |

Most a Game nézetben egy sötét erdő áll: elöl fekete törzsek, mögöttük egyre világosabb, távolabbi fák.

**Képernyőkép:** a `Level01` scene a hat réteggel. A Game nézet 16:9-es; a Hierarchyben a `Woods1` van kijelölve, az Inspector az ő Sprite Rendererét mutatja (Tiled, 48 × 9, Background, 4).

<p class="figure"><img class="shot" src="img/ch02-level01-layers.jpg" alt="A Level01 scene a hat erdőréteggel a Game nézetben" width="747"></p>

## 2.5 Parallaxis: a mélység illúziója

Ha vonaton ülsz, a sínek melletti oszlopok elsuhannak, a távoli hegyek alig mozdulnak. Ezt a hatást hívják **parallaxisnak**, és egy 2D játék ezzel csal mélységet a lapos képbe: **a távolabbi réteg lassabban mozog a képernyőn.**

A megoldás egyszerűbb, mint gondolnád. Nem a rétegeket mozgatjuk „lassabban”: minden réteg **részben követi a kamerát**.

- Ha egy réteg pontosan együtt megy a kamerával, a képernyőn nem mozdul. Olyan, mintha végtelenül messze lenne (a Hold).
- Ha egy réteg egyáltalán nem követi, akkor a világgal együtt mozog, mint a talaj.
- A kettő között: minél jobban követi, annál távolabbinak látszik.

Ezt egy 0 és 1 közötti szám írja le, a neve nálunk `_followFactor`. A 0.9 azt jelenti: amíg a kamera 10 unitot megy, a réteg 9-et megy utána, a képernyőn tehát csak 1 unitot csúszik hátra.

Hozd létre az `Assets/_Project/Scripts` mappában a `ParallaxLayer` scriptet:

```csharp
using UnityEngine;

public class ParallaxLayer : MonoBehaviour
{
    [SerializeField] private Transform _cameraTransform;
    [SerializeField, Range(0f, 1f)] private float _followFactor = 0.5f;
    [SerializeField] private float _tileWidth = 16f;

    private Vector3 _startPosition;

    private void Awake()
    {
        _startPosition = transform.position;
    }

    private void LateUpdate()
    {
        float cameraX = _cameraTransform.position.x;
        float followed = cameraX * _followFactor;
        float lag = cameraX - followed;
        float wrap = Mathf.Round(lag / _tileWidth) * _tileWidth;

        transform.position = new Vector3(
            _startPosition.x + followed + wrap,
            _startPosition.y,
            _startPosition.z);
    }
}
```

Sorról sorra:

- **`_cameraTransform`**: a 0.6. pont második esete. A scriptnek kell a kamera; nem keresi meg, hanem az Inspectorban behúzod.
- **`[Range(0f, 1f)]`**: az Inspectorban a mező csúszkaként jelenik meg, és nem lehet a két határon kívüli értéket megadni.
- **`Awake`**: megjegyezzük, hol állt a réteg induláskor.
- **`LateUpdate`**, nem `Update`: a réteg a kamerát követi, tehát akkor kell számolnia, amikor a kamera abban a képkockában már a végleges helyén van (0.4. pont).
- **`followed`**: ennyit megy a réteg a kamera után.
- **`lag`**: ennyivel marad le a kamerától. Ez a szám nő, ahogy a kamera halad; ha nem tennénk semmit, a 48 unit széles réteg egyszer csak elfogyna.
- **`wrap`**: ezért amikor a lemaradás eléri egy kép szélességét (16 unit), a réteget egy képnyivel előretoljuk. Mivel a kép önmaga mellé ismétlődik, az ugrás nem látszik. A `Mathf.Round` a legközelebbi egész számra kerekít: a réteg mindig a kamerához legközelebbi „ismétlésnél” áll.
- A `Time.deltaTime` itt **nem** kell: nem sebességet adunk össze képkockánként, hanem minden képkockában kiszámoljuk a helyet a kamera helyéből.

**Bekötés.**

1. Jelöld ki a hat réteget egyszerre, **Add Component > Parallax Layer**.
2. Még mindig mind kijelölve: húzd a `MainCamera` objektumot a Hierarchyből a **Camera Transform** rekeszbe. (GameObjectet húzol be, de a rekesz `Transform` típusú: a Unity a behúzott objektum Transform componentjét teszi bele.)
3. A **Follow Factor** értékét egyenként állítsd be a 2.4. pont táblázata szerint.

**Képernyőkép:** az Inspector a `Woods2` réteggel a bekötés után. A Sprite Renderer alatt a **Parallax Layer (Script)**: a Camera Transform rekeszben a `MainCamera (Transform)`, a Follow Factor csúszkán 0.65.

<p class="figure"><img class="shot" src="img/ch02-woods2-inspector.png" alt="Az Inspector a Woods2 réteggel és a Parallax Layer componenttel" width="300"></p>

## 2.6 Próbáljuk ki: mozgassuk a kamerát

Hős még nincs, akit a kamera követhetne, ezért egy ideiglenes scripttel a billentyűzetről mozgatjuk. Ez egyben az első találkozás a Unity bemenetkezelőjével, az **Input Systemmel**.

A projektben van egy `InputSystem_Actions` nevű eszköz (az `Assets/Settings` mappában találod). Ebben **akciók (action)** vannak, például *Move*, *Jump*, *Attack*, és mindegyikhez hozzá vannak kötve a gombok: a *Move* akcióhoz az A/D és a nyílbillentyűk, de a gamepad bal karja is. A kód nem azt kérdezi, „le van-e nyomva a D betű”, hanem azt, „mit mond a Move akció”. Hogy az melyik eszközről jön, azzal a kódnak nem kell törődnie. A 6. fejezetben erre épül a hős mozgatása.

Hozd létre a `DebugCameraPan` scriptet:

```csharp
using UnityEngine;
using UnityEngine.InputSystem;

public class DebugCameraPan : MonoBehaviour
{
    [SerializeField] private float _speed = 6f;

    private InputAction _moveAction;

    private void Awake()
    {
        _moveAction = InputSystem.actions.FindAction("Move");
    }

    private void Update()
    {
        Vector2 move = _moveAction.ReadValue<Vector2>();
        transform.Translate(move.x * _speed * Time.deltaTime, 0f, 0f);
    }
}
```

- Az akciót egyszer keressük meg, az `Awake`-ben, és eltesszük (ugyanaz az elv, mint a `GetComponent`-nél).
- A *Move* akció értéke egy `Vector2`: az `x` balra -1, jobbra +1, különben 0. Nekünk most csak az `x` kell.
- Itt **kell** a `Time.deltaTime`: sebességet (unit/másodperc) váltunk át egy képkockányi elmozdulásra.

Tedd a scriptet a `MainCamera` objektumra, és nyomd meg a Playt. Az **A** és a **D** billentyűvel vagy a nyilakkal a kamera oldalra megy, és az erdő rétegei egymáshoz képest elcsúsznak: a fekete törzsek gyorsan suhannak, a távoli halvány fák alig mozdulnak.

Hagyd futni a játékot, és kattints át a **Scene** fülre (a játék közben is fut tovább, csak a billentyűzetet akkor a Game nézet nem kapja meg; húzd a két nézetet egymás mellé). Itt látszik a trükk: a rétegek időnként egy képnyit ugranak. A Game nézetben ebből semmi nem vehető észre.

A `DebugCameraPan` ideiglenes: a 9. fejezetben, amikor a kamera a hőst követi, levesszük a kameráról.

## 2.7 A háttér ne legyen útban: Scene picking

A következő fejezetekben a Scene nézetben rakod le a talajt, a platformokat, a hőst. Közben a kattintásaid nagy része a háttérre esne: a hat réteg a teljes képet kitölti, és a Unity azt jelöli ki, amire kattintasz. Egy rossz mozdulat, és nem a platform megy arrébb, hanem az erdő egyik rétege.

Ezt a Hierarchy bal szélén lévő két keskeny oszlop előzi meg. Az ikonjuk akkor jelenik meg, amikor az egeret egy sor fölé viszed:

- a **szem** az objektumot a Scene nézetben elrejti (ezt a 3. fejezetben használjuk);
- a **kéz** azt kapcsolja, hogy az objektum a Scene nézetben **kijelölhető-e**. Ennek a neve **Scene picking**.

1. Vidd az egeret a Hierarchyben a `Background` sora fölé, és kattints a sor elején a **kéz** ikonra.
2. A `Background` és mind a hat gyereke áthúzott kezet kap. A gyerekek öröklik a szülő beállítását.
3. Kattints a Scene nézetben az erdőre: nem jelölődik ki semmi.

A rétegek ettől még ugyanúgy látszanak, és a Hierarchyben a nevükre kattintva továbbra is kijelölheted őket, ha állítani kell rajtuk valamit. Visszakapcsolni ugyanott lehet: kattints újra a kézre.

**Képernyőkép:** a Hierarchy a kikapcsolt kijelölhetőséggel. A `Background` és a hat réteg sora előtt áthúzott kéz áll; a `Level01` sorában a halványabb jel azt mutatja, hogy a jelenetnek csak egy része van letiltva.

<p class="figure"><img class="shot" src="img/ch02-scene-picking.png" alt="A Hierarchy ablak: a Background és a hat réteg sora előtt áthúzott kéz ikon; mellette a Scene nézet az erdővel" width="747"></p>

> **Ez nem a jelenet része.** A kijelölhetőség és a láthatóság a te szerkesztőd beállítása: a jelenet fájljába nem kerül be (a címsorban csillag sem jelenik meg utána), és a játékban semmit nem változtat. Gitbe sem megy fel: a csapattársad a saját gépén maga kapcsolja be.

**Commit.** Zárd le a fejezetet:

```
git add .
git commit -m "Chapter 2: forest backdrop with parallax layers"
git push
```

## Próbáld ki

1. Cseréld fel a két szélső értéket: a `Woods4` Follow Factora legyen 0.3, a `Bushes` rétegé 0.9. Miért „hibás” így a kép, pedig minden réteg mozog?
2. Állítsd a `Vines` réteg Order in Layer értékét -1-re. Hova tűnt? Mi takarja?
3. Állítsd a Game nézet képarányát 21:9-re, majd próbáld ki a Free Aspect módot egy nagyon széles ablakkal. Meddig tart ki a 48 unit széles réteg? Mit írnál át, ha nem lenne elég?
4. Írd át az egyik rétegen a Tile Width értékét 10-re, és figyeld a Game nézetet mozgás közben. Mit látsz, és miért?
5. **Előtér.** Tegyél a jelenetbe egy közeli bokrot, ami a kamera **előtt** suhan el, gyorsabban, mint a világ:
   - húzd be a `Decorations` mappából a `BUSH FOREGROUND 1-1` képet, a helye (0, -3.5, 0), a Sorting Layer `Foreground`;
   - tegyél rá `ParallaxLayer` scriptet, kösd be a kamerát;
   - a scriptben írd át a tartományt: `Range(-1f, 1f)`, és a Follow Factor legyen -0.4;
   - a Tile Width legyen 24.

   Mit jelent a negatív érték? És miért kell ide 24 a 16 helyett? (Segítség: a bokor nem csempézett, egyetlen kép. Hol van a bokor, amikor „ugrik”?)

## Ellenőrizd

| | |
|---|---|
| ☐ | A háttérképek az `Assets/ThirdParty/KarsioriWoods` mappában vannak, Pixels Per Unit 32, Filter Mode Point, Compression None. |
| ☐ | A projekt gyökerében van `CREDITS.md`, benne a csomag sora. |
| ☐ | A `Level01` scene kamerája (`MainCamera`) 4.5-ös méretű, a Game nézet 16:9. |
| ☐ | A **Scene List** egyetlen sora a `_Project/Scenes/Level01`. |
| ☐ | Megvan a hat sorting layer, a megadott sorrendben. |
| ☐ | A kamera mozgatásakor a rétegek különböző sebességgel csúsznak, és sehol nem látszik a kép széle. |
| ☐ | Meg tudod mondani, mit jelent a 0, a 0.5 és az 1 Follow Factor. |
| ☐ | A Scene nézetben az erdőre kattintva semmi nem jelölődik ki; a Hierarchyben a rétegek továbbra is kijelölhetők. |
| ☐ | A fejezet állapota commitolva van. |

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A képek elmosódottak | Filter Mode: Bilinear | importbeállítás: **Point (no filter)**, **Apply** |
| A háttér apró a kép közepén | Pixels Per Unit 100 maradt, vagy a kamera Size értéke nem 4.5 | importbeállítás: 32; Camera: Size 4.5 |
| Sárga figyelmeztetés a Sprite Rendereren Tiled módban | a sprite Mesh Type értéke Tight | importbeállítás: **Full Rect**, **Apply** |
| Egy réteg nem látszik | másik réteg takarja, vagy `Default` sorting layeren maradt | Sorting Layer és Order in Layer a táblázat szerint |
| Két sprite közül hol az egyik, hol a másik takar (a szerkesztőben jó, Play módban vagy a buildben nem) | a Sorting Layerük és az Order in Layer értékük is egyezik, így a sorrend nincs eldöntve | adj nekik eltérő Order in Layer értéket (a nagyobb takar) |
| Mozgás közben a kép szélén üres sáv villan be | a Size szélessége nem 48, vagy a Tile Width nem 16 | Sprite Renderer: Size 48 × 9; Parallax Layer: Tile Width 16 |
| `NullReferenceException` a `DebugCameraPan` `Awake` metódusában | a projektben nincs beállítva projektszintű akciókészlet | **Edit > Project Settings > Input System Package**: ha üres, **Create a new project-wide Action Asset** |
| `UnassignedReferenceException` a `ParallaxLayer` scriptben | üresen maradt a Camera Transform rekesz | húzd be a `MainCamera` objektumot mind a hat rétegen |
| A billentyűkre nem mozdul a kamera | a Game nézet nincs fókuszban | kattints egyszer a Game nézetbe |
| A Scene nézetben egy objektumra kattintva nem jelölődik ki | ki van kapcsolva a kijelölhetősége (Scene picking) | a Hierarchyben a sora elején kattints az áthúzott kéz ikonra |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.2` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.2).

---

# 3. fejezet: Platformok és prefabok

A fejezet végére a díszlet elé felépül az első pályaszakasz: talaj, szakadékok, lebegő platformok. Három képdarabból és három prefabból rakod össze, és egy pattogó próbagolyóval ki is próbálod, hogy tényleg megáll rajta valami.

**Új fogalmak:** tilesheet, Sprite Editor, 9-slicing, Scene visibility, layer, prefab a gyakorlatban (példány, override, prefab variant), Physics Material 2D.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.2` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.2). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.2 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 3.1 Mi van a csempelapon?

Nyisd meg egy képnézőben a `Tiles` mappa `Tilesheet - WOODS.png` fájlját. Ez egy **tilesheet**: egyetlen kép, amelyre a rajzoló az összes talajdarabot egymás mellé tette. A kép 512 × 288 képpont, vagyis 16 × 9 darab 32 képpontos mező, de a mezők nem különálló csempék: nagyobb, összefüggő darabok vannak rajta (egy 3 × 3-as földtömb, lebegő platformok, lejtők).

Három darab kell belőle:

| Darab | Hol van a képen | Mekkora |
|---|---|---|
| füves tetejű földtömb | jobb alsó sarok | 3 × 3 mező |
| lebegő füves platform | közvetlenül a földtömb fölött | 3 × 1 mező |
| lebegő köves platform | a jobb szélen, felülről a 4. sor | 4 × 1 mező |

> **Miért nem csempénként rakjuk ki a pályát?** Lehetne: erre való a Tilemap, a 17. fejezetben azzal építünk. Most nagy, nyújtható darabokból dolgozunk, mert így minden platform **egyetlen GameObject**: könnyű odébb tenni, később mozgathat, leszakadhat, átjárhatóvá tehető. És közben megtanulod a prefabot, ami nélkül a Unityben semmi nem megy.

## 3.2 Kivágás a Sprite Editorral

A 2. fejezetben minden fájl egy sprite volt. Itt egy fájlból több sprite lesz.

1. A Project ablakban jelöld ki a `ThirdParty/KarsioriWoods/Tiles` mappában a `Tilesheet - WOODS` képet.
2. Az Inspectorban állítsd be:

| Beállítás | Érték |
|---|---|
| **Sprite Mode** | **Multiple** (az új képnél ez az alapérték; ellenőrizd) |
| **Pixels Per Unit** | 32 |
| **Mesh Type** | Full Rect |
| **Filter Mode** | Point (no filter) |
| **Compression** | None |

3. **Apply**, majd kattints az **Open Sprite Editor** gombra. (Régebbi verzióban a gomb felirata Sprite Editor.)

Megnyílik a **Sprite Editor** ablak a csempelappal, a teljes képernyőt kitöltve. Itt téglalapokat jelölsz ki a képen; minden téglalapból egy sprite lesz. Az ablak eszköztárán balra a **Slice** és a **Trim**, jobbra a **Revert** és az **Apply** gomb áll.

<!-- pdf-page-break -->

A Unity importáláskor már megpróbálta magától felszeletelni a lapot, ezért a képen eleve van négy téglalap (`Tilesheet - WOODS_0` és társai). Nem ott vannak, ahol nekünk kellenek, úgyhogy először eltüntetjük őket.

4. Kattints egy meglévő téglalapra, és nyomd meg a **Delete** billentyűt. Ismételd, amíg egy sem marad.
5. A bal egérgombot nyomva tartva húzz egy új téglalapot a kép bármelyik részén. Nem kell pontosnak lennie: a helyét és a méretét számmal adod meg.
6. A téglalap kijelölve marad, és az ablak jobb alsó sarkában megjelenik a **Sprite** panel. Ide írd be a pontos értékeket a táblázat első sorából. A téglalap a beírt helyre ugrik.
7. Ismételd meg a másik két darabbal. (A Sprite panel éppen a földtömböt takarja: ezért is egyszerűbb a téglalapot máshol meghúzni, és a számokkal a helyére tenni.)

| Name | Position X | Y | W | H | Border L | T | R | B |
|---|---|---|---|---|---|---|---|---|
| `Woods_Ground` | 416 | 0 | 96 | 96 | 32 | 32 | 32 | 32 |
| `Woods_Platform` | 416 | 96 | 96 | 32 | 32 | 0 | 32 | 0 |
| `Woods_PlatformStone` | 384 | 160 | 128 | 32 | 32 | 0 | 32 | 0 |

8. Kattints az ablak jobb felső részén az **Apply** gombra, és zárd be a Sprite Editort. (Ha az Apply kimaradt, bezáráskor a Unity rákérdez: *Unsaved Changes Detected*. Itt a **Save** ugyanazt teszi, mint az Apply.)

**Az Y alulról számol.** A Sprite Editorban a (0, 0) pont a kép **bal alsó** sarka, ahogy a Unity világában is felfelé nő az y. A füves platform felülről a 6. sorban van, az alja tehát 288 − 6 × 32 = 96 képpontra van a kép aljától.

**Mi a Border?** Erről szól a következő pont; egyelőre csak írd be.

A Project ablakban a `Tilesheet - WOODS` mellett most egy kis nyíl van: ha lenyitod, ott a három sprite.

**Képernyőkép:** a Sprite Editor a csempelappal, a három kész téglalappal. A `Woods_PlatformStone` van kijelölve: a sarkain kék fogantyúk, belül zöld vonalak jelzik a bordert, jobb alul a **Sprite** panel az értékeivel. Alatta, a panel mögött a `Woods_Platform` és a `Woods_Ground`; fent jobbra a **Revert** és az **Apply** gomb.

<p class="figure"><img class="shot" src="img/ch03-sprite-editor.jpg" alt="A Sprite Editor ablak a csempelappal és a Sprite panellel" width="747"></p>

## 3.3 9-slicing: egy képből bármekkora platform

Ha egy 3 mező széles platformot egyszerűen széthúzol 8 mezőnyire, a képpontjai megnyúlnak, a lekerekített végei is. A **9-slicing** ezt oldja meg: a **Border** értékek kilenc részre vágják a sprite-ot, és átméretezéskor mindegyik rész másképp viselkedik.

```
        L                R
     +-----+----------+-----+
  T  |  A  |    B     |  C  |     A, C, G, I   sarkok: soha nem változnak
     +-----+----------+-----+
     |  D  |    E     |  F  |     B, H         vízszintesen ismétlődnek
     +-----+----------+-----+     D, F         függőlegesen ismétlődnek
  B  |  G  |    H     |  I  |     E            mindkét irányban ismétlődik
     +-----+----------+-----+
```

A `Woods_Ground` mind a négy oldalán 32 képpont a border: a négy sarokmező megmarad, a füves felső sor és a köves szélek ismétlődnek, a közepe kitölti a többit. A két platformnál csak bal és jobb border van: a két lekerekített vég megmarad, a közepe ismétlődik.

Hogy a részek nyúljanak vagy ismétlődjenek, azt a Sprite Renderer **Draw Mode** értéke dönti el: **Sliced** módban nyúlnak, **Tiled** módban ismétlődnek. Pixelgrafikához az ismétlés kell, a nyújtás elkenné a mintát.

## 3.4 Az első talajdarab

Nyisd meg a `Level01` scene-t.

**Előbb tegyünk rendet a Scene nézetben.** A kép közepén ott a kamera ikonja és fehér kerete, mellette a fény jele. Pályaépítés közben csak útban vannak: eltakarják, amit lerakunk, és könnyű véletlenül rájuk kattintani. A 2. fejezetben a háttér kijelölhetőségét kapcsoltuk ki a kéz ikonnal; most a mellette lévő **szem** ikon jön, a **Scene visibility**.

- Vidd az egeret a Hierarchyben a `MainCamera` sora fölé, és kattints a sor elején a **szem** ikonra. Tedd ugyanezt a `GlobalLight2D` sorával.

A két sor előtt áthúzott szem áll, a Scene nézetből pedig eltűnt a kamera kerete és a két ikon. A Scene nézet eszköztárán a szem gomb mellett megjelent egy **2**-es: ennyi objektum van elrejtve. A gombra kattintva az elrejtett objektumok átmenetileg újra látszanak.

A szem csak a **Scene nézetre** hat. A kamera ugyanúgy adja a Game nézet képét, a fény ugyanúgy világít, a játék semmit nem vesz észre belőle. És ahogy a kéz, ez is a te szerkesztőd beállítása: a jelenet fájljába nem kerül be.

**Képernyőkép:** a Hierarchy és a Scene nézet az elrejtés után. A `MainCamera` és a `GlobalLight2D` sora előtt áthúzott szem, a háttér rétegei előtt a 2. fejezet áthúzott keze; a Scene nézet eszköztárán a szem gomb mellett a 2-es szám.

<p class="figure"><img class="shot" src="img/ch03-scene-visibility.png" alt="A Hierarchy ablak áthúzott szem ikonnal a MainCamera és a GlobalLight2D sora előtt; a Scene nézetben az erdő a kamera kerete nélkül" width="747"></p>

1. Hozz létre egy üres GameObjectet (jobb gomb a Hierarchy üres részén, **Create Empty**, vagy **Ctrl+Shift+N**), a neve `Level`, a helye (0, 0, 0). Ez lesz a pályaelemek „mappája”, ahogy a `Background` a rétegeké.
2. Húzd a `Woods_Ground` sprite-ot a Project ablakból a Hierarchyben a `Level` objektumra. Nevezd át `Ground`-ra. Ne ijedj meg, ha nem látod: az új sprite a `Default` sorting layerre kerül, vagyis az erdő **mögé**. A Scene nézetben egyelőre csak a kijelölés kerete látszik belőle; a 4. lépés hozza előre.
3. A Transformon a **Position** legyen (-3, -4, 0). A **Scale** maradjon (1, 1, 1).
4. A Sprite Rendereren:
   - **Draw Mode:** Tiled;
   - **Size:** Width `14`, Height `3`;
   - **Tile Mode:** Continuous;
   - **Sorting Layer:** `World`.

A talaj most 14 mező széles, a füve folyamatos, a sarkai épek. A teteje az y = -2.5 magasságban van: a helye (-4) a **közepe**, a magassága 3, tehát -4 + 1,5.

> **Méretezni a Size mezővel kell, nem a Scale-lel.** A Scale az egész képet nagyítja, képpontostul: a 2-es Scale kétszer akkora képpontokat és kétszer akkora sarkokat ad. A Size csak azt mondja meg, mekkora területet töltsön ki a minta. A pályaelemek Scale értéke ebben a játékban mindig (1, 1, 1).

**Collider.** A talajnak fizikai alak is kell, különben minden átesik rajta.

5. **Add Component > Box Collider 2D.**
6. A componenten pipáld be az **Auto Tiling** jelölőnégyzetet. Ettől a collider mérete követi a Sprite Renderer Size értékét: ha a talajt később megnyújtod, nem kell külön a collidert is átírni.

A componenten ilyenkor megjelenik egy üzenet (*Collider cannot be edited because it is driven by SpriteRenderer's tiling properties.*), a **Size** mezője pedig továbbra is 3 × 3-at mutat. Ez a sprite eredeti mérete, ne zavarjon: a collider valódi alakja az, amit a Scene nézet mutat.

A Scene nézetben a kijelölt talaj körül vékony zöld keret mutatja a collidert. Rigidbody 2D **nem** kell rá: ahogy az 1. fejezetben láttad, a collider Rigidbody nélkül mozdulatlan akadály.

**Layer.** A 7. fejezetben a hősnek tudnia kell, hogy talajon áll-e. Ehhez meg kell tudnunk különböztetni a talajt minden mástól; erre való a **layer**.

7. Az Inspector tetején, a név alatt nyisd le a **Layer** listát, és válaszd az **Add Layer…** pontot.
8. Az Inspectorban megnyílik a **Tags and Layers** oldal. Az első üres sorba (**User Layer 3**) írd be: `Ground`.
9. Jelöld ki újra a `Ground` objektumot, és a **Layer** listából válaszd a `Ground` értéket.

> **Layer és sorting layer: két külön dolog.** A **sorting layer** (2. fejezet) a Sprite Renderer beállítása, és csak azt dönti el, mi rajzolódik mi elé. A **layer** a GameObjecté, és a fizikának meg a kódnak szól: mi ütközik mivel, mit keres egy vizsgálat. A talajunk sorting layere `World`, a layere `Ground`. A hasonló név sok fejtörést okoz; ha valami „nem ütközik” vagy „nem látszik”, először azt nézd meg, melyik rétegről beszélsz.

**Képernyőkép:** a kész `Ground` a `Level01` scene-ben. A Scene nézetben a 14 × 3-as talaj az erdő előtt; az Inspectorban felül a Layer, alatta a Sprite Renderer és a Box Collider 2D az Auto Tiling üzenetével. A Project ablakban a csempelap lenyitva, alatta a három sprite.

<p class="figure"><img class="shot" src="img/ch03-ground-inspector.jpg" alt="A Ground objektum a Scene nézetben és az Inspectorban" width="747"></p>

## 3.5 A talajból prefab lesz

A pályán négy talajdarab lesz, a játékban később negyven. Ha mindet így, kézzel raknád össze, és utána kiderülne, hogy rossz layerre tetted őket, negyven helyen kellene javítani. Erre való a prefab (0.7. pont): most elkészítjük az elsőt.

1. A Project ablakban hozd létre az `Assets/_Project/Prefabs` mappát.
2. Húzd a `Ground` objektumot a **Hierarchyből** a Project ablakba, a `Prefabs` mappára.

Két dolog történt:

- a mappában megjelent a `Ground` **prefab asset** (kék kocka ikonnal): ez a minta;
- a Hierarchyben a `Ground` neve és ikonja kék lett, a sora végén pedig megjelent egy kis **>** nyíl (ez megnyitja a mintát): ő már nem önálló objektum, hanem a minta egy **példánya (instance)**. Az Inspectorban a neve alatt új sor mutatja, melyik prefabhoz tartozik (**Prefab**), alatta az **Overrides** lista, a **Select** és az **Open** gomb.

**Új példány.** Húzd a `Ground` prefabot a Project ablakból a Hierarchyben a `Level` objektumra. (Vagy jelölj ki egy meglévő példányt, és nyomd meg a **Ctrl+D** billentyűt: ez megkettőzi.) Az új példány mindenben egyezik a mintával; neked csak a helyét és a méretét kell megadnod. A helyét mindig írd be: a `Level` sorára húzott példány a (0, 0, 0) pontra kerül, a Hierarchy üres részére húzott viszont oda, ahová a Scene nézet éppen néz.

Nevezd át a meglévő talajt `Ground_A`-ra, és készíts még hármat:

| Név | Position | Size (Width × Height) |
|---|---|---|
| `Ground_A` | (-3, -4, 0) | 14 × 3 |
| `Ground_B` | (12, -4, 0) | 10 × 3 |
| `Ground_C` | (28, -4, 0) | 10 × 5 |
| `Ground_D` | (48, -4, 0) | 10 × 3 |

A Scene nézetben görgővel távolíts, hogy az egészet lásd.

**Override: miben tér el a példány a mintától?** Jelöld ki a `Ground_C` példányt. A Sprite Rendereren a **Size** felirata **félkövér**, és a sor bal szélén kék csík van. Ez azt jelzi, hogy ezt az értéket a példányon átírtad: ez egy **override**. A példány minden másban a mintát követi, ebben az egyben a saját értékét tartja. A Hierarchyben is látszik: az ilyen példány sora előtt vékony kék csík áll.

A Transform **Position** és **Rotation** felirata minden példányon félkövér. Ez természetes: minden példány máshol van, a helyét a Unity eleve a példány saját értékének tekinti, és az eltérések listájában (3.7. pont) nem is sorolja fel.

**A minta szerkesztése.** A Project ablakban kattints duplán a `Ground` prefabra. A pálya eltűnik, a Scene nézetben és a Hierarchyben csak a prefab látszik: ez a **prefab szerkesztő mód**. Amit itt átírsz, az a mintába kerül, és minden példány megkapja (kivéve, ahol override van az adott értéken). Külön menteni nem kell: a Scene nézet tetején az **Auto Save** be van pipálva. A Hierarchy fejlécében ilyenkor a prefab neve áll, előtte egy **<** nyíl: ezzel lépsz ki a módból.

Most még nincs mit átírni rajta; a 3.7. pontban egy másik prefabon kipróbáljuk.

## 3.6 Platform és változata

**A füves platform.** Ugyanazok a lépések, mint a talajnál:

1. Húzd a `Woods_Platform` sprite-ot a `Level` objektumra, a neve legyen `Platform`.
2. Sprite Renderer: **Draw Mode** Tiled, **Size** 4 × 1, **Sorting Layer** `World`.
3. **Add Component > Box Collider 2D**, **Auto Tiling** bepipálva.
4. **Layer:** `Ground`.
5. Húzd a Hierarchyből a `Prefabs` mappába.

**A köves platform: prefab variant.** A köves platform mindenben ugyanaz, csak a képe más. Ha lemásolnád a prefabot, két független mintád lenne: ami az egyiken változik, azt a másikon is kézzel kellene átvezetni. A **prefab variant** olyan prefab, amely egy másik prefabból **származik**: mindent örököl tőle, és csak azt tárolja, amiben eltér.

1. A Project ablakban kattints jobb gombbal a `Platform` prefabra: **Create > Prefab Variant**.
2. Az új asset `Platform Variant` néven, szerkeszthető névvel jön létre: írd át `PlatformStone`-ra. Az ikonja csíkos oldalú kék kocka: erről ismered fel a variantot.
3. Kattints rá duplán (prefab szerkesztő mód), és a Sprite Renderer **Sprite** rekeszébe húzd be a `Woods_PlatformStone` sprite-ot. Lépj ki a **<** nyíllal.

> **Ismerős?** A variant az alap prefabhoz úgy viszonyul, mint a leszármazott osztály az ősosztályhoz: örököl, és felülír. A különbség az, hogy itt nem kódot, hanem beállított értékeket örököl.

A köves platform közepe 2 mező széles minta, ezért páros szélességgel a legszebb (2, 4, 6 …).

Tedd fel a három platformot (a prefabokat a `Level` objektumra húzva):

| Név | Prefab | Position | Size |
|---|---|---|---|
| `Platform_A` | `Platform` | (20, -1, 0) | 4 × 1 |
| `Platform_B` | `PlatformStone` | (36, 0, 0) | 4 × 1 |
| `Platform_C` | `PlatformStone` | (41, 2, 0) | 2 × 1 |

A pályaszakasz felülnézeti vázlata (egy karakter egy mező; `#` talaj, `=` füves, `~` köves platform):

Szerkesztés közben az erdő csak a pálya elejét fedi: a rétegek 48 unit szélesek, a pálya pedig az x = 53-ig tart. Ez rendben van, játék közben a rétegek követik a kamerát.

```
  2 ..................................................~~...........
  1 ...............................................................
  0 ............................................~~~~...............
 -1 ............................====...............................
 -2 .................................##########....................
 -3 ##############...##########......##########..........##########
 -4 ##############...##########......##########..........##########
    |         |         |         |         |         |         |
   -10        0         10        20        30        40        50
```

**Kézzel mozgatás rácsra.** Ha nem számot írsz be, hanem a Scene nézetben húzod az elemeket a Move eszközzel (**W**), tartsd közben nyomva a **Ctrl** billentyűt: így az objektum nem folyamatosan, hanem lépésenként mozog. A lépés méretét a Scene nézet tetején, a két rácsikon közül a **másodiknál** (rács mágnessel) állítod: a mellette lévő kis nyíl megnyitja a **Snapping** panelt, ezen van a **Grid Size** mező. Nálunk az `1` a jó érték (egy mező); ez az alapérték is.

> **Miért egész szám minden hely?** Mert az objektum helye a **közepe**. Egy páros szélességű elem (2, 4, 10, 14) akkor illeszkedik a mezők rácsára, ha a közepe egész x-en van; egy páratlan magasságú (1, 3, 5) akkor, ha a közepe egész y-on. Ezért ilyen méretekkel dolgozunk. A „Próbáld ki” 1. feladata megmutatja, mi történik, ha nem.

**Képernyőkép:** a teljes pályaszakasz távolítva. A Hierarchyben a `Level` gyerekei kék névvel (előttük kék csík, ahol override van: ahol a méretet átírtad); a Project ablakban a `Prefabs` mappa a két prefabbal és a csíkos ikonú varianttal. Az erdő csak a pálya elejéig ér.

<p class="figure"><img class="shot" src="img/ch03-level-overview.jpg" alt="A teljes pályaszakasz a Scene nézetben, a prefabok a Project ablakban" width="747"></p>

## 3.7 Próba: megáll rajta valami?

A hős a következő fejezetben érkezik. Addig egy próbagolyóval nézzük meg, hogy a colliderek működnek-e, és közben kipróbáljuk, amit a prefab tud.

1. **GameObject > 2D Object > Sprites > Circle.** A neve `TestBall`, a Sorting Layer `Characters`. Az új kör nem az origóba, hanem a Scene nézet közepére kerül, ezért a helyét írd be: (-6, 2, 0).
2. **Add Component > Rigidbody 2D**, majd **Add Component > Circle Collider 2D**.
3. Húzd a Hierarchyből a `Prefabs` mappába: prefab lett belőle.
4. Tegyél a jelenetbe még két példányt: (20, 3, 0) és (41, 5, 0).

Indítsd el a játékot. A golyók leesnek, és megállnak a talajon, illetve a két platformon. Az **A** és a **D** billentyűvel (a 2. fejezet `DebugCameraPan` scriptje) végignézheted a pályát.

**Override, a gyakorlatban.** Állítsd le a játékot.

5. Jelöld ki a **második** golyót a Hierarchyben, és a Sprite Renderer **Color** mezőjében állítsd pirosra. A Color felirata félkövér lett: override.
6. Nyisd meg a `TestBall` **prefabot** (dupla kattintás a Project ablakban), és ott állítsd a színt sárgára (a színválasztó **Hexadecimal** mezőjébe: `FFDD00`). Lépj ki.

Két golyó sárga, a második piros maradt: az override erősebb, mint a minta. Ha egy példány nem veszi át, amit a prefabon átírtál, szinte mindig ez az oka.

7. Jelöld ki a piros golyót. Az Inspector tetején nyisd le az **Overrides** listát (*Review, Revert or Apply Overrides*): itt látszik, miben tér el a mintától. A **Revert All** visszaállítja a mintára (most ezt válaszd), az **Apply All** pedig fordítva: a példány értékeit írja be a mintába, tehát minden más példány is megkapja.

**Pattogjon!** Azt, hogy egy felület mennyire csúszik és mennyire pattan, a **Physics Material 2D** írja le.

8. Hozd létre az `Assets/_Project/Physics` mappát, és benne jobb gomb: **Create > 2D > Physics Material 2D**. A neve `Bouncy`. (A Create menü alsó részén is van egy **Physics Material** nevű pont: az a 3D fizikáé, nem az kell.)
9. Jelöld ki, és az Inspectorban: **Bounciness** `0.8`. A **Friction** maradjon `0.4`.
10. Nyisd meg a `TestBall` prefabot, és a **Circle Collider 2D** **Material** rekeszébe húzd be a `Bouncy` assetet. Lépj ki. (A Rigidbody 2D-n is van Material rekesz; mi a colliderét töltjük ki.)

Indítsd el: mind a három golyó pattog, pedig csak egy helyen írtál át valamit. Ez a prefab lényege.

A talaj anyagát nem állítottuk be, mégis pattan róla a golyó: ha két collider találkozik, a Unity alapbeállításban a két Bounciness érték közül a **nagyobbat** veszi. (Ezt a `Bouncy` asset **Bounce Combine** mezője mondja meg, az alapértéke Maximum.)

**Képernyőkép:** Play mód, a kamera a pálya elején áll. Egy képernyőn egyszerre egy golyó látszik: az első éppen a levegőben van a `Ground_A` fölött. Az Inspectorban a golyó Circle Collider 2D componentje, a Material rekeszben a `Bouncy`.

<p class="figure"><img class="shot" src="img/ch03-ball-bounce.jpg" alt="Play mód: a sárga próbagolyó pattog a talaj fölött" width="747"></p>

**Takarítás.** A három golyót töröld a jelenetből (kijelölés, **Delete**). A `TestBall` prefab maradjon a `Prefabs` mappában: bármikor behúzhatod, ha egy új pályarészt ki akarsz próbálni.

Mentsd a scene-t (**Ctrl+S**), és commitold a fejezet állapotát:

```
git add .
git commit -m "Chapter 3: ground and platform prefabs, first level section"
git push
```

## Próbáld ki

1. Tegyél fel egy `Platform` példányt a (10, 1, 0) helyre, és a Size szélességét állítsd 3-ra. Nézd meg közelről, hol vannak a szélei a talaj széleihez képest. Milyen x érték kellene, hogy a mezők rácsára illeszkedjen? Miért?
2. Egy `Platform` példányon hagyd a Size értékét, és a Transform **Scale** X értékét állítsd 2-re. Mi történt a képpontokkal és a lekerekített végekkel? Állítsd vissza 1-re.
3. Egy `Ground` példányon állítsd a Draw Mode értékét **Sliced**-re. Mi változott a füvön és a köveken? Melyik rész nem változott? (Utána **Overrides > Revert All**.)
4. Egy platformon vedd ki a pipát az **Auto Tiling** mellől, majd növeld a szélességét 8-ra. Mit mutat a zöld keret? Ejts a platform végére egy `TestBall` golyót.
5. Nyisd meg a `Platform` prefabot, és írd át a layerét `Default`-ra. Nézd meg a `PlatformStone` példányait: mi lett a layerük? Miért? Állítsd vissza `Ground`-ra.
6. **Barlangmennyezet.** A csempelap bal felső sarkában van egy 3 × 3-as, fű nélküli földtömb. Vágd ki `Woods_Dirt` néven (számold ki a Position értékeit; a border mind a négy oldalon 32), és készíts belőle `GroundDirt` néven prefab variantot a `Ground` prefabból.
7. **Folytasd a pályát** jobbra még legalább 30 mezővel. Tartsd be a GDD szabályait: a hős legfeljebb **3 mező** magasra tud felugrani, legfeljebb **5 mező** széles szakadékot ugrik át, és ahol jár, ott legalább **3 mező** szabad hely kell a feje fölött.

<!-- pdf-page-break -->

## Ellenőrizd

| | |
|---|---|
| ☐ | A `Tilesheet - WOODS` Sprite Mode értéke Multiple, és három sprite van benne a megadott nevekkel és borderekkel. |
| ☐ | A `Prefabs` mappában négy prefab van: `Ground`, `Platform`, `PlatformStone` (variant), `TestBall`. |
| ☐ | A Scene nézetben nem látszik a kamera kerete és a fény ikonja; a Game nézet képe ettől nem változott. |
| ☐ | A pályaelemek a `Level` objektum gyerekei, mind prefab-példány, a Scale értékük (1, 1, 1). |
| ☐ | Minden talajon és platformon van Box Collider 2D bepipált Auto Tilinggel, és a layerük `Ground`. |
| ☐ | A próbagolyó megáll a talajon és a platformokon. |
| ☐ | Meg tudod mutatni egy példányon, mi rajta az override, és tudod, mit csinál a Revert All és az Apply All. |
| ☐ | Meg tudod mondani, mi a különbség a layer és a sorting layer között. |
| ☐ | A fejezet állapota commitolva van. |

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A Sprite Editorban nem lehet téglalapot húzni | a Sprite Mode Single maradt, vagy nem volt Apply | importbeállítás: **Multiple**, **Apply**, utána újra **Open Sprite Editor** |
| A lenyitott csempelap alatt `Tilesheet - WOODS_0` és hasonló nevű sprite-ok is vannak | megmaradtak a Unity automatikus téglalapjai | Sprite Editor: kattints rájuk, **Delete**, majd **Apply** |
| A kivágott sprite-on rossz kép van, vagy üres | az Y értéket felülről számoltad | az Y a kép **aljától** mér; a táblázat értékeit írd be |
| A platform megnyúlik, a mintája elkenődik | a Draw Mode Simple vagy Sliced, vagy a Scale-t írtad át | Draw Mode **Tiled**, Scale (1, 1, 1), méret a **Size** mezőben |
| A platform végei is ismétlődnek, „fogazott” lett | a sprite Border értékei hiányoznak | Sprite Editor: Border a táblázat szerint, **Apply** |
| A golyó átesik a talajon | nincs collider a talajon, vagy a golyón | Box Collider 2D a talajra, Circle Collider 2D a golyóra |
| A golyó a platform „levegőjén” áll meg, vagy a platform szélén átesik | a collider mérete nem követi a képet | Box Collider 2D: **Auto Tiling** bepipálva |
| Auto Tiling mellett a collider Size mezője nem a talaj méretét mutatja | a mező a sprite eredeti méretét mutatja | nincs teendő; a valódi alakot a Scene nézet mutatja |
| A behúzott talaj vagy platform nem látszik | a `Default` sorting layeren van, az erdő mögött | Sprite Renderer: Sorting Layer `World` |
| A golyó a platform mögött van, nem látszik | a golyó sorting layere | Sprite Renderer: Sorting Layer `Characters` |
| A prefabon átírt érték egy példányon nem jelenik meg | a példányon override van | a példányon **Overrides > Revert All** |
| A scene-ben átírtam valamit, de a többi példány nem változott | a példányt szerkesztetted, nem a mintát | nyisd meg a prefabot (dupla kattintás), vagy a példányon **Overrides > Apply All** |
| A Hierarchyben csak egy objektum látszik, a pálya „eltűnt” | prefab szerkesztő módban maradtál | a Hierarchy tetején a **<** nyíl |
| Egy objektum a Game nézetben látszik, a Scene nézetben nem | el van rejtve (Scene visibility) | a Hierarchyben a sora elején kattints az áthúzott szem ikonra |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.3` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.3).

---

# 4. fejezet: A hős: sprite sheet, Rigidbody 2D, collider

A fejezet végére ott áll a pályán a játék főhőse, a varázslótanonc: leesik a talajra, megáll rajta, nem borul fel, és prefabként bármelyik pályára betehető. Mozogni és animálódni még nem fog; azt a következő két fejezet adja hozzá.

**Új fogalmak:** sprite sheet, képkocka (frame), rácsos szeletelés, pivot, Capsule Collider 2D, a Rigidbody 2D beállításai (Collision Detection, Interpolate, Constraints), tag.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.3` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.3). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.3 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 4.1 A hős grafikája

| | |
|---|---|
| Csomag | **Wizard Pack** |
| Szerző | LuizMelo |
| Honnan | `luizmelo.itch.io/wizard-pack` |
| Fájl | `Wizard Pack.zip` |
| Licenc | CC0 (közkincs) |

Töltsd le, és bontsd ki. A mappában nyolc kép van, mindegyik egy mozdulat:

| Fájl | Mozdulat | Képkockák |
|---|---|---|
| `Idle.png` | áll | 6 |
| `Run.png` | fut | 8 |
| `Jump.png` | ugrik (felfelé) | 2 |
| `Fall.png` | esik | 2 |
| `Attack1.png` | bottal üt | 8 |
| `Attack2.png` | varázsol | 8 |
| `Hit.png` | találat éri | 4 |
| `Death.png` | elesik | 7 |

Mielőtt továbbmész, vedd fel a csomagot a `CREDITS.md` fájlba (2.1. pont):

```
| Wizard Pack | LuizMelo | https://luizmelo.itch.io/wizard-pack | CC0 |
```

**Mi az a sprite sheet?** Nyisd meg az `Idle.png` fájlt egy képnézőben. Hat varázsló áll egymás mellett, mindegyik egy hajszálnyit másképp. Ez egy **sprite sheet**: egy animáció **képkockái (frame)** egyetlen képfájlban, egymás mellett. Ha a játék gyorsan egymás után mutatja őket, a figura mozog; ez lesz az 5. fejezet.

Minden képkocka 231 × 190 képpont, de a varázsló ebből csak nagyjából 57 × 86 képpontot foglal el. A sok üres hely nem pazarlás: a többi mozdulatnál oda lendül a bot, és ott villan a varázslat. A rajzoló minden képkockát ugyanakkora „vászonra” rajzolt, és a figura talpa mindegyiken ugyanott van. Ezt mindjárt kihasználjuk.

## 4.2 Importálás: miért 48?

1. A Project ablakban hozd létre az `Assets/ThirdParty/LuizMeloWizard` mappát, és hozd be a nyolc képet (behúzással vagy az **Import New Asset…** ponttal, ahogy a 2.2. pontban).
2. Jelöld ki mind a nyolcat, és az Inspectorban állítsd be:

| Beállítás | Érték | Megjegyzés |
|---|---|---|
| **Sprite Mode** | Multiple | egy fájlban több kép van (a Unity eleve így hozza be) |
| **Pixels Per Unit** | **48** | lásd lent |
| **Mesh Type** | Tight | maradhat: ezeket a képeket nem csempézzük (az alatta lévő **Mesh Triangulation** sor is maradjon) |
| **Filter Mode** | Point (no filter) | |
| **Compression** | None | |

3. **Apply.** Ha Apply nélkül kattintasz máshová, a Unity megkérdezi, mi legyen a változtatásokkal („Unapplied import settings for '8' files”): válaszd a **Save** gombot.

Két apróság, amit közben látsz. Amíg több kép van kijelölve, az **Open Sprite Editor** gomb szürke: szeletelni egyenként lehet. És amíg a Compression nem None, az Inspector alján figyelmeztetés áll arról, hogy a kép mérete nem osztható néggyel, ezért nem tömöríthető; a None beállítással ez eltűnik, mert nem kérünk tömörítést.

**Miért nem 32, mint az erdőnél?** Számoljunk. A varázsló 86 képpont magas. 32-es értékkel 86 / 32 ≈ 2,7 unit, vagyis majdnem három csempe magas lenne: nem férne el a platformok alatt, és a 16 × 9 csempés képernyőn óriásnak hatna. 48-as értékkel 86 / 48 ≈ **1,8 unit**: ez illik a pályához, és megfelel a GDD-nek (a hős feje fölött 3 mező szabad hely van).

A Pixels Per Unit tehát nem a kép adottsága, hanem **a te döntésed** arról, mekkora legyen valami a világban. Ára is van: a hős képpontjai így kisebbek, mint a talajéi (egy talaj-képpont 1/32, egy hős-képpont 1/48 unit). Szigorú pixelgrafikában ezt kerülik; nálunk ez a kompromisszum ára annak, hogy két kész csomagból dolgozunk, és egyiket sem rajzoljuk át. A hős 48-as értéket kap, a környezet 32-eset; az ellenségeknél a 13. fejezetben újra számolunk.

## 4.3 Szeletelés rácsra és a pivot

A 3. fejezetben kézzel húztál három téglalapot. Itt a képkockák egyforma méretűek, ezért a Sprite Editor egy lépésben felvágja a lapot.

1. Jelöld ki az `Idle` képet (csak azt az egyet), és kattints az **Open Sprite Editor** gombra. A lapon már hat téglalap van: a Unity importáláskor körberajzolta a hat figurát. Kattints rá kettőre, és nézd meg a jobb alsó **Sprite** panelen a méretüket: nem egyformák (az első például 59 × 88 képpont), és mindegyiknek a saját közepén van a viszonyítási pontja. Animációnál ettől a figura képkockáról képkockára odébb ugrana. Ezért vágjuk újra, egyforma rácsra.
2. Az ablak tetején kattints a **Slice** gombra, és a lenyíló panelen állítsd be (fentről lefelé haladj, mert a Type átállítása után jelennek meg a rács mezői):

| Beállítás | Érték |
|---|---|
| **Type** | Grid By Cell Size |
| **Pixel Size** | X `231`, Y `190` |
| **Pivot** | Custom |
| **Pivot Unit Mode** | Pixels |
| **Custom Pivot** | X `106`, Y `49` |
| **Method** | Delete Existing |

A többi mező maradjon: **Slice on Import** üresen, **Offset** és **Padding** 0, **Keep Empty Rects** üresen. A Pixel Size alapértéke 64 × 64; ahogy átírod, a képen piros vonalak mutatják előre, hol lesznek a vágások. Ha a hat figura egy-egy piros keretbe került, jó a méret.

**Képernyőkép:** a Slice panel a helyes értékekkel; a piros rács a vágás előnézete, a figurák körüli fehér keretek még a Unity automatikus téglalapjai. A panel alján a **Method** alatt a Unity el is magyarázza, mit tesz a Delete Existing

<p class="figure"><img class="shot" src="img/ch04-slice-settings.png" alt="A Sprite Editor Slice panelje: Grid By Cell Size, 231 × 190, Pivot Custom, Pixels, 106 és 49, Delete Existing" width="747"></p>

3. Kattints a panel alján a **Slice** gombra. A lapon hat egyforma téglalap jelenik meg. (A **Delete Existing** miatt a Unity előbb eldobja az automatikus téglalapokat.)
4. Kattints az egyik téglalapra: a neve `Idle_0`, `Idle_1` …, a mérete 231 × 190, és a figura talpánál egy kis kék karika látszik. Ez a **pivot**.
5. Kattints fent, jobbra az **Apply** gombra, és zárd be az ablakot. Ha Apply nélkül zárod be, a Unity rákérdez (*Unsaved Changes Detected*): **Save**.

**Képernyőkép:** szeletelés után: a kijelölt `Idle_4` képkocka, a talpánál a pivot kék karikája

<p class="figure"><img class="shot" src="img/ch04-slice-result.png" alt="A felszeletelt Idle lap: a kijelölt képkocka kerete, a pivot karikája a varázsló talpánál, jobbra lent a Sprite panel" width="747"></p>

A Sprite panelen a pivot most két furcsa számmal szerepel: 0.4588745 és 0.2578947. Ugyanaz a pont, csak a panel **Normalized** módban, a téglalap arányában írja ki: 106 / 231 ≈ 0,459 és 49 / 190 ≈ 0,258. Nem kell hozzányúlni.

**Mi a pivot?** A sprite viszonyítási pontja: **ez a pont kerül oda, ahol a GameObject Positionje van**, és e körül forog és tükröződik a kép. Alapból a téglalap közepe. A mi képkockáink közepe viszont valahol a varázsló mellkasa mellett, a levegőben van, a talpa pedig 46 képponttal lejjebb. Ha így hagynánk, a hős Positionje semmit nem mondana arról, hol áll.

Ezért a pivotot a **talpához** tesszük:

- **Y = 49:** a talp a képkocka aljától 49 képpontra van (ne feledd: az y alulról számol);
- **X = 106:** itt van a két lába között a test közepe.

Ettől három dolog lesz egyszerű:

- A hős Positionje azt jelenti: **itt áll a talpa.** Ha a talaj teteje y = -2.5, a talajon álló hős Y értéke is e körül lesz (a 4.6. pontban szándékosan két képponttal lejjebb engedjük, a fűbe).
- Ha a hős megfordul (a képét tükrözzük), a teste a helyén marad, mert a tükrözés tengelye a teste közepén megy át.
- Mind a nyolc lap ugyanazt a pivotot kapja, ezért amikor az animáció az egyik mozdulatról a másikra vált, a figura nem ugrik odébb.

6. Ismételd meg az 1–5. lépést a másik hét lappal, **ugyanezekkel az értékekkel**. A Slice panel megjegyzi, amit legutóbb beírtál, így a többi lapnál elég megnyitni a panelt, ránézni, és megnyomni a **Slice** gombot. A végén ellenőrizd a darabszámot a 4.1. pont táblázatából: ha egy lap alatt több vagy kevesebb sprite van, a Pixel Size nem 231 × 190.

## 4.4 A hős GameObject

Nyisd meg a `Level01` scene-t.

1. A Project ablakban nyisd le az `Idle` lapot a képe melletti kis kerek nyílgombbal, és húzd az `Idle_0` sprite-ot a Hierarchy **üres részére** (ne a `Level` alá: a hős nem pályaelem). Az új objektum neve `Idle_0`, a helye (0, 0, 0).
2. Nevezd át `Player`-re.
3. A Transform **Position** legyen (-6, 1, 0): a pálya elején, a levegőben.
4. A Sprite Rendereren a **Sorting Layer** legyen `Characters`.
5. Az Inspector tetején a **Tag** listából válaszd a `Player` értéket.

**Mi az a tag?** Egy szöveges címke a GameObjecten, amelyre a kód rákérdezhet. A 0. fejezet egyik példája ezt használta: `other.CompareTag("Player")`. A `Player` tag minden Unity-projektben eleve létezik (a listában: Untagged, Respawn, Finish, EditorOnly, MainCamera, Player, GameController); mi csak ráragasztjuk a hősre. Sokszor lesz rá szükség: a tüske, a szakadék alja, a felvehető tárgy mind azt kérdezi majd, hogy „a hős ért-e hozzám?”.

A hős most ott lebeg a kép bal oldalán. Nézd meg a Game nézetben: nagyjából két mező magas.

## 4.5 Rigidbody 2D: nem csak ráteszed

1. Jelöld ki a `Player` objektumot: **Add Component > Rigidbody 2D**.
2. Állítsd be:

| Beállítás | Érték | Miért |
|---|---|---|
| **Body Type** | Dynamic | a fizika mozgatja: hat rá a gravitáció, ütközik (ez az alapérték) |
| **Collision Detection** | **Continuous** | gyors mozgásnál se menjen át semmin |
| **Interpolate** | **Interpolate** | a mozgása a képernyőn egyenletes legyen |
| **Constraints** (nyisd le a kis háromszöggel) **> Freeze Rotation** | **Z** bepipálva | ne boruljon fel |

A többi maradjon (a **Gravity Scale** értékét a 7. fejezetben, az ugrásnál hangoljuk be).

**Collision Detection.** A fizika nem folyamatosan számol, hanem lépésenként, másodpercenként ötvenszer. **Discrete** módban minden lépésben csak azt nézi meg, hogy a test az **új helyén** belelóg-e valamibe. Ha a test egy lépés alatt nagyot ugrik (gyorsan zuhan), egy vékony platform egyik oldaláról a másikra kerülhet úgy, hogy közben egyszer sem „volt benne”. **Continuous** módban a Unity a két hely közötti utat is ellenőrzi. Ez több számolás, ezért nem ez az alapérték; a hősnek megéri, a díszletnek és a lassú tárgyaknak nem kell.

**Interpolate.** A fizika másodpercenként 50 lépést tesz, a képernyő viszont 60-at, 144-et, vagy amennyit a géped bír. A kettő nem esik egybe, ezért a fizikával mozgatott test képe apró rángásokkal halad. Az **Interpolate** beállítás a két fizikai lépés között kisimítja a mozgást. Most még nem látod a különbséget; a 9. fejezetben, amikor a kamera a hőst követi, e nélkül remegne a kép.

**Freeze Rotation.** A Dynamic test forogni is tud. Egy ládának ez jól áll; egy hős, aki az első lökéstől eldől, és fekve marad, kevésbé. A „Próbáld ki” 3. feladatában megnézheted.

## 4.6 Collider: miért kapszula?

A hősnek fizikai alak is kell. Kézenfekvő lenne a Box Collider 2D, de a téglalap sarkai beleakadnak mindenbe: a platform sarkába, két szomszédos talajdarab határába. A **Capsule Collider 2D** alul-felül lekerekített: lecsúszik a sarkokról, és átgördül az apró egyenetlenségeken. Platformjátékban a hős collidere szinte mindig kapszula.

1. **Add Component > Capsule Collider 2D.**
2. A Unity a kapszulát a teljes képkockára méretezi (Size 4.8125 × 3.958333, vagyis 231 / 48 és 190 / 48 unit), ami sokkal nagyobb a varázslónál. Írd át:

| Beállítás | Érték |
|---|---|
| **Offset** | X `0`, Y `0.9125` |
| **Size** | X `0.7`, Y `1.7` |
| **Direction** | Vertical (ez az alapérték) |

**Honnan jönnek a számok?** A varázsló teste a botja nélkül nagyjából 32 képpont széles és 86 magas, vagyis 0,67 × 1,8 unit. A collider ennél egy hajszállal alacsonyabb (1.7), hogy a csuklya hegye ne akadjon be alacsony helyeken. Az Offset a collider **közepe** a pivothoz képest. A pivot a talpnál van, a kapszula 1.7 magas: ha a közepe 0.85-tel lenne a talp fölött, az alja pontosan a talpnál lenne. Mi egy kicsit feljebb tesszük, 0.9125-re.

**Miért nem 0.85?** Mert akkor a hős a fű **tetején** állna, mint egy asztallapon. A talaj csempéinek felső két képpontsora a fűszálak világos csúcsa; szebb, ha a láb ezek közé lép. Egy csempe-képpont 1 / 32 = 0,03125 unit (a csempék Pixels Per Unit értéke 32), kettő 0,0625. Ennyivel emeljük meg a kapszulát: 0.85 + 0.0625 = 0.9125. A fizika a kapszula alját állítja meg a talajon, a talp pedig két képponttal lejjebb, a fűben van. Pixelgrafikánál az ilyen egy-két képpontos igazítás sokat számít: ettől „áll” a figura a világban, és nem lebeg fölötte.

A bot, a kinyújtott kéz és a varázslat **nincs** a colliderben, és ez így jó: a collider azt mondja meg, hol van a hős **teste**. Az, hogy a bot mit talál el, külön kérdés lesz (12. fejezet).

A Scene nézetben vékony világoszöld vonal mutatja a kapszulát (jelöld ki a `Player` objektumot, vidd fölé az egeret, és nyomd meg az F-et, hogy közelről lásd). Ha szemre akarod igazítani, az **Edit Collider** gombbal fogantyúkat kapsz rá.

**Képernyőkép:** a hős a két új componenttel

<p class="figure"><img class="shot" src="img/ch04-player-components.jpg" alt="A Unity szerkesztő: a Scene nézetben a varázsló a kapszulával, az Inspectorban a Rigidbody 2D és a Capsule Collider 2D" width="747"></p>

① a varázsló körül a kapszula világoszöld vonala, az alja egy hajszállal a talp fölött · ② a `Player` a Hierarchy gyökerében · ③ Rigidbody 2D: Continuous, Interpolate, Freeze Rotation Z · ④ Capsule Collider 2D: Offset 0 és 0.9125, Size 0.7 × 1.7

## 4.7 Próba és prefab

Nyomd meg a Playt. A varázsló leesik, és megáll a talajon. Jelöld ki, és nézd meg a Transformot: a **Position Y** értéke **-2.5575**. A `Ground_A` teteje -2.5 magasan van, a talp tehát nagyjából két képponttal alatta, a fűben: ezt adta a talphoz tett pivot és a megemelt kapszula. (A számolt -2.5625-től öt ezreddel tér el, és ez nem hiba: a fizika a testek között hajszálnyi rést tart, hogy ne akadjanak egymásba. Szemmel nem látszik.)

**Képernyőkép:** Play mód: a hős a talajon áll, a Position Y értéke -2.5575

<p class="figure"><img class="shot" src="img/ch04-play-standing.jpg" alt="Game nézet Play módban: a varázsló a talajon áll az erdő előtt; az Inspectorban Position -6, -2.5575, 0" width="747"></p>

Állítsd le a játékot, és készíts a hősből prefabot:

1. Húzd a `Player` objektumot a Hierarchyből az `Assets/_Project/Prefabs` mappába. A neve a Hierarchyben kék lesz, az Inspector tetején pedig megjelenik a már ismert **Prefab** sor (Overrides, Select, Open).

A hősből egy lesz a pályán, mégis megéri: a következő pályára ugyanezt a prefabot húzod be, és amit a hősön később javítasz (új script, más sebesség), az minden pályán egyszerre javul.

Mentsd a scene-t, és commitold a fejezet állapotát:

```
git add .
git commit -m "Chapter 4: the hero as a prefab with Rigidbody 2D and capsule collider"
git push
```

## Próbáld ki

1. **Mekkora lenne 32-vel?** Az `Idle` lap importbeállításában írd át a Pixels Per Unit értékét 32-re (**Apply**). Mekkora lett a hős a platformokhoz képest? És a zöld kapszula? Miért nem változott? Állítsd vissza 48-ra.
2. **Pivot középen.** A Sprite Editorban az `Idle_0` téglalapon állítsd a **Pivot** értékét Centerre (**Apply**). Hol van most a varázsló a kapszulához képest? Hol „áll” Play módban? Állítsd vissza (Custom, Pixels, 106 és 49).
3. **Eldől.** Vedd ki a pipát a **Freeze Rotation Z** mellől, a Transformon írd a **Rotation Z** értékét 10-re (a hős kicsit megdől), és indítsd el. Mi történik? Mennyi a Rotation Z a végén? Most pipáld vissza a Freeze Rotation Z-t, és indítsd el újra, még mindig 10 fokkal megdöntve. Mi a különbség? A végén a Rotation Z legyen megint 0.
4. **A szakadék széle: kapszula és doboz.** Tedd a hőst a (4.2, 1, 0) helyre: a közepe épp túllóg a `Ground_A` jobb szélén (x = 4). Indítsd el, és közben figyeld a Position Y értékét. Hová lesz a hős? Állítsd le, kapcsold ki a Capsule Collider 2D componentet (a neve előtti jelölőnégyzettel), és tegyél a hősre egy ugyanekkora **Box Collider 2D** componentet (Offset 0 és 0.9125, Size 0.7 × 1.7). Ejtsd le megint ugyanonnan. Mi a különbség? Melyik viselkedést szeretnéd egy platformjátékban? A végén töröld a dobozt, kapcsold vissza a kapszulát, és tedd vissza a hőst a (-6, 1, 0) helyre.
5. **Tükrözés.** Pipáld be a Sprite Rendereren a **Flip X** jelölőnégyzetet. A varázsló megfordul; a teste a kapszulában marad? Mi történne, ha a pivot X értéke 106 helyett 60 lenne?
6. **Nézd végig az `Attack1` képkockáit** a Project ablakban (az egyes sprite-okra kattintva az Inspector alján látod a képet). Hányadik képkockán csap le a bot? Jegyezd fel: a 12. fejezetben erre a képkockára időzítjük a sebzést.

## Ellenőrizd

| | |
|---|---|
| ☐ | A nyolc lap az `Assets/ThirdParty/LuizMeloWizard` mappában van, Pixels Per Unit 48, Point, Compression None, és a csomag szerepel a `CREDITS.md` fájlban. |
| ☐ | Minden lap annyi sprite-ra van vágva, ahány képkockája van, és mindegyik pivotja Custom (106, 49 képpont). |
| ☐ | A `Player` objektumon négy component van: Transform, Sprite Renderer, Rigidbody 2D, Capsule Collider 2D; a tagje `Player`, a sorting layere `Characters`. |
| ☐ | Play módban a hős a talajra esik, megáll, és nem borul fel. |
| ☐ | A `Prefabs` mappában ott a `Player` prefab. |
| ☐ | Meg tudod mondani, mit jelent a Pixels Per Unit, mit a pivot, és miért kapszula a hős collidere. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A lap alatt nem annyi sprite van, mint a táblázatban | a Pixel Size nem 231 × 190, vagy a Type Automatic maradt | Sprite Editor, **Slice**: Grid By Cell Size, 231 × 190, Delete Existing |
| A hős óriási, vagy apró | a Pixels Per Unit nem 48 | importbeállítás: 48, **Apply** |
| A hős a talajba süllyedve vagy fölötte lebegve áll meg | a pivot nem a talpnál van, vagy a collider Offset értéke más | Sprite Editor: Custom Pivot 106, 49 (Pixels); collider: Offset 0, 0.9125 |
| A hős nem látszik | a `Default` sorting layeren maradt, az erdő mögött | Sprite Renderer: Sorting Layer `Characters` |
| A hős átesik a talajon | nincs rajta collider, vagy 3D-s collider került rá | **Capsule Collider 2D** (a „2D” a végén) |
| A hős nem esik le | nincs rajta Rigidbody 2D, vagy a Body Type nem Dynamic | Rigidbody 2D, Body Type: Dynamic |
| A hős eldől, és fekve marad | nincs bepipálva a Freeze Rotation Z | Rigidbody 2D: Constraints |
| A hős lecsúszik a talaj széléről, és eltűnik | a szakadék fölé tetted; a pályának nincs alja, ezért a végtelenségig zuhan | állítsd le a játékot, és tedd vissza: Position (-6, 1, 0). A szakadék alját a 10. fejezet kezeli |
| Az Inspectorban nincs **Open Sprite Editor**, vagy szürke | több kép van kijelölve | egyetlen lapot jelölj ki |
| Az animáció képei között a figura ide-oda ugrik (az 5. fejezetben derül ki) | a lapok nem ugyanazt a pivotot kapták | minden lapot ugyanazokkal a Slice-értékekkel vágj újra |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.4` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.4).

---

# 5. fejezet: Animáció

A fejezet végére a varázsló él: állás közben lélegzik, és ha azt mondod neki, hogy fut, akkor fut. Azt, hogy **mikor** fusson, egyelőre kézzel állítod be; a 6. fejezetben ezt már a mozgást vezérlő script teszi meg.

**Új fogalmak:** animation clip, keyframe, sample rate, Animator Controller, Animator component, state machine (állapotgép), state, transition, parameter.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.4` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.4). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.4 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 5.1 Három dolog, amit könnyű összekeverni

A Unityben az animációhoz három külön dolog kell, és a nevük bosszantóan hasonlít.

| Mi | Micsoda | Mit tud |
|---|---|---|
| **Animation clip** | asset (`.anim` fájl) | egyetlen mozdulat: mi változik és mikor. Nálunk: melyik pillanatban melyik képkocka látszik |
| **Animator Controller** | asset (`.controller` fájl) | a clipek „térképe”: melyik mozdulatból melyikbe és milyen feltétellel lehet átmenni |
| **Animator** | component a GameObjecten | lejátssza a hozzá rendelt Animator Controllert ezen az objektumon |

Egy mondatban: a **clip** a mozdulat, a **controller** a szabály, az **Animator** a lejátszó. A hősnek most két clipje lesz (áll, fut), egy controllere és egy Animator componentje.

Két ablak is tartozik hozzájuk, hasonlóan megtévesztő névvel:

- az **Animation** ablakban egy clipet szerkesztesz (képkockák az időben);
- az **Animator** ablakban a controllert szerkeszted (dobozok és nyilak).

Nyisd meg mindkettőt a **Window > Animation** menüből (**Animation**, gyorsbillentyűje Ctrl+6, és **Animator**). Az Animation külön kis ablakban nyílik meg, az Animator fülként a Scene és a Game mellett. Egyik hely sem jó: az elsőhöz a Project ablakból kell majd képeket húzni, a második eltakarja a pályát. Rendezd át őket:

1. Fogd meg az **Animation** ablak fülét, és húzd a Project ablak **jobb szélére**, amíg a Unity a jobb felét ki nem jelöli; ott engedd el. Az alsó sáv most két részre oszlik: balra a Project, jobbra az Animation. (Ha a Project és a Console **mellé, fülnek** tennéd, nem látnád egyszerre a kettőt, és nem tudnál az egyikből a másikba húzni.)
2. Fogd meg az **Animator** fülét, és húzd az Animation füle mellé: ezek ketten osztozhatnak egy helyen.
3. Az alsó sáv és a Scene közötti határvonalat húzd feljebb, hogy az alsó ablakoknak több hely jusson.

A Project ablak így keskenyebb lett. A jobb alsó sarkában lévő csúszkát húzd teljesen balra: az ikonok helyett **lista** jelenik meg, abban könnyebb több képet kijelölni.

## 5.2 Az első clip: Idle

Nyisd meg a `Level01` scene-t, és hozd létre az `Assets/_Project/Animations/Player` mappát.

1. Jelöld ki a Hierarchyben a `Player` objektumot. Az Animation ablak közepén ez áll: *To begin animating Player, create an Animator and an Animation Clip.* Alatta egy **Create** gomb. (Ha a felirat *No animatable object selected*, akkor nem GameObject van kijelölve, hanem például egy mappa.)
2. Kattints a **Create** gombra. Megnyílik a **Create New Animation** mentési ablak: menj az `Assets/_Project/Animations/Player` mappába, a fájl neve a felkínált `New Animation` helyett legyen `Player_Idle`, és mentsd el.

Ezzel a Unity négy dolgot csinált egyszerre:

- létrehozta a `Player_Idle` clipet (még üres);
- mellé létrehozott egy **Animator Controllert**, amelyet az objektumról nevezett el: `Player`;
- a clipet betette a controllerbe, alapértelmezett állapotként;
- a `Player` objektumra **Animator** componentet tett, és beállította rajta a controllert.

Nézd meg mind a négyet: a Project ablakban a két új fájlt, az Inspectorban az Animator componentet (a **Controller** mezőben a `Player`), az Animator ablakban pedig egy narancssárga `Player_Idle` dobozt.

3. Most kerüljenek a clipbe a képkockák. A Project ablakban menj az `Assets/ThirdParty/LuizMeloWizard` mappába, nyisd le az `Idle` lapot a neve előtti kis háromszöggel, kattints az `Idle_0` sprite-ra, majd a Shift nyomva tartásával az `Idle_5` sprite-ra: mind a hat ki van jelölve. Húzd őket az Animation ablak jobb oldalára, az idővonalra. (Közben a `Player` kijelölése megszűnik, de az Animation ablak megjegyzi, melyik clipen dolgozol.)

Az idővonal elején hat kis rombusz jelent meg szorosan egymás mellett, a bal oldali listában pedig egy sor: **Player : Sprite**. A rombuszok a **keyframe**-ek (kulcskockák): egy keyframe azt rögzíti, hogy egy adott pillanatban egy tulajdonságnak mi az értéke. Itt a tulajdonság a Sprite Renderer **Sprite** mezője, az érték pedig az a kép, amelyik abban a pillanatban látszik. A clip tehát nem tartalmazza a képeket: csak azt írja le, hogy az idő múlásával **melyik mezőbe mit kell beírni**. Ugyanígy lehet animálni bármilyen más mezőt is: helyet, méretet, színt (a „Próbáld ki” 4. feladata).

4. Nyomd meg az Animation ablak lejátszás gombját (a kis háromszög az ablak eszköztárán, a **Preview** felirat és a piros kör után). A varázsló a Scene nézetben mozog, csak éppen eszeveszett gyorsan.

**Sample rate.** A clip alapból másodpercenként 60 mintával (sample) dolgozik, és a hat képkocka hat egymást követő mintára került: az egész mozdulat egy tizedmásodperc. A kézzel rajzolt animáció ennél sokkal lassabb: a pixelgrafikás játékok többnyire másodpercenként 8–12 képkockát mutatnak.

5. A clip neve alatt keresd meg a **Samples** mezőt. Ha nem látod, az Animation ablak eszköztárának jobb végén kattints a **fogaskerék** gombra, és pipáld be a **Show Sample Rate** pontot. Írd át a mezőt `60`-ról `10`-re, és nyomj Entert. (Ugyanebben a menüben van egy **Set Sample Rate** almenü is, de abban csak néhány kész érték választható; nekünk kevesebb kell.)

A hat rombusz széthúzódott: az idővonalon most a 0, 1 … 5 jelnél áll egy-egy (az idővonal képkockában számol). Egy képkocka egy tizedmásodpercig látszik, a teljes mozdulat 0,6 másodperc. Játszd le újra: a varázsló nyugodtan lélegzik, a köpenye lebben.

6. Állítsd le a lejátszást (ugyanazzal a gombbal), és kapcsold ki az előnézetet: a **Preview** gomb az Animation ablak eszköztárán a lejátszás leállítása után is bekapcsolva marad. Amíg be van kapcsolva, a Scene nézet az animáció éppen kiválasztott képkockáját mutatja.

**Képernyőkép:** a `Player_Idle` clip a hat képkockával

<p class="figure"><img class="shot" src="img/ch05-animation-idle.jpg" alt="A Unity szerkesztő: balra lent a Project ablak listanézetben a hat Idle sprite-tal, mellette az Animation ablak hat keyframe-mel" width="747"></p>

① a hat Idle sprite a Project ablak listájában · ② a clip neve (lenyíló lista), alatta a **Samples** mező · ③ a hat keyframe · ④ Preview, felvétel (piros kör) és a lejátszógombok · ⑤ a fogaskerék menüje (Show Sample Rate)

**Vigyázz a piros gombbal.** A Preview mellett van egy piros kör: ez a **felvétel (record)** mód. Amíg be van kapcsolva, minden, amit a kijelölt objektumon átállítasz (hely, méret, szín), keyframe-ként bekerül a clipbe. Hasznos eszköz, de ha véletlenül bekapcsolva marad, a clip tele lesz olyasmivel, amit nem akartál. Ha az Inspector mezői pirosak, felvétel megy: kapcsold ki.

**Ismétlődik?** Kattints a Project ablakban a `Player_Idle` clipre (az `Animations/Player` mappában). Az Inspector tetején ott a hossza (**Length 0.600**, 10 FPS), alatta a **Loop Time** be van pipálva: a clip a végére érve elölről kezdődik. Az állásnak és a futásnak ez kell. Egy halálanimációnak nem: az egyszer játszódik le, és az utolsó képkockán megáll (11. fejezet).

## 5.3 A második clip: Run

1. A `Player` legyen kijelölve. Az Animation ablak bal felső sarkában áll a clip neve (`Player_Idle`): ez egy lenyíló lista. Nyisd le (felül keresőmező, alatta a meglévő clipek), és válaszd a **Create New Clip…** pontot.
2. Mentsd `Player_Run` néven. A mentési ablak többnyire az előző clip mappájában nyílik, de nem mindig: mentés előtt nézd meg, hogy az `Assets/_Project/Animations/Player` mappában állsz-e.
3. Húzd be a `Run` lap nyolc sprite-ját (`Run_0` … `Run_7`) az idővonalra.
4. A **Samples** itt is legyen `10` (az új clip megint 60-nal indul).
5. Játszd le: a varázsló helyben fut. Állítsd le, és kapcsold ki az előnézetet.

A clipek között a lenyíló listával válthatsz. Az Animator ablakban közben megjelent egy második, szürke doboz: `Player_Run`. Az új clip magától bekerült a controllerbe.

## 5.4 Az Animator ablak: állapotok és nyilak

Indítsd el a játékot. A varázsló lélegzik: a controller alapértelmezett állapota, a `Player_Idle` megy. A `Player_Run` soha nem kerül sorra, mert semmi nem vezet oda. Állítsd le, és nézd meg az Animator ablakot.

Amit látsz, az egy **state machine (állapotgép)**: a programozás egyik legrégebbi és leghasznosabb mintája. Három szabálya van:

- a gép mindig pontosan **egy állapotban (state)** van;
- az állapotok között **átmenetek (transition)** vezetnek, mindegyik feltételhez kötve;
- ha egy átmenet feltétele teljesül, a gép átlép a másik állapotba.

Nálunk egy állapot egy clip lejátszását jelenti. A dobozok:

| Doboz | Mit jelent |
|---|---|
| **Entry** (zöld) | a belépési pont; innen egy nyíl mutat az alapértelmezett állapotra |
| `Player_Idle` (narancssárga) | az **alapértelmezett állapot**: ezzel indul a gép |
| `Player_Run` (szürke) | egy másik állapot |
| **Any State** (türkiz) | „bármelyik állapotból”: olyan átmenetekhez, amelyek mindenhonnan indulhatnak (például a halál; 11. fejezet) |
| **Exit** (piros, jobbra, lehet, hogy görgetni kell hozzá) | kilépés; nekünk nem kell |

A dobozokat az egérrel odébb húzhatod; a hátteret a középső egérgombbal (vagy Alt + bal gombbal) mozgathatod, a görgővel nagyíthatsz. Rendezd el úgy, hogy a `Player_Idle` az Entry fölött, a `Player_Run` pedig tőle jobbra legyen, és egyik se takarja az Any State dobozt: a két doboz között így jól látszanak majd a nyilak.

### A paraméter

Az átmenet feltétele egy **parameter** értékét vizsgálja. A paraméter a controller saját változója: a kód írja (6. fejezet), az átmenetek olvassák.

1. Az Animator ablak bal oldalán válaszd a **Parameters** fület (mellette a Layers áll). A lista még üres (*List is Empty*).
2. Kattints a keresőmező melletti **+** gombra, és válaszd a **Float** típust. A felkínált `New Float` név helyett írd be: `Speed`, és nyomj Entert. A neve mellett ott az értéke: 0.

A négy típus:

| Típus | Mire való | Példa |
|---|---|---|
| **Float** | törtszám | `Speed`: milyen gyorsan megy a hős |
| **Int** | egész szám | hányadik ütés a kombóban |
| **Bool** | igaz vagy hamis, amíg át nem állítják | `IsGrounded`: a talajon áll-e |
| **Trigger** | egyszeri jelzés: az első átmenet, amelyik felhasználja, vissza is állítja | `Attack`: most ütött |

A névre figyelj: a kód szöveggel hivatkozik rá (`"Speed"`), és a kis- és nagybetű számít. Mi a paramétereket nagy kezdőbetűvel írjuk.

### Az átmenetek

3. Kattints a jobb gombbal a `Player_Idle` dobozra, válaszd a **Make Transition** pontot, majd kattints a `Player_Run` dobozra. Nyíl köti össze őket.
4. Ugyanígy húzz egy nyilat visszafelé: a `Player_Run` dobozról a `Player_Idle` dobozra.
5. Kattints a jobbra mutató nyílra (a kettő közül az alsó; a kijelölt nyíl kék lesz). Az Inspector tetején ez áll: `Player_Idle -> Player_Run`. Állítsd be, **ebben a sorrendben**:

| Beállítás | Érték | Miért |
|---|---|---|
| **Conditions**: **+** | `Speed`, **Greater**, `0.1` | akkor fusson, ha mozog |
| **Has Exit Time** | üres | lásd lent |
| **Settings** (nyisd le a kis háromszöggel) **> Transition Duration (s)** | `0` | lásd lent |

A **+** gomb a feltételt rögtön kitölti az első paraméterrel (`Speed`, Greater, 0); neked csak a számot kell átírnod.

6. Kattints a balra mutató nyílra (`Player_Run -> Player_Idle`), és állítsd be ugyanezt, csak a feltétel: `Speed`, **Less**, `0.1`. (Float paraméternél csak ez a kettő választható: Greater és Less.)

**Miért előbb a feltétel?** Az az átmenet, amelynek se kilépési ideje, se feltétele, soha nem történik meg. Ha előbb veszed ki a pipát a Has Exit Time mellől, a Unity ezt rögtön szóvá teszi: az Inspectorban megjelenik egy sárga doboz (*Transition needs at least one condition or an Exit Time to be valid, otherwise it will be ignored.*), a Console-ba pedig figyelmeztetés kerül. Baj nem történik, de fölösleges: ha a feltétel már ott van, mire a pipát kiveszed, a Console üres marad. Fejezet végén mindig nézz rá a Console-ra; a cél az, hogy ne legyen benne se hiba, se figyelmeztetés.

**Képernyőkép:** a kész állapotgép; a kijelölt átmenet az Inspectorban

<p class="figure"><img class="shot" src="img/ch05-animator-transition.jpg" alt="Az Animator ablak két állapottal és két nyíllal; az Inspectorban a Player_Idle -> Player_Run átmenet beállításai" width="747"></p>

① a `Speed` paraméter és az értéke · ② az alapértelmezett állapot narancssárga · ③ a két átmenet; a kijelölt kék · ④ **Has Exit Time** üres · ⑤ **Transition Duration (s)**: 0 · ⑥ **Conditions**: `Speed` Greater 0.1

**Miért 0.1, és nem 0?** A `Speed` a 6. fejezetben a hős vízszintes sebessége lesz, és a fizika a „majdnem álló” testet sem mindig pontosan nullára állítja. Ha a határ 0 lenne, a hős egy ezrednyi csúszástól is futni kezdene. A 0.1 biztos távolság a nullától.

**Has Exit Time.** Ha be van pipálva, az átmenet megvárja, amíg az aktuális clip elér egy adott pontig (ez az **Exit Time**), és csak akkor vált. Egy ütésnél ez kell: az ütés játszódjon végig, mielőtt a hős újra áll. A mozgásnál viszont pont az ellenkezője kell: amikor a játékos megnyomja a gombot, a futás **azonnal** induljon. A Unity minden új átmenetnél bepipálja; a leggyakoribb animációs hiba, hogy ott marad, és a hős fél másodpercig „csúszik” álló pózban, mire futni kezd.

**Transition Duration.** A 3D-s animációban a Unity a két mozdulatot ennyi idő alatt egymásba úsztatja, hogy ne legyen ugrás a csontváz mozgásában. Két rajzolt képkockát nem lehet egymásba úsztatni: nálunk ez az idő csak késleltetné a váltást. Ezért 0.

## 5.5 Próba: te vagy a script

A paramétert még semmi nem állítja, de Play módban te is átírhatod.

1. Indítsd el a játékot. Felül a Game nézet látszik, alul az Animator ablak: ezért kellett alulra tenni. Ha az Animator üres, jelöld ki a `Player` objektumot (az ablak a kijelölt objektum controllerét mutatja; a bal alsó sarkába ki is írja a nevét).
2. Az Animator ablakban a `Player_Idle` doboz alján kék csík halad végig újra meg újra: ez az éppen futó állapot.
3. A **Parameters** fülön írd át a `Speed` értékét `1`-re, és nyomj Entert. A kék csík átugrik a `Player_Run` dobozra, és a varázsló futni kezd (helyben: mozgatni még semmi nem mozgatja).
4. Írd vissza `0`-ra: megáll.

**Képernyőkép:** Play mód: a `Speed` értéke 1, a hős fut

<p class="figure"><img class="shot" src="img/ch05-play-run.jpg" alt="Play mód: fent a Game nézetben a varázsló fut, lent az Animator ablakban a Player_Run állapot alján kék csík" width="747"></p>

① a kézzel beírt érték · ② a kék csík az éppen futó állapotot mutatja · ③ a varázsló fut

Play módban a paraméterek listája nem bővíthető (a **+** gomb szürke), és amit itt átírsz, az a játék leállításakor elvész: a `Speed` megint 0 lesz.

Pontosan ezt fogja csinálni a 6. fejezet scriptje egyetlen sorral: minden képkockában beírja a `Speed` paraméterbe, hogy a hős éppen milyen gyorsan megy. A script nem tud arról, hogy vannak clipek és nyilak; csak egy számot közöl. Hogy abból a számból melyik mozdulat lesz, azt a controller dönti el. Ez a szétválasztás a state machine igazi haszna: az animációt úgy alakíthatod át, hogy a kódhoz nem nyúlsz, és fordítva.

Állítsd le a játékot.

## 5.6 A prefab frissítése

A `Player` prefab-példány, az Animator componentet viszont a Unity csak erre az egy példányra tette rá. Az Inspectorban az Animator component ikonján kis zöld **+** jel mutatja, hogy ez a példány saját kiegészítése (override), és a prefabban még nincs benne.

1. Jelöld ki a `Player` objektumot, és az Inspector tetején nyisd le az **Overrides** listát. Egy sor van benne: **Animator**. (Ha más is szerepel a listában, kattints rá: a Unity egymás mellett mutatja a prefab és a példány értékeit. Ami nem szándékos eltérés, azt a **Revert** gombbal dobd el.)
2. Kattints az **Apply All** gombra.

**Képernyőkép:** az Overrides lista: a példányon van egy Animator, amely a prefabban még nincs

<p class="figure"><img class="shot" src="img/ch05-overrides.png" alt="Az Inspector teteje a lenyitott Overrides listával: Player, alatta Animator zöld pluszjellel, Revert All és Apply All gomb" width="300"></p>

Most a prefabban is ott az Animator. Ellenőrizd: kattints a Project ablakban a `Player` prefabra, és nézd meg az Inspectorban.

Mentsd a scene-t, és commitold:

```
git add .
git commit -m "Chapter 5: Idle and Run clips, Animator Controller with Speed parameter"
git push
```

## Próbáld ki

1. **Gyorsabban, lassabban.** Írd át a `Player_Run` clip **Samples** értékét 6-ra, majd 16-ra, és játszd le. Melyik érték illik egy futó varázslóhoz? A végén állítsd vissza 10-re.
2. **Has Exit Time.** Pipáld be az **Idle → Run** átmeneten a **Has Exit Time** jelölőt, és a **Settings** alatt írd az **Exit Time** értékét `0.9`-re. Play módban írd át a `Speed` értékét 1-re többször egymás után, mindig más pillanatban. Mikor indul el a futás? Miért zavarná ez a játékost? A végén vedd ki a pipát.
3. **Az állapot sebessége.** Kattints az Animator ablakban a `Player_Run` dobozra: az Inspectorban van egy **Speed** mező (ez nem a mi paraméterünk, hanem az állapot lejátszási sebessége). Írd át 2-re, és nézd meg Play módban. Miben más ez, mint a Samples átírása? (Segítség: hány helyen használható ugyanaz a clip?) A végén legyen megint 1.
4. **Nem csak képet lehet animálni.** Nyisd meg a `Sandbox` scene-t, jelöld ki a `Coin` objektumot, és készíts neki egy `Coin_Bob` nevű clipet az `Assets/_Project/Animations` mappába. Az Animation ablakban kattints az **Add Property** gombra, és a **Transform** alatt a **Position** sor végén a **+** jelre: a clip elejére és végére kulcs kerül az érme mostani helyével. Kattints az idővonal számsorán a 0:30 pontra, kapcsold be a **felvételt** (piros kör), és az Inspectorban növeld meg a **Position Y** értékét 0.5-tel. Kapcsold ki a felvételt, és indítsd el a játékot. Mit csinál az érme? Kattints az Animation ablak alján a **Curves** fülre: mit ábrázol a görbe?
5. **Melyik a default?** Az Animator ablakban kattints a jobb gombbal a `Player_Run` dobozra, és válaszd a **Set as Layer Default State** pontot. Mi változott az ablakban? Mit csinál a hős a játék indulásakor, és mit, ha a `Speed` értéke 0 marad? Állítsd vissza: a default a `Player_Idle`.

## Ellenőrizd

| | |
|---|---|
| ☐ | Az `Assets/_Project/Animations/Player` mappában három fájl van: `Player_Idle`, `Player_Run` (clipek) és `Player` (Animator Controller). |
| ☐ | Mindkét clip **Samples** értéke 10, és mindkettő ismétlődik (Loop Time). |
| ☐ | A controllerben van egy `Speed` nevű Float paraméter, és két átmenet: Idle → Run (`Speed` Greater 0.1), Run → Idle (`Speed` Less 0.1). |
| ☐ | Egyik átmeneten sincs bepipálva a **Has Exit Time**, és a **Transition Duration** mindkettőn 0. |
| ☐ | Play módban a hős áll és lélegzik; ha a `Speed` értékét kézzel 1-re írod, azonnal fut, ha 0-ra, azonnal megáll. |
| ☐ | A `Player` prefabban is benne van az Animator component. |
| ☐ | Meg tudod mondani, mi a különbség a clip, az Animator Controller és az Animator component között. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| Az Animation ablakban nincs **Create** gomb, csak ennyi: *No animatable object selected* | nincs kijelölve GameObject | kattints a Hierarchyben a `Player` objektumra |
| Sárga figyelmeztetés a Console-ban: *… doesn't have an Exit Time or any condition, transition will be ignored* | az átmenetről levetted a Has Exit Time pipát, amikor még nem volt feltétele | **Conditions**: **+**, és állítsd be a feltételt; a régi üzenetet a Console **Clear** gombja törli |
| A sprite-okat nem lehet az idővonalra húzni | nem a `Player` van kijelölve, vagy a clip csak olvasható | jelöld ki a `Player` objektumot a Hierarchyben (ne a Project ablakban a prefabot) |
| Az animáció villámgyors | a **Samples** 60 maradt | Samples: 10 |
| Nincs **Samples** mező | nincs bekapcsolva a megjelenítése | az Animation ablak eszköztárának jobb végén a fogaskerék menüjében **Show Sample Rate** |
| A Project ablakból nem tudok az Animation ablakba húzni, mert az egyik eltakarja a másikat | a két ablak egy helyen, fülként osztozik | 5.1. pont: az Animation ablakot a Project **mellé** dokkold, ne fülnek |
| A figura képkockánként ide-oda ugrik | a lapok nem egyforma rácsra és pivottal vannak vágva | 4.3. pont: minden lapot ugyanazokkal a Slice-értékekkel vágj újra |
| Play módban a hős nem lélegzik, csak áll | nincs rajta Animator, vagy a Controller mezője üres | Animator component, **Controller**: `Player` |
| A futás késve indul vagy késve áll le | az átmeneten maradt a **Has Exit Time**, vagy a **Transition Duration** nem 0 | az átmenet Inspectorában vedd ki a pipát, a Duration legyen 0 |
| A hős a `Speed` átírására sem vált | az átmenetnek nincs feltétele, vagy rossz az iránya (Greater és Less felcserélve) | kattints a nyílra, és nézd meg a **Conditions** listát |
| A hős helye, mérete magától megváltozik lejátszáskor | felvétel közben átállítottál valamit, és bekerült a clipbe | az Animation ablak bal oldali listájában jelöld ki a fölösleges sort (például `Position`), és töröld (Delete); csak a `Sprite` sor maradjon |
| Az Animator ablak üres | nincs kijelölve animált objektum | kattints a `Player` objektumra, vagy a Project ablakban a `Player` controllerre |
| Az új pályára tett `Player` nem animál | az Animator csak a régi példányon van, a prefabban nincs | 5.6. pont: Overrides > **Apply All** |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.5` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.5).

---

# 6. fejezet: Az első script: mozgás

A fejezet végére a varázslót te irányítod: a billentyűzetre (vagy a gamepadre) jobbra és balra fut, arra néz, amerre megy, és magától vált az állás és a futás animációja között. Ugrani még nem tud (7. fejezet), és a kamera sem megy utána (9. fejezet).

**Új fogalmak:** `linearVelocity`, az `Update` és a `FixedUpdate` munkamegosztása, akció olvasása (`ReadValue`), `flipX`, `Animator.SetFloat`, súrlódás (friction).

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.5` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.5). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.5 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 6.1 Mit kell tudnia a scriptnek?

A hősön eddig négy component dolgozott, mindegyik a maga dolgát tette, és egyik sem tudott a másikról. A mozgáshoz kell valaki, aki összeköti őket. Ez lesz a `PlayerMovement` script, és négy dolga van:

| # | Mit csinál | Kivel beszél |
|---|---|---|
| 1 | megkérdezi, merre akar menni a játékos | az Input System *Move* akciója |
| 2 | beállítja a hős vízszintes sebességét | Rigidbody 2D |
| 3 | arra fordítja a hőst, amerre megy | Sprite Renderer |
| 4 | megmondja az animációnak, milyen gyorsan megy a hős | Animator |

A scriptet négy lépésben írjuk meg, és minden lépés után kipróbáljuk. Így ha valami nem megy, tudod, melyik három sorban keresd a hibát.

**Előkészület: a kamera álljon.** A 2. fejezetben a `MainCamera` objektumra tettünk egy `DebugCameraPan` scriptet, amely ugyanarra a *Move* akcióra figyel, amelyre most a hős fog. Ha bekapcsolva marad, a gombokra a kamera is elindul. Jelöld ki a `MainCamera` objektumot, görgess az Inspector aljára, és a **Debug Camera Pan (Script)** component neve előtt vedd ki a pipát. A component a kamerán marad, csak nem fut; ha körül akarsz nézni a pályán, bármikor visszakapcsolhatod. A kamera a 9. fejezetig egy helyben áll: a hős ki tud sétálni a képből. Ez most nem hiba.

## 6.2 Az első változat: csak menjen

1. A Project ablakban nyisd meg az `Assets/_Project/Scripts` mappát. Jobb gomb, **Create > MonoBehaviour Script**, a neve `PlayerMovement`.
2. Nyisd meg, és írd át erre:

```csharp
using UnityEngine;
using UnityEngine.InputSystem;

public class PlayerMovement : MonoBehaviour
{
    [SerializeField] private float _moveSpeed = 7f;

    private Rigidbody2D _rigidbody;
    private InputAction _moveAction;
    private float _moveInput;

    private void Awake()
    {
        _rigidbody = GetComponent<Rigidbody2D>();
        _moveAction = InputSystem.actions.FindAction("Move");
    }

    private void Update()
    {
        _moveInput = _moveAction.ReadValue<Vector2>().x;
    }

    private void FixedUpdate()
    {
        _rigidbody.linearVelocityX = _moveInput * _moveSpeed;
    }
}
```

3. Mentsd el, válts a Unityre, és húzd a scriptet a Hierarchyben a `Player` objektumra. (Vagy: jelöld ki a `Player` objektumot, **Add Component**, és írd be: `PlayerMovement`; a listában *Player Movement* néven jelenik meg.)
4. Play, majd kattints egyszer a Game nézetbe. Az **A** és a **D** billentyűre (vagy a nyilakra) a hős csúszik balra és jobbra. Még nem fordul meg, és a lába sem mozog, de megy.

Három mező, három metódus. Nézzük végig.

**`Awake`: mindent egyszer keresünk meg.** A `GetComponent<Rigidbody2D>()` megkeresi **ugyanezen a GameObjecten** a Rigidbody 2D componentet, és eltesszük egy mezőbe. A *Move* akciót ugyanígy: név szerint megkeressük, és eltesszük. A keresés lassú, a mező olvasása gyors, ezért keresni az `Awake`-ben szokás, nem képkockánként.

**`Update`: a bemenetet olvassuk.** A *Move* akció értéke egy `Vector2`. Nekünk csak az `x` kell belőle: balra -1, jobbra +1, ha semmit nem nyomsz, 0. Ezt eltesszük a `_moveInput` mezőbe. Az `Update` minden képkockában lefut, így a játékos szándékáról mindig friss a tudásunk.

**`FixedUpdate`: a fizikát mozgatjuk.** Itt adjuk át a szándékot a Rigidbody 2D-nek: a vízszintes sebessége legyen az irány szorozva a `_moveSpeed` értékével. A `FixedUpdate` a fizika ütemére fut, másodpercenként ötvenszer, közvetlenül a fizika lépése előtt. Ez a 0. fejezetben megígért szabály: **a bemenetet az `Update`-ben olvassuk, a fizikát a `FixedUpdate`-ben mozgatjuk.** A kettő között a `_moveInput` mező viszi át az üzenetet.

**Miért `linearVelocityX`, és nem az egész sebesség?** A `linearVelocity` a test sebessége: egy `Vector2`, unit/másodpercben. Nekünk ebből csak a vízszintes rész a dolgunk. A függőleges részt a gravitáció intézi (a 7. fejezettől az ugrás is), ahhoz itt nem nyúlunk. Ezért csak az X-et írjuk. Régebbi anyagokban ugyanezt így látod: `rb.velocity = new Vector2(x, rb.velocity.y);`. A `velocity` nevet a Unity 6 `linearVelocity`-re cserélte.

**Hol a `Time.deltaTime`?** A `DebugCameraPan` scriptben volt, itt nincs. Ott **elmozdulást** számoltunk: mennyit lépjen a kamera ebben az egy képkockában, ehhez a sebességet meg kellett szorozni az eltelt idővel. Itt **sebességet** adunk meg, unit/másodpercben, és a szorzást a fizika maga végzi el minden lépésben. Ha itt is szoroznál, a hős ötvenszer lassabb lenne.

**Miért nem a Transformot toljuk, mint a kameránál?** Mert a hősön Rigidbody 2D van, és az ő helyéről a fizika dönt. Ha a Transformot közvetlenül írod át, a fizika háta mögött teleportálod a testet: belekerül a falba, a fizika kilöki, te újra beletolod. A szabály: **amin Rigidbody 2D van, azt a Rigidbody 2D-n keresztül mozgatjuk.** (A „Próbáld ki” 2. feladatában megnézheted, mi történik, ha nem.)

**Miért 7?** A játék terve (GDD) szerint a hős futási sebessége 7 unit/másodperc. A kamera 16 unit széles képet lát, a hős tehát bő két másodperc alatt fut át a képernyőn. A `[SerializeField]` miatt az érték az Inspectorban is átírható: a jó sebességet nem kitalálni kell, hanem kipróbálni.

## 6.3 Átlósan lassabb?

Play módban tartsd lenyomva a **D** billentyűt, és nyomd le mellé a **W**-t is. A hős lelassul. A *Move* akció ugyanis négy irányt ismer (ez egy általános készlet, felülnézetes játékhoz is jó), és ha két irányt nyomsz egyszerre, az átlós vektort egységnyi hosszúra vágja: az `x` ilyenkor nem 1, hanem kb. 0,71.

Ha kíváncsi vagy rá, írasd ki: tedd az `Update` végére ideiglenesen a `Debug.Log(_moveInput);` sort, és nézd a Console-t. Amikor megvagy, töröld ki. Ezt a fogást jegyezd meg: ha nem érted, mit csinál a kódod, **írasd ki, amit lát.**

Egy oldalnézetes játékban a hős vagy megy, vagy áll. Ezért a nyers értékből csak az irányt tartjuk meg. Az `Update` új tartalma:

```csharp
    private void Update()
    {
        float x = _moveAction.ReadValue<Vector2>().x;

        if (Mathf.Abs(x) < 0.2f)
        {
            _moveInput = 0f;
        }
        else
        {
            _moveInput = Mathf.Sign(x);
        }
    }
```

A `Mathf.Abs` az abszolút érték, a `Mathf.Sign` az előjel: pozitív számra 1, negatívra -1. Ha az érték a nullához közel van (0,2 alatt), állunk; különben teljes sebességgel megyünk arra, amerre az előjel mutat. A 0,2-es küszöb a gamepad miatt kell: a kar a középállásban sem mindig pontosan nullát ad.

## 6.4 Merre néz a hős?

A Sprite Rendereren van egy **Flip** jelölőpár; az X a képet a függőleges tengelye körül tükrözi. A 4. fejezetben ezért tettük a pivotot a test közepére: tükrözéskor a varázsló a kapszulában marad. Most a script kapcsolja a jelölőt.

Egy új mező és egy új sor az `Awake`-be:

```csharp
    private SpriteRenderer _spriteRenderer;
```

```csharp
        _spriteRenderer = GetComponent<SpriteRenderer>();
```

Az `Update` végére pedig:

```csharp
        if (_moveInput > 0f)
        {
            _spriteRenderer.flipX = false;
        }
        else if (_moveInput < 0f)
        {
            _spriteRenderer.flipX = true;
        }
```

Próbáld ki: a hős arra fordul, amerre megy, és megálláskor úgy marad.

**Miért nem elég egy sor?** Rövidebb lenne így: `_spriteRenderer.flipX = _moveInput < 0f;`. Csakhogy ez megálláskor is lefut, a 0 pedig nem kisebb, mint 0: a balra futó hős megálláskor mindig visszafordulna jobbra. Ha a játékos nem nyom semmit, a hős maradjon úgy, ahogy volt; ezért van két ág, és a nullára egyik sem vonatkozik.

## 6.5 Az animáció bekötése

Az 5. fejezet végén te voltál a script: kézzel írtad a `Speed` paramétert az Animator ablakban. Most a script veszi át.

Új mező, új sor az `Awake`-be:

```csharp
    private Animator _animator;
```

```csharp
        _animator = GetComponent<Animator>();
```

És egyetlen sor az `Update` végére:

```csharp
        _animator.SetFloat("Speed", Mathf.Abs(_rigidbody.linearVelocityX));
```

Play: a hős elindulva fut, megállva lélegzik. Közben nézd az **Animator** ablakot: a `Speed` értéke magától ugrik 0 és 7 között, a kék sáv pedig hol az egyik, hol a másik dobozban fut.

- A `SetFloat` első paramétere a paraméter **neve**, pontosan úgy, ahogy az Animator ablakban áll: nagy S-sel. Ha elírod (`speed`), a program lefordul, a hős megy, csak éppen nem fut, a Console pedig képkockánként egy sárga figyelmeztetést kap: *Parameter 'speed' does not exist.*
- Az abszolút érték azért kell, mert balra a sebesség negatív, az átmenet feltétele viszont azt kérdezi, nagyobb-e 0.1-nél.
- **Miért a tényleges sebességet adjuk át, és nem a `_moveInput` értékét?** Mert a kettő nem mindig ugyanaz. Ha a hős falnak megy, a játékos nyomja a gombot, a test mégis áll. A futó animáció ilyenkor hazudna; a tényleges sebességgel a hős a fal előtt megáll és lélegzik.

## 6.6 A falra tapadó hős

Indulj el jobbra, és a **D** billentyűt nyomva tartva lépj le a talaj széléről. A hős nem esik be a szakadékba: a szemközti falnak megy, megáll a levegőben, a falra tapadva, és ott marad, amíg a gombot nyomod. Ha elengeded, leesik.

<p class="figure"><img class="shot" src="img/ch06-wall-stick.jpg" alt="Game nézet Play módban: a varázsló a szakadék túlsó falára tapadva lóg; az Inspectorban Position 6.645, -3.196" width="747"></p>

① a hős a szakadék fölött lóg, a túlsó talajdarab oldalának feszülve · ② az Y értéke -3.2 körül áll (a talajon -2.5575 volt): alig csúszott lejjebb, és nem esik tovább

Ez nem a scripted hibája, hanem a fizikáé, pontosabban a **súrlódásé (friction)**. Amíg a gombot nyomod, a script másodpercenként ötvenszer nekitolja a hőst a falnak. Két egymásnak nyomott felület között súrlódás ébred, és ha elég erősen nyomod, a súrlódás megtartja a testet. Ugyanez történik, amikor a tenyereddel a falhoz szorítasz egy könyvet.

A megoldást a 3. fejezetből ismered: a felület tulajdonságait a **Physics Material 2D** írja le.

1. Az `Assets/_Project/Physics` mappában jobb gomb: **Create > 2D > Physics Material 2D**, a neve `NoFriction`.
2. Jelöld ki, és az Inspectorban a **Friction** legyen `0`. A **Bounciness** marad 0.
3. Jelöld ki a `Player` objektumot, és a **Capsule Collider 2D** **Material** rekeszébe húzd be a `NoFriction` assetet. (Vagy kattints a rekesz jobb szélén a kis körre, és válaszd ki a listából.)

Próbáld ki újra: a hős most lecsúszik a fal mentén, és kiesik a pálya alján. (A szakadéknak nincs alja, semmi nem állítja meg. Állítsd le a játékot; a 10. fejezetben a lezuhanásnak következménye is lesz.)

<p class="figure"><img class="shot" src="img/ch06-player-movement.jpg" alt="A Unity szerkesztő Play módban: a varázsló balra néz; az Inspectorban a Capsule Collider 2D anyaga NoFriction, alul a Player Movement component" width="747"></p>

① a hős megállt, és arra néz, amerre utoljára ment · ② a **Capsule Collider 2D** **Material** rekeszében a `NoFriction` · ③ a **Player Movement (Script)** component; a **Move Speed** a `_moveSpeed` mező, amelyet a `[SerializeField]` tett láthatóvá

**Nem fog így a talajon is csúszni, mint a jégen?** Nem. A hőst nem a súrlódás állítja meg, hanem a script: ha elengeded a gombot, a `_moveInput` értéke 0, és a következő fizikai lépésben a vízszintes sebesség is 0 lesz. A súrlódásra a mozgáshoz nincs szükségünk, ezért kapcsolhattuk ki.

## 6.7 A teljes script, a prefab és a commit

A script most így néz ki:

```csharp
using UnityEngine;
using UnityEngine.InputSystem;

public class PlayerMovement : MonoBehaviour
{
    [SerializeField] private float _moveSpeed = 7f;

    private Rigidbody2D _rigidbody;
    private SpriteRenderer _spriteRenderer;
    private Animator _animator;
    private InputAction _moveAction;
    private float _moveInput;

    private void Awake()
    {
        _rigidbody = GetComponent<Rigidbody2D>();
        _spriteRenderer = GetComponent<SpriteRenderer>();
        _animator = GetComponent<Animator>();
        _moveAction = InputSystem.actions.FindAction("Move");
    }

    private void Update()
    {
        float x = _moveAction.ReadValue<Vector2>().x;

        if (Mathf.Abs(x) < 0.2f)
        {
            _moveInput = 0f;
        }
        else
        {
            _moveInput = Mathf.Sign(x);
        }

        if (_moveInput > 0f)
        {
            _spriteRenderer.flipX = false;
        }
        else if (_moveInput < 0f)
        {
            _spriteRenderer.flipX = true;
        }

        _animator.SetFloat("Speed", Mathf.Abs(_rigidbody.linearVelocityX));
    }

    private void FixedUpdate()
    {
        _rigidbody.linearVelocityX = _moveInput * _moveSpeed;
    }
}
```

A mintaprojektben ugyanez a script magyarázó megjegyzésekkel szerepel.

**A prefab.** A script és a súrlódásmentes anyag egyelőre csak a jelenetben álló példányon van meg.

1. Jelöld ki a `Player` objektumot, és nyisd le az **Overrides** listát. Két sornak kell benne lennie: a **Capsule Collider 2D** (a Material miatt) és a **Player Movement** (új component).
2. Ha csak ez a kettő van ott, kattints az **Apply All** gombra.

<p class="figure"><img class="shot" src="img/ch06-overrides.png" alt="Az Inspector teteje a lenyitott Overrides listával: Player, alatta Capsule Collider 2D és Player Movement (Script) zöld pluszjellel, Revert All és Apply All gomb" width="300"></p>

A **Player Movement (Script)** ikonján a zöld plusz azt jelzi, hogy a component új: a prefabban még nincs meg.

Mentsd a scene-t, és commitolj:

```
git add .
git commit -m "Chapter 6: player movement with the Input System, facing and run animation"
git push
```

## Próbáld ki

1. **Hangolás menet közben.** Play módban írd át a `Player` Inspectorában a **Move Speed** értékét 3-ra, majd 12-re, és fuss egyet mindkettővel. Mi történik az értékkel, amikor leállítod a játékot? Hol kell átírnod, ha meg akarod tartani?
2. **A fizika háta mögött.** Cseréld ki a `FixedUpdate` egyetlen sorát erre: `transform.Translate(_moveInput * _moveSpeed * Time.fixedDeltaTime, 0f, 0f);`. Kell hozzá egy fal: Play módban húzd be a Project ablakból a `PlatformStone` prefabot a Scene nézetbe, a hős elé a talajra (ami Play módban kerül a jelenetbe, az a leállításkor eltűnik). Menj neki. Mit csinál a hős? És az animáció? (Segítség: mit mutat most a `linearVelocityX`?) Állítsd vissza.
3. **A lassított zuhanás.** Cseréld ki a `FixedUpdate` sorát erre: `_rigidbody.linearVelocity = new Vector2(_moveInput * _moveSpeed, 0f);`. Indítsd el a játékot, és figyeld, hogyan esik le a hős a kezdőhelyéről. Miért? Állítsd vissza.
4. **Sprint.** Az akciók között van egy *Sprint* nevű is (bal Shift). Vedd fel a *Move* mintájára (`_sprintAction`), és a `FixedUpdate`-ben, ha a `_sprintAction.IsPressed()` igaz, a sebesség legyen másfélszeres. Az `IsPressed` gombhoz való: igaz, amíg a gomb le van nyomva.
5. **Ki ír a paraméterbe?** Play módban tegyél a hős elé egy falat, ahogy a 2. feladatban, állj neki, és tartsd nyomva a gombot. Mit mutat az Animator ablakban a `Speed`? Írd át kézzel 5-re. Mi történik, és miért?
6. **A legegyszerűbb kamera.** Állítsd le a játékot, és a Hierarchyben húzd a `MainCamera` objektumot a `Player` objektumra, hogy a gyereke legyen. Play. Mi lett jobb? Mi zavaró benne, főleg zuhanás közben? Állítsd vissza (**Ctrl+Z**, vagy húzd vissza a kamerát a Hierarchy üres részére, és a Position legyen megint 0, 0, -10): a 9. fejezetben rendes kamerát kap a hős.

## Ellenőrizd

| | |
|---|---|
| ☐ | A `PlayerMovement` script az `Assets/_Project/Scripts` mappában van, és a `Player` objektumon (a prefabban is) rajta van. |
| ☐ | A hős az A/D billentyűre és a nyilakra is megy, és egyformán gyors akkor is, ha közben a W-t vagy az S-t nyomod. |
| ☐ | A hős arra néz, amerre utoljára ment. |
| ☐ | Menet közben a futás, állva az állás animációja megy; a `Speed` paramétert már nem te írod. |
| ☐ | A falnak nyomva a hős nem tapad meg a levegőben, hanem lecsúszik. |
| ☐ | A `MainCamera` objektumon a `DebugCameraPan` ki van kapcsolva. |
| ☐ | Meg tudod mondani, miért az `Update` olvassa a bemenetet, és miért a `FixedUpdate` állítja a sebességet. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A hős nem mozdul, hibaüzenet nincs | a Game nézet nincs fókuszban, vagy a script nem a `Player` objektumon van | kattints a Game nézetbe; nézd meg a `Player` Inspectorát |
| A hős helyett a kamera megy | a `DebugCameraPan` bekapcsolva maradt | `MainCamera`: vedd ki a pipát a component neve elől |
| `NullReferenceException` a `PlayerMovement` `Update` metódusában | elírtad az akció nevét (`"Mov"`), ezért a `FindAction` semmit sem talált | a név `"Move"` (a kis- és nagybetű itt nem számít, a betűk igen) |
| `NullReferenceException` az `Awake` metódusban | a projektben nincs beállítva projektszintű akciókészlet | **Edit > Project Settings > Input System Package**; lásd a 2. fejezet hibatábláját |
| `MissingComponentException` vagy `NullReferenceException` a `FixedUpdate`-ben | a script olyan objektumra került, amelyen nincs Rigidbody 2D | a scriptet a `Player` objektumra tedd, máshonnan vedd le |
| A hős megy, de nem fut (áll az animáció) | a paraméter neve nem egyezik (`speed`), vagy kimaradt a `SetFloat` sor | Console: *Parameter 'speed' does not exist.*; a név pontosan `"Speed"` (itt a kis- és nagybetű is számít) |
| A hős háttal megy | a két `flipX` érték fel van cserélve | jobbra `false`, balra `true` |
| A hős megálláskor mindig jobbra fordul | egy sorban írtad meg a tükrözést | 6.4. pont: két ág, a nullára egyik sem vonatkozik |
| A hős nagyon lassú | `Time.deltaTime` került a sebesség mellé | a `FixedUpdate` sorában nincs szorzás idővel |
| A hős a levegőben a falra tapad | a `NoFriction` nincs a kapszulán, vagy a Friction nem 0 | Capsule Collider 2D: Material; az asseten Friction 0 |
| A hős lassan, lebegve esik | a script a függőleges sebességet is írja | csak a `linearVelocityX` értékét állítsd |
| Az Inspectorban átírt sebesség nem hat | a kódban írtad át az alapértéket, de az Inspector a régit őrzi | az Inspectorban írd át, vagy a component **⋮** menüjében **Reset** |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.6` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.6).

---

# 7. fejezet: Ugrás

A fejezet végére a varázsló ugrik: csak a talajról, a gomb rövid megnyomására kicsit, hosszúra nagyot, és a levegőben külön mozdulata van az emelkedésre és az esésre. Közben megismersz három apró fogást, amelytől egy ugrás „jó érzés” lesz, pedig a játékos észre sem veszi őket.

**Új fogalmak:** gombnyomás mint esemény (`WasPressedThisFrame`), Gravity Scale, talajérzékelés (`Physics2D.OverlapBox`), `LayerMask`, gizmo, Any State átmenet, coyote time, jump buffer, változó magasságú ugrás, `[Header]` és `[Tooltip]`.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.6` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.6). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.6 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 7.1 Mi kell egy jó ugráshoz?

Az ugrás a platformjátékok legfontosabb mozdulata, és több részből áll, mint elsőre gondolnád:

| # | Mi kell hozzá | Hol oldjuk meg |
|---|---|---|
| 1 | a gomb lenyomására a hős felfelé indul | 7.2 |
| 2 | a magassága és az ideje a pályához illik | 7.3 |
| 3 | csak a talajról lehet ugrani | 7.4 |
| 4 | a levegőben más a mozdulata | 7.5 |
| 5 | a játékos keze alatt megbocsátó és pontos | 7.6 |

A `PlayerMovement` scriptet bővítjük, megint lépésenként, minden lépés után próbával.

## 7.2 Az első változat: csak ugorjon

Az akciók között ott a *Jump*: billentyűzeten a **Space**, gamepaden az alsó gomb. Három új mező kell (a `_moveSpeed` alá, illetve a többi privát mező közé):

```csharp
    [SerializeField] private float _jumpVelocity = 13.7f;
```

```csharp
    private InputAction _jumpAction;
    private bool _jumpRequested;
```

Az `Awake` végére:

```csharp
        _jumpAction = InputSystem.actions.FindAction("Jump");
```

Az `Update`-be, az irány kiszámítása után:

```csharp
        if (_jumpAction.WasPressedThisFrame())
        {
            _jumpRequested = true;
        }
```

A `FixedUpdate` végére:

```csharp
        if (_jumpRequested)
        {
            _rigidbody.linearVelocityY = _jumpVelocity;
            _jumpRequested = false;
        }
```

Play, kattints a Game nézetbe, és nyomd meg a Space-t. A hős elrugaszkodik, és kirepül a képből; jó két és fél másodperc múlva esik vissza. Ha közben újra megnyomod a gombot, a levegőben is ugrik, akárhányszor. Ugrik, de ez még nem ugrás. Előbb nézzük meg, mit írtunk.

**A gombnyomás esemény, nem állapot.** A mozgásnál azt kérdeztük, *merre áll* a kar (`ReadValue`). Az ugrásnál azt kérdezzük, *most nyomták-e le* a gombot. A `WasPressedThisFrame` egyetlen képkockában igaz: abban, amelyikben a gomb lement. Ha helyette az `IsPressed` állna ott, a nyomva tartott gombra a hős minden képkockában újra ugrana.

**Miért kell a `_jumpRequested` mező?** A szabály nem változott: a bemenetet az `Update` olvassa, a fizikát a `FixedUpdate` mozgatja. Csakhogy a kettő nem felváltva fut. Gyors gépen két fizikai lépés között három-négy képkocka is eltelik, és a `WasPressedThisFrame` ezek közül csak egyben igaz. Ha a `FixedUpdate`-ben kérdeznénk meg, a lenyomások nagy részéről lemaradna: a gomb hol működne, hol nem. Ezért az `Update` feljegyzi a kérést egy `bool` mezőbe, a `FixedUpdate` pedig a következő fizikai lépésben végrehajtja, és letörli. A mozgásnál ugyanezt csinálta a `_moveInput`.

**Miért sebességet állítunk, és nem erőt adunk?** Sok régebbi anyagban ezt látod: `rb.AddForce(new Vector2(0, jumpForce));`. Az erő hozzáadódik ahhoz, amit a test éppen csinál: ha a hős éppen esik, kisebbet ugrik, ha emelkedik, nagyobbat. Mi egyszerűen kimondjuk, mennyi legyen a függőleges sebesség az elrugaszkodás pillanatában. Így minden ugrás egyforma, és a szám jelent is valamit: 13,7 unit/másodperc. (Hogy miért éppen ennyi, az a következő pontból derül ki.)

## 7.3 A gravitáció: Gravity Scale

Hogy milyen magasra visz egy ugrás, azt két szám dönti el: az elrugaszkodás sebessége (v) és a gravitáció (g). A fizikaóráról ismerős lehet:

- a csúcs magassága: **h = v² / (2 · g)**
- a levegőben töltött idő (sík talajon): **t = 2 · v / g**

A Unity gravitációja alapból 9,81 unit/s², mint a Földön. A mi hősünk viszont 1,7 unit magas, és egy képernyőnyi világban él: a földi gravitáció az ő léptékében holdbéli lebegés. Ezt láttad az előbb:

| Gravity Scale | g | magasság (v = 13,7) | idő a levegőben |
|---|---|---|---|
| 1 | 9,81 | kb. 9,6 unit (a kamera 9 unitot lát függőlegesen) | 2,8 s |
| 3 | 29,43 | kb. 3,2 unit | 0,93 s |

A **Gravity Scale** a Rigidbody 2D szorzója: megmondja, hányszoros gravitáció hat erre az egy testre.

1. Jelöld ki a `Player` objektumot, és a **Rigidbody 2D** componenten írd át a **Gravity Scale** értékét `3`-ra.
2. Play. Az ugrás most alig egy másodperc, és a hős a saját magasságának nem egészen kétszeresére jut fel.

A játék terve ezt a két számot rögzíti: 3,2 unit magas ugrás, 3-as Gravity Scale. A 13,7 ebből jön ki (a képletet megfordítva: v = √(2 · g · h)).

**Miért nem a sebességet csökkentettük?** Kipróbálhatod: 1-es Gravity Scale mellett 7,9-es sebesség is 3,2 unit magasra visz, csak éppen 1,6 másodperc alatt. A hős úgy ugrik, mintha víz alatt lenne. A platformjátékok szinte mind erősebb gravitációval dolgoznak a valóságosnál, mert a gyors, határozott ugrást lehet pontosan irányítani.

## 7.4 Csak a talajról: talajérzékelés

A hős még mindig tud a levegőben ugrani. A scriptnek tudnia kell, áll-e valamin. Az ötlet egyszerű: **a hős talpánál megnézzük, van-e ott talaj.** A fizikától meg lehet kérdezni, hogy egy adott téglalap alakú területre belelóg-e valamilyen collider; mi egy lapos téglalapot teszünk a hős talpához.

Új mezők:

```csharp
    [SerializeField] private Vector2 _groundCheckSize = new Vector2(0.6f, 0.1f);
    [SerializeField] private LayerMask _groundLayer;
```

```csharp
    private bool _isGrounded;
```

A `FixedUpdate` új tartalma:

```csharp
    private void FixedUpdate()
    {
        _isGrounded = Physics2D.OverlapBox(transform.position, _groundCheckSize, 0f, _groundLayer) != null;

        _rigidbody.linearVelocityX = _moveInput * _moveSpeed;

        if (_jumpRequested)
        {
            if (_isGrounded)
            {
                _rigidbody.linearVelocityY = _jumpVelocity;
            }

            _jumpRequested = false;
        }
    }
```

És egy új metódus az osztály végére:

```csharp
    private void OnDrawGizmosSelected()
    {
        Gizmos.color = Color.yellow;
        Gizmos.DrawWireCube(transform.position, _groundCheckSize);
    }
```

Mentsd el, és **még ne indítsd el**. Jelöld ki a `Player` objektumot: a **Player Movement** componenten két új mező jelent meg. A **Ground Layer** értéke *Nothing*. Nyisd le, és pipáld be a **Ground** sort.

<p class="figure"><img class="shot" src="img/ch07-ground-layer.png" alt="A Player Movement component az Inspectorban, a Ground Layer lenyitott listájával: Nothing, Everything, Default, TransparentFX, Ignore Raycast, Ground (kipipálva), Water, UI" width="300"></p>

(A képen a component már a fejezet végi formájában látszik, címsorokkal és a 7.6. pont mezőivel; nálad most három mező áll benne.)

Play: a hős a talajról ugrik, a levegőben nem.

**`Physics2D.OverlapBox`.** Négy dolgot kap: a téglalap közepét, a méretét, az elforgatását (0) és azt, hogy mely layereken keressen. Visszaadja az első collidert, amelyik belelóg a téglalapba, vagy `null`-t, ha nincs ilyen. Nekünk csak az kell, hogy van-e: ezért a `!= null`.

**Miért a `transform.position` a közepe?** A 4. fejezetben a sprite pivotját a talphoz tettük, a hős helye tehát a talpa közepe. A téglalap éppen ott ül, félig a talp fölött, félig alatta.

**Miért 0,6 széles?** A kapszula 0,7 unit széles. Ha a téglalap szélesebb lenne nála, a fal mellett állva vagy a fal mentén esve oldalról is belelógna a talaj, és a hős a falról is elrugaszkodhatna. A keskenyebb téglalap csak azt látja, ami tényleg a talpa alatt van.

**Mi az a `LayerMask`?** A 3. fejezetben a talajdarabok és a platformok a `Ground` layerre kerültek; akkor azt ígértem, hogy később lesz értelme. Most van: a `LayerMask` egy szűrő, amely megmondja, mely layerek érdekelnek. Enélkül a téglalap a hős **saját kapszuláját** is megtalálná, és a hős örökké „a talajon állna”. Az Inspectorban több sort is bepipálhatsz; ha a pályán később lesz például `Platform` layer is, az is ide kerül.

A leggyakoribb hiba ebben a fejezetben, hogy a **Ground Layer** *Nothing* marad. A script hibátlan, a Console üres, a hős mégsem ugrik, mert a szűrőn semmi nem megy át.

**Miért a `FixedUpdate` elején?** A testek a fizika lépéseiben mozdulnak el, két lépés között a válasz nem változhat. Elég lépésenként egyszer megkérdezni, és a lépés elején kérdezzük, hogy az ugrás már a friss választ lássa.

**A gizmo.** A **gizmo** a Scene nézet segédrajza: a játékban nem látszik, csak neked segít. Ilyen a kamera fehér kerete és a colliderek zöld körvonala is. Az `OnDrawGizmosSelected` metódust a Unity a szerkesztőben hívja meg, amikor az objektum ki van jelölve: mi sárga keretet rajzolunk oda, ahol a talajt keressük. Jelöld ki a `Player` objektumot, és nagyíts a lábára a Scene nézetben.

<p class="figure"><img class="shot" src="img/ch07-ground-check.jpg" alt="A varázsló a Scene nézetben, Play módban: körülötte a kapszula zöld körvonala, a talpánál lapos sárga téglalap" width="520"></p>

① a Capsule Collider 2D körvonala · ② a sárga keret: itt keresi a script a talajt; keskenyebb a kapszulánál, és félig belelóg a talajba

Amit nem látsz, azt nehéz beállítani. Ha egy script a világban „néz” valamit (távolságot, területet, irányt), rajzoltasd ki gizmóval.

## 7.5 Animáció: emelkedés és esés

A hős ugrás közben a helyben állás mozdulatát játssza. A 4. fejezetben két lapot is felszeleteltünk erre: `Jump` (felfelé, 2 képkocka) és `Fall` (lefelé, 2 képkocka).

### Két új clip

Az 5.3. pont lépései, kétszer:

1. A `Player` legyen kijelölve. Az Animation ablak clipválasztó listájában **Create New Clip…**, a neve `Player_Jump`. **Nézd meg, melyik mappában áll a mentési ablak:** nem mindig az előző clip mappáját kínálja fel. A helye az `Assets/_Project/Animations/Player`.
2. Húzd az idővonalra a `Jump` lap két sprite-ját (`Jump_0`, `Jump_1`), és a **Samples** legyen `10`.
3. Ugyanígy készítsd el a `Player_Fall` clipet a `Fall_0` és a `Fall_1` sprite-ból.

Az Animator ablakban megjelent két új szürke doboz. Mielőtt nyilakat húznál, **rendezd el a dobozokat**: az **Any State** kerüljön magasra, a `Player_Idle` fölé, alá balra a `Player_Jump`, jobbra a `Player_Fall` (a lenti ábrán látod). Így az átmenetek nyilai nem keresztezik egymást. Az állapotgépet te is olvasni fogod, hetek múlva is, és olvasni csak azt lehet, amiben a vonalak nem gabalyodnak össze. Tartsd meg ezt a szokást: valahányszor új állapot kerül a gráfba, előbb helyet keresel neki, és csak utána kötöd be.

### Két új paraméter

Az animációnak két dolgot kell tudnia: a talajon van-e a hős, és ha nincs, felfelé megy-e vagy lefelé.

4. Az Animator ablak **Parameters** fülén a **+** gombbal vegyél fel egy **Bool** paramétert `IsGrounded` néven, és egy **Float** paramétert `VelocityY` néven.

### Átmenetek az Any State dobozból

A levegőbe a hős állásból és futásból is kerülhet, és az emelkedésből az esésbe is át kell váltania. Ez dobozonként két-két nyíl lenne. Erre való az **Any State**: a belőle induló átmenet **bármelyik állapotból** megtörténhet.

5. Jobb gomb az **Any State** dobozon, **Make Transition**, majd kattints a `Player_Jump` dobozra.

A Console-ban azonnal megjelenik egy figyelmeztetés: *Asset 'Player': Transition 'AnyState -> Player_Jump' in state 'AnyState' doesn't have an Exit Time or any condition, transition will be ignored*. Ezt most nem lehet megelőzni: az Any State átmenetei eleve kilépési idő nélkül jönnek létre (egy „bármelyik állapotnak” nincs vége, amit meg lehetne várni), feltétele pedig még nincs. A Unity csak annyit mond, hogy az átmenet így soha nem történne meg. A következő lépés megoldja.

6. Kattints az új nyílra, és állítsd be az Inspectorban:

| Beállítás | Érték |
|---|---|
| **Conditions**: **+** | a felkínált `Speed` helyett válaszd az `IsGrounded` paramétert, mellette: **false** |
| **Conditions**: **+** még egyszer | `VelocityY`, **Greater**, `0.1` |
| **Settings > Transition Duration (s)** | `0` |
| **Settings > Can Transition To Self** | üres |

7. Húzz egy másik nyilat az **Any State** dobozból a `Player_Fall` dobozra. A beállításai ugyanezek, csak a második feltétel: `VelocityY`, **Less**, `-0.1`.
8. A Console-ban kattints a **Clear** gombra: a két figyelmeztetés a létrehozás pillanatáról szólt, és már nem igaz.

<p class="figure"><img class="shot" src="img/ch07-any-state.jpg" alt="Az Animator ablak négy állapottal; az Any State dobozból nyíl vezet a Player_Jump és a Player_Fall dobozhoz; az Inspectorban az AnyState -> Player_Jump átmenet beállításai" width="747"></p>

① a három paraméter · ② az **Any State** doboz · ③ a kijelölt átmenet (`AnyState -> Player_Jump`) · ④ **Has Exit Time** üres, **Transition Duration (s)**: 0 · ⑤ **Can Transition To Self** üres · ⑥ a két feltétel; több feltétel között **és** kapcsolat van

**Can Transition To Self.** Az Any State-be a célállapot is beletartozik. Ha a pipa bent marad, a `Player_Jump` állapotból is indul átmenet a `Player_Jump` állapotba, mégpedig minden képkockában, amíg a feltétel igaz: a clip folyton elölről kezdődne, és a hős az első képkockába fagyva emelkedne.

**Miért 0.1 és -0.1?** Az ugrás csúcsán a függőleges sebesség egy pillanatra nulla. A két határ között egyik feltétel sem igaz, a hős abban a mozdulatban marad, amelyikben volt: nem vibrál a két clip között.

### Vissza a talajra

9. Jobb gomb a `Player_Jump` dobozon, **Make Transition**, kattints a `Player_Idle` dobozra. Kattints a nyílra, és (az 5. fejezet sorrendjében) előbb a feltétel: `IsGrounded`, **true**; utána **Has Exit Time** üres, **Transition Duration (s)** `0`.
10. Ugyanez a `Player_Fall` dobozról a `Player_Idle` dobozra.

Ha a hős futva ér földet, a gép egy képkockára az állásba lép, onnan pedig a `Speed` miatt rögtön a futásba. Ezt nem lehet észrevenni.

### A script három sora

Az `Update` végén a `Speed` beállítása mellé kerül két társa:

```csharp
        _animator.SetFloat("Speed", Mathf.Abs(_rigidbody.linearVelocityX));
        _animator.SetBool("IsGrounded", _isGrounded);
        _animator.SetFloat("VelocityY", _rigidbody.linearVelocityY);
```

Play. Ugorj, és lépj le a talaj széléről is: a hős emelkedve az egyik, esve a másik mozdulatot játssza, földet érve megáll vagy fut tovább.

**Nézd meg lassítva.** Az ugrás gyors, a szemed nem tudja követni. Ugorj, és a levegőben nyomd meg a **Pause** gombot (**Ctrl+Shift+P**); a mellette álló **Step** gombbal képkockánként léptethetsz. Közben minden látszik egyszerre:

<p class="figure"><img class="shot" src="img/ch07-jump-paused.jpg" alt="A Unity szerkesztő megállított Play módban: a varázsló a levegőben, alatta a sárga keret; az Inspectorban a Sprite Jump_0; az Animator ablakban a Player_Jump állapot aktív" width="747"></p>

① a játék áll (Pause) · ② a hős a levegőben, emelkedő mozdulatban · ③ a sárga keret alatt nincs talaj · ④ a Sprite Renderer éppen a `Jump_0` képet mutatja · ⑤ `IsGrounded` üres, a `VelocityY` pozitív · ⑥ az állapotgép a `Player_Jump` állapotban van

## 7.6 A jó érzés: három apróság

Az ugrás működik, és ha most abbahagynánk, a legtöbb játékos annyit mondana rá: „valahogy nehézkes”. Az okát nem tudná megmondani. A következő három fogás szinte minden platformjátékban benne van; a játéktervezők az ilyesmit **game feel** néven emlegetik.

### Coyote time: még egy pillanat a perem után

A játékos a platform legszélén akar elugrani, mert onnan jut a legmesszebbre. Az esetek felében egy-két képkockával elkésik: a hős már lelépett, a gomb nem csinál semmit, a hős lezuhan, a játékos pedig úgy érzi, a játék csalt. A megoldás: a perem elhagyása után még egy tizedmásodpercig engedjük az ugrást. (A név a rajzfilmek prérifarkasáról jön, aki a szakadék fölött is fut még egy darabig, amíg le nem néz.)

Új mezők:

```csharp
    [SerializeField] private float _coyoteTime = 0.1f;
```

```csharp
    private float _coyoteTimer;
```

A `FixedUpdate`-ben, a talajérzékelés sora után:

```csharp
        if (_isGrounded)
        {
            _coyoteTimer = _coyoteTime;
        }
        else
        {
            _coyoteTimer -= Time.fixedDeltaTime;
        }
```

Az ugrás feltétele pedig az `_isGrounded` helyett:

```csharp
            if (_coyoteTimer > 0f)
            {
                _rigidbody.linearVelocityY = _jumpVelocity;
                _coyoteTimer = 0f;
            }
```

A `_coyoteTimer` egy **visszaszámláló**: amíg a hős a talajon áll, mindig feltöltjük; a levegőben fogy. Amíg nem fogyott el, ugorhat. Ugráskor lenullázzuk, különben az elrugaszkodás utáni tizedmásodpercben a levegőből még egyszer lehetne ugrani. Ezt a mintát (feltöltöm, fogyasztom, megnézem, van-e még) sokszor fogod használni: ilyen lesz a tűzgolyó töltési ideje és a sebzés utáni sérthetetlenség is.

### Jump buffer: egy pillanattal a földet érés előtt

A tükörképe: a játékos esés közben, egy hajszállal a földet érés **előtt** nyomja meg a gombot, mert rögtön tovább akar ugrani. A hős még a levegőben van, a kérés elvész. A megoldás: a gombnyomásra egy tizedmásodpercig emlékszünk.

A `_jumpRequested` mező helyére visszaszámláló kerül:

```csharp
    [SerializeField] private float _jumpBufferTime = 0.1f;
```

```csharp
    private float _jumpBufferTimer;
```

Az `Update`-ben a gombnyomás figyelése így változik:

```csharp
        if (_jumpAction.WasPressedThisFrame())
        {
            _jumpBufferTimer = _jumpBufferTime;
        }
        else
        {
            _jumpBufferTimer -= Time.deltaTime;
        }
```

A `FixedUpdate`-ben pedig az egész ugrás ennyi lesz:

```csharp
        if (_jumpBufferTimer > 0f && _coyoteTimer > 0f)
        {
            _rigidbody.linearVelocityY = _jumpVelocity;
            _jumpBufferTimer = 0f;
            _coyoteTimer = 0f;
        }
```

Olvasd ki hangosan: **ha nemrég kérték, és nemrég még talajon álltunk, ugrunk.** A két „nemrég” a két visszaszámláló. Az egyik az `Update`-ben fogy, ezért a `Time.deltaTime` (az előző képkocka óta eltelt idő) jár neki; a másik a `FixedUpdate`-ben, annak a `Time.fixedDeltaTime` (egy fizikai lépés hossza).

### Változó magasság: rövid gomb, kis ugrás

Eddig minden ugrás egyforma. A játékos viszont azt várja, hogy ha csak megérinti a gombot, a hős kicsit szökken, ha nyomva tartja, nagyot ugrik. A fogás: ha a játékos **emelkedés közben** elengedi a gombot, a függőleges sebességet megfelezzük.

```csharp
    [SerializeField] private float _jumpCutMultiplier = 0.5f;
```

```csharp
    private bool _jumpCutRequested;
```

Az `Update`-be, a gombnyomás figyelése után:

```csharp
        if (_jumpAction.WasReleasedThisFrame() && _rigidbody.linearVelocityY > 0f)
        {
            _jumpCutRequested = true;
        }
```

A `FixedUpdate` végére:

```csharp
        if (_jumpCutRequested)
        {
            if (_rigidbody.linearVelocityY > 0f)
            {
                _rigidbody.linearVelocityY *= _jumpCutMultiplier;
            }

            _jumpCutRequested = false;
        }
```

A `WasReleasedThisFrame` a `WasPressedThisFrame` párja: abban az egy képkockában igaz, amelyikben a gombot elengedték. A kérést megint az `Update` jegyzi fel, és a `FixedUpdate` hajtja végre. Ha a hős közben már lefelé tart, nem nyúlunk hozzá: az esést nem lassítjuk.

### Próbáld ki mind a hármat

Egy tizedmásodpercet kézzel nehéz eltalálni, ezért a próbához túlozz. A `Player` Inspectorában:

- Írd át a **Coyote Time** értékét `1`-re. Fuss le a talaj széléről, számolj magadban egy rövidet, és csak utána ugorj: a hős a levegőből rugaszkodik el.
- Írd át a **Jump Buffer Time** értékét `1`-re. Ugorj, és még a levegőben nyomd meg újra a gombot: a hős földet érve magától újra ugrik.
- Koppints röviden a gombra, aztán tartsd nyomva: az első kis szökkenés, a második teljes ugrás.

A végén mindkét érték legyen megint `0.1`. A tizedmásodperc körüli érték a szokásos: ennyit a játékos nem vesz észre, csak azt érzi, hogy a hős azt csinálja, amit ő akart.

### Rend az Inspectorban

A componenten most hét mező áll egymás alatt. Két attribútum segít rendet tartani:

```csharp
    [Header("Ugrás")]
    [Tooltip("Az elrugaszkodás függőleges sebessége unit/másodpercben.")]
    [SerializeField] private float _jumpVelocity = 13.7f;
```

A `[Header]` címsort tesz a mező fölé, a `[Tooltip]` szövege pedig akkor jelenik meg, ha az egeret a mező neve fölé viszed. Aki a játékot hangolja (lehet, hogy egy csapattársad, aki nem programoz), annak ez a súgó.

<p class="figure"><img class="shot" src="img/ch07-inspector.png" alt="A Player Movement component három címsorral: Futás (Move Speed 7), Ugrás (Jump Velocity 13.7, Coyote Time 0.1, Jump Buffer Time 0.1, Jump Cut Multiplier 0.5), Talajérzékelés (Ground Check Size 0.6 és 0.1, Ground Layer: Ground)" width="300"></p>

## 7.7 A teljes script, a prefab és a commit

```csharp
using UnityEngine;
using UnityEngine.InputSystem;

public class PlayerMovement : MonoBehaviour
{
    [Header("Futás")]
    [SerializeField] private float _moveSpeed = 7f;

    [Header("Ugrás")]
    [SerializeField] private float _jumpVelocity = 13.7f;
    [SerializeField] private float _coyoteTime = 0.1f;
    [SerializeField] private float _jumpBufferTime = 0.1f;
    [SerializeField] private float _jumpCutMultiplier = 0.5f;

    [Header("Talajérzékelés")]
    [SerializeField] private Vector2 _groundCheckSize = new Vector2(0.6f, 0.1f);
    [SerializeField] private LayerMask _groundLayer;

    private Rigidbody2D _rigidbody;
    private SpriteRenderer _spriteRenderer;
    private Animator _animator;
    private InputAction _moveAction;
    private InputAction _jumpAction;

    private float _moveInput;
    private bool _isGrounded;
    private float _coyoteTimer;
    private float _jumpBufferTimer;
    private bool _jumpCutRequested;

    private void Awake()
    {
        _rigidbody = GetComponent<Rigidbody2D>();
        _spriteRenderer = GetComponent<SpriteRenderer>();
        _animator = GetComponent<Animator>();
        _moveAction = InputSystem.actions.FindAction("Move");
        _jumpAction = InputSystem.actions.FindAction("Jump");
    }

    private void Update()
    {
        float x = _moveAction.ReadValue<Vector2>().x;

        if (Mathf.Abs(x) < 0.2f)
        {
            _moveInput = 0f;
        }
        else
        {
            _moveInput = Mathf.Sign(x);
        }

        if (_jumpAction.WasPressedThisFrame())
        {
            _jumpBufferTimer = _jumpBufferTime;
        }
        else
        {
            _jumpBufferTimer -= Time.deltaTime;
        }

        if (_jumpAction.WasReleasedThisFrame() && _rigidbody.linearVelocityY > 0f)
        {
            _jumpCutRequested = true;
        }

        if (_moveInput > 0f)
        {
            _spriteRenderer.flipX = false;
        }
        else if (_moveInput < 0f)
        {
            _spriteRenderer.flipX = true;
        }

        _animator.SetFloat("Speed", Mathf.Abs(_rigidbody.linearVelocityX));
        _animator.SetBool("IsGrounded", _isGrounded);
        _animator.SetFloat("VelocityY", _rigidbody.linearVelocityY);
    }

    private void FixedUpdate()
    {
        _isGrounded = Physics2D.OverlapBox(transform.position, _groundCheckSize, 0f, _groundLayer) != null;

        if (_isGrounded)
        {
            _coyoteTimer = _coyoteTime;
        }
        else
        {
            _coyoteTimer -= Time.fixedDeltaTime;
        }

        _rigidbody.linearVelocityX = _moveInput * _moveSpeed;

        if (_jumpBufferTimer > 0f && _coyoteTimer > 0f)
        {
            _rigidbody.linearVelocityY = _jumpVelocity;
            _jumpBufferTimer = 0f;
            _coyoteTimer = 0f;
        }

        if (_jumpCutRequested)
        {
            if (_rigidbody.linearVelocityY > 0f)
            {
                _rigidbody.linearVelocityY *= _jumpCutMultiplier;
            }

            _jumpCutRequested = false;
        }
    }

    private void OnDrawGizmosSelected()
    {
        Gizmos.color = Color.yellow;
        Gizmos.DrawWireCube(transform.position, _groundCheckSize);
    }
}
```

A mintaprojektben ugyanez a script magyarázó megjegyzésekkel és minden mezőn `[Tooltip]` szöveggel szerepel.

**A prefab.** A Gravity Scale és a Ground Layer megint csak a jelenetben álló példányon van beállítva.

1. Jelöld ki a `Player` objektumot, és nyisd le az **Overrides** listát. Két sor van benne: **Rigidbody 2D** (a Gravity Scale miatt) és **Player Movement (Script)** (a Ground Layer miatt).
2. Kattints az **Apply All** gombra.

<p class="figure"><img class="shot" src="img/ch07-overrides.png" alt="Az Inspector teteje a lenyitott Overrides listával: Player, alatta Rigidbody 2D és Player Movement (Script), Revert All és Apply All gomb" width="300"></p>

Itt nincs zöld plusz: a két component a prefabban is megvan, csak egy-egy értékük tér el.

Nézz rá a Console-ra (üresnek kell lennie), mentsd a scene-t, és commitolj:

```
git add .
git commit -m "Chapter 7: jump with ground check, coyote time, jump buffer, jump and fall animation"
git push
```

## Próbáld ki

A feladatokban a `Player` példány mezőit írod át, majd vissza. Ha egy mezőt visszaírsz az eredeti értékére, a neve előtt kék csík marad: a példány megjegyezte, hogy ez az érték az övé, hiába egyezik a prefabéval. Baj nincs belőle, de ha a prefabban később átírod ezt az értéket, a példány nem követi. Ezért a kísérletezés végén nyisd le az **Overrides** listát, és kattints a **Revert All** gombra; utána a listában ez áll: *No overrides*.

1. **Számolj, aztán mérj.** Mekkora ugrást ad a 7.3. pont képlete, ha a **Jump Velocity** 10? És ha 17? Írd át, és nézd meg a pályán: melyik platformra jutsz fel az egyikkel, és melyikre nem? A végén legyen megint 13.7.
2. **Ugyanakkora ugrás, más gravitáció.** Legyen a Gravity Scale 6. Számold ki, mekkora sebesség kell ugyanehhez a 3,2 unit magas ugráshoz, és próbáld ki. Milyen érzés? És 1-es Gravity Scale mellett 7,9-cel? Állítsd vissza 3-ra és 13.7-re.
3. **A szűrő nélkül.** Állítsd a **Ground Layer** értékét *Everything*-re, ugorj, és a levegőben nyomd meg újra a gombot. Mi történik, és milyen mozdulatot játszik közben a hős? Miért? (Segítség: mit talál meg a sárga keret, amikor a hős a levegőben van?) Állítsd vissza: csak a **Ground** legyen bepipálva.
4. **Szélesebb keret.** Írd át a **Ground Check Size** X értékét 1.2-re, és nézd meg a sárga keretet. Menj a hőssel egy fal mellé (például ugorj le az első szakadékba), és próbálj ugrani. Mit tapasztalsz? Állítsd vissza 0.6-ra.
5. **Írasd ki.** Tedd a `FixedUpdate`-be, a talajérzékelés sora után ideiglenesen: `Debug.Log(_isGrounded);`, és a Console-ban kapcsold be a **Collapse** gombot. Ugorj egyet úgy, hogy a gombot nyomva tartod. Hányszor volt `False` az érték? Mennyi idő ez, ha egy fizikai lépés 0,02 másodperc? Egyezik a 7.3. pont táblázatával? Töröld ki a sort.
6. **Dupla ugrás (nehezebb).** Vegyél fel egy `_airJumpsLeft` egész mezőt. A talajon mindig legyen 1; ha a hős a levegőben van, a coyote time lejárt, a játékos ugrást kér, és a számláló nagyobb nullánál, ugorjon, a számláló pedig csökkenjen eggyel. Illik ez a mi játékunkhoz? Ha kipróbáltad, vedd ki (a 18. fejezetben a képességek között még visszatérhet).

## Ellenőrizd

| | |
|---|---|
| ☐ | A hős a Space-re (gamepaden az alsó gombra) ugrik, és csak a talajról. |
| ☐ | A `Player` Rigidbody 2D componentjén a **Gravity Scale** 3, a prefabban is. |
| ☐ | A **Ground Layer** mezőben a **Ground** áll, a prefabban is. |
| ☐ | Kijelölt `Player` mellett a Scene nézetben látszik a sárga keret a hős talpánál. |
| ☐ | Emelkedve a `Player_Jump`, esve a `Player_Fall` clip megy; a peremről lelépve is az esés. |
| ☐ | Rövid gombnyomásra kisebb az ugrás, mint hosszúra. |
| ☐ | A **Coyote Time** és a **Jump Buffer Time** is 0.1. |
| ☐ | A Console üres: nincs benne se hiba, se figyelmeztetés. |
| ☐ | El tudod mondani, miért az `Update` figyeli a gombot, és miért a `FixedUpdate` ugrik. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A hős nem ugrik, és álltában is az esés mozdulatát játssza | a **Ground Layer** *Nothing* maradt | `Player`: Player Movement, **Ground Layer**: Ground |
| A hős nem ugrik, hiba nincs | a talajdarabok nem a `Ground` layeren vannak, vagy a Game nézet nincs fókuszban | jelöld ki a `Ground_A` objektumot, és nézd meg a **Layer** mezőt (3. fejezet); kattints a Game nézetbe |
| A hős a levegőben is ugrik, és közben áll | a **Ground Layer** *Everything* vagy *Default*: a keret a hős saját kapszuláját találja meg | csak a **Ground** legyen bepipálva |
| A hős a falról is el tud rugaszkodni | a **Ground Check Size** X értéke nagyobb a kapszula szélességénél | X: 0.6 |
| `NullReferenceException` az `Update`-ben az ugrás soránál | elírtad az akció nevét, vagy kimaradt a `FindAction("Jump")` sor az `Awake`-ből | a név `"Jump"` |
| A gomb hol működik, hol nem | a `WasPressedThisFrame` a `FixedUpdate`-be került | a gombot az `Update` figyeli (7.2. pont) |
| A nyomva tartott gombra a hős folyton ugrál | `IsPressed` áll a `WasPressedThisFrame` helyén | `WasPressedThisFrame` |
| A hős lassan, lebegve ugrik, és kirepül a képből | a **Gravity Scale** 1 maradt | Rigidbody 2D: Gravity Scale 3 |
| A hős alig emelkedik fel | a script minden lépésben nullázza a függőleges sebességet, vagy a **Jump Velocity** túl kicsi | a `FixedUpdate` csak a `linearVelocityX` értékét írja; Jump Velocity: 13.7 |
| A hős a levegőben az első képkockába fagy | az Any State átmeneten bent maradt a **Can Transition To Self** pipa | vedd ki mindkét Any State átmenetnél |
| A levegőben is az állás vagy a futás megy | hiányzik a két `Set…` sor, vagy elírtad a paraméter nevét | Console: *Parameter '…' does not exist.*; a nevek: `IsGrounded`, `VelocityY` |
| A hős földet érve a levegős mozdulatban marad | hiányzik a visszavezető átmenet, vagy a feltétele nem `IsGrounded` **true** | 7.5. pont, 9–10. lépés |
| A mozdulat késve vált | egy átmeneten bent maradt a **Has Exit Time**, vagy a **Transition Duration** nem 0 | nézd végig mind a négy új átmenetet |
| Sárga figyelmeztetés: *doesn't have an Exit Time or any condition* | az átmenet létrehozásakor keletkezett, vagy egy átmenetnek tényleg nincs feltétele | add meg a feltételeket, majd a Console-ban **Clear**; ha Play után visszajön, keresd meg a feltétel nélküli nyilat |
| Nem látszik a sárga keret | a `Player` nincs kijelölve, vagy a Scene nézet **Gizmos** gombja ki van kapcsolva | jelöld ki a `Player` objektumot; a Scene nézet eszköztárának jobb szélén kapcsold be a gizmókat |
| Az új clip nincs az `Animations/Player` mappában | a mentési ablak másik mappát kínált fel | a Project ablakban húzd át a clipet a helyére (a Unity a hivatkozásokat megtartja) |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.7` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.7).

---

# 8. fejezet: Tűzgolyó

A fejezet végére a varázsló lő: gombnyomásra tűzgolyó indul arra, amerre néz, csóvát húz maga után, és ami törhető, azt szétlövi egy lobbanás kíséretében. Ez az első olyan objektum a játékban, amely nincs ott a jelenetben, amikor a játék elindul: a kód hozza létre, és a kód is szünteti meg.

**Új fogalmak:** Input Actions Editor, saját akció és kötés (binding), Layer Collision Matrix, Kinematic test, trigger, `OnTriggerEnter2D`, `Instantiate` és `Destroy` a gyakorlatban, `transform.right`, `Quaternion`, cooldown, Particle System (részecskerendszer), burst, prefab szerkesztő mód gyerekobjektummal, saját tag.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.7` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.7). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.7 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 8.1 Miből áll egy lövés?

| # | Mi kell hozzá | Hol oldjuk meg |
|---|---|---|
| 1 | egy gomb, amely a lövést kéri | 8.2 |
| 2 | szabály arról, hogy a lövedék mivel ütközhet | 8.3 |
| 3 | egy lövedék, amely repül, és egy idő után eltűnik | 8.4 |
| 4 | a lövedék eltalál valamit | 8.5 |
| 5 | látvány: csóva és lobbanás | 8.6, 8.7 |
| 6 | a hős, aki a megfelelő irányba, a megfelelő ütemben lő | 8.8 |

A sorrend megint olyan, hogy minden lépés után ki tudd próbálni, amit csináltál. A lövedék előbb magától repül a jelenetben, és csak a végén kerül a hős kezébe.

## 8.2 Saját akció: Cast

A 2. fejezetben láttad, hogy a script nem billentyűt kérdez, hanem **akciót**: a `Move` és a `Jump` készen várt a projekt akciókészletében. Van ott egy `Attack` is (bal egérgomb, Enter), de azt meghagyjuk a közelharcnak (12. fejezet). A varázslatnak saját akciót veszünk fel, `Cast` néven, három kötéssel:

| Eszköz | Gomb |
|---|---|
| billentyűzet | **K** (a bal kéz a WASD-n marad, a jobb lő) |
| egér | jobb gomb |
| gamepad | a jobb oldali gomb (Xbox: B, PlayStation: kör) |

1. A Project ablakban nyisd meg az `Assets/Settings` mappát, és kattints duplán az `InputSystem_Actions` eszközre. Megnyílik az **Input Actions Editor** ablak. Három oszlopa van: balra az **Action Maps** (akciócsoportok: `Player`, `UI`), középen a kijelölt csoport akciói (**Actions**), jobbra annak a tulajdonságai, amit éppen kijelöltél.
2. Az **Action Maps** oszlopban a `Player` legyen kijelölve.
3. Az **Actions** oszlop fejlécének jobb szélén kattints a **+** gombra. A lista végén új akció jelenik meg: a neve legyen `Cast`.
4. Jelöld ki a `Cast` sort. Jobbra, az **Action Properties** alatt az **Action Type** értéke `Button`: ez kell nekünk (a gombnak két állása van, nem tengelye, mint a `Move` akciónak).
5. A `Cast` alatt egy kötés áll, egyelőre üresen. Jelöld ki. Jobbra megjelent a **Binding Properties**, benne a **Path** lista: ez mondja meg, melyik gombról van szó. Nyisd le, kattints a **Listen** gombra, nyomd meg a **K** billentyűt, és a megjelenő találatok közül válaszd a `K [Keyboard]` sort. (A **Listen** mellett kereső is van, alatta pedig eszközönként végig is böngészheted a gombokat: Gamepad, Joystick, Keyboard, Mouse …)
6. A **Use in control scheme** alatt pipáld be a **Keyboard&Mouse** sort. A control scheme azt mondja meg, melyik eszközcsoporthoz tartozik a kötés; a készlet többi kötése is be van sorolva.
7. A `Cast` sorának jobb szélén kattints a **+** gombra, és válaszd az **Add Binding** pontot. Az új kötés **Path** értéke: **Mouse > Right Button**, a control scheme megint **Keyboard&Mouse**.
8. Még egy **Add Binding**: **Gamepad > Button East**, a control scheme **Gamepad**.
9. Az ablak jobb felső sarkában kattints a **Save Asset** gombra. Amíg nem mentettél, az ablak címe mögött csillag áll.

<p class="figure"><img class="shot" src="img/ch08-input-actions.jpg" alt="Az Input Actions Editor ablak: a Player action map, az akciók listájának végén a Cast három kötéssel, jobbra a Binding Properties a Path mezővel" width="747"></p>

① a `Player` action map ② az új `Cast` akció ③ a kijelölt kötés ④ **Path**: melyik gomb ⑤ melyik control scheme része ⑥ **Save Asset**

Csukd be az ablakot. A script a nevével éri majd el az akciót: `InputSystem.actions.FindAction("Cast")`. Ha a név itt és a kódban nem egyezik betűre, a `FindAction` nem talál semmit.

> **Miért nem írjuk be egyszerűen a kódba, hogy „ha a K le van nyomva”?** Mert akkor a gamepadhez, az egérhez és minden későbbi változtatáshoz a kódot kellene átírni. Így a script csak annyit tud, hogy „a játékos varázsolni akar”; hogy ezt melyik gombbal kéri, az adat, és ebben az ablakban bármikor átírható.

## 8.3 Ki kivel ütközik? Layerek és a Layer Collision Matrix

A tűzgolyó a hős keze elől indul. Mi történik, ha indulás közben hozzáér a hőshöz? A lövedék úgy érzékeli, hogy eltalált valamit, és azonnal ellobban a varázsló kezében. A mostani méretekkel ez éppen nem fordul elő (a golyó negyed unitra a hős collidere előtt jön létre), de a játék nem maradhat ilyen szerencsén: ki kell mondani, hogy **a hős támadása a hőssel soha nem ütközik**. Ugyanígy két tűzgolyónak sincs dolga egymással.

Erre való a **layer**. A 3. fejezetben a talaj a `Ground` layerre került, a 7. fejezetben ezzel szűrtük a talajérzékelést. A layer másik haszna, hogy a fizikának layerpáronként megmondhatod: ütközzenek-e.

1. Jelöld ki a `Player` objektumot, nyisd le az Inspector tetején a **Layer** listát, és válaszd az **Add Layer…** pontot.
2. A **User Layer 6** sorba írd be: `Player`, a **User Layer 7** sorba: `PlayerAttack`.
3. Jelöld ki újra a `Player` objektumot, és a **Layer** listából válaszd a `Player` layert.
4. **Edit > Project Settings > Physics 2D**, azon belül a **Layer Collision Matrix** fül.

Egy háromszög alakú táblázatot látsz: minden layerpárhoz egy jelölőnégyzet tartozik. A sorok és az oszlopok ugyanazok a layerek, csak az oszlopok fordított sorrendben; ha a nyilat egy négyzet fölé viszed, kiírja a két layer nevét (például *Player/PlayerAttack*). Alapból minden be van pipálva: minden mindennel ütközik.

5. Vedd ki a pipát a **Player** sor és a **PlayerAttack** oszlop találkozásánál.
6. Vedd ki a **PlayerAttack** sor és a **PlayerAttack** oszlop találkozásánál is.

<p class="figure"><img class="shot" src="img/ch08-collision-matrix.png" alt="A Layer Collision Matrix: a Player és a PlayerAttack sor első négyzete üres, a többi be van pipálva" width="400"></p>

① Player és PlayerAttack: nem ütközik ② PlayerAttack és PlayerAttack: nem ütközik

Csukd be az ablakot. A hős már a `Player` layeren van; a tűzgolyó a következő pontban kerül a `PlayerAttack` layerre.

> **Ne keverd össze a layert a sorting layerrel.** A *sorting layer* (2. fejezet) a rajzolás sorrendjéről dönt: mi takar mit. A *layer* a fizikának és a kódnak szól: mi mivel ütközik, mit keres egy lekérdezés. A kettőnek semmi köze egymáshoz, csak a nevük hasonlít.

## 8.4 A lövedék: repül, aztán eltűnik

A játékban a tűzgolyó egy narancssárga korong lesz, a Unity beépített kör sprite-jából. Előbb a jelenetben rakjuk össze, ahogy a talajt is.

1. **GameObject > 2D Object > Sprites > Circle.** A neve legyen `Firebolt`.
2. Transform: **Position** (-4, -1.5, 0), **Scale** (0.4, 0.4, 1).
3. Sprite Renderer: a **Color** mezőre kattintva a **Hexadecimal** mezőbe írd be: `FF8A1E`; a **Sorting Layer** legyen `Effects`. (Amíg `Default`, a korong az erdő mögött van, nem látod.)
4. Az Inspector tetején a **Layer** legyen `PlayerAttack`.
5. **Add Component > Rigidbody 2D**, és a **Body Type** legyen **Kinematic**.
6. **Add Component > Circle Collider 2D**, és pipáld be az **Is Trigger** négyzetet.

Két új beállítás került ide, mindkettő megér egy bekezdést.

**Body Type: Kinematic.** A hős teste *Dynamic*: a fizika mozgatja, hat rá a gravitáció, a falnak ütközve megáll. A tűzgolyónak ebből semmi nem kell: nem esik, nem pattan, nem lehet eltolni. A **Kinematic** testet a fizika csak úgy mozgatja, ahogy a script előírja: ha sebességet adsz neki, azzal megy egyenesen, amíg mást nem mondasz. Nézd meg az Inspectort: a Mass, a Gravity Scale és a többi olyan sor, amelynek csak a Dynamic testnél van értelme, eltűnt.

| Body Type | Ki mozgatja? | Mire való? |
|---|---|---|
| Dynamic | a fizika: erők, gravitáció, ütközések | hős, láda, labda |
| Kinematic | a script (sebesség vagy pozíció megadásával) | lövedék, mozgó platform, lift |
| Static | senki | talaj, fal |

(A talajdarabokon nincs is Rigidbody 2D: az a collider, amelyhez nem tartozik test, magától Static.)

**Is Trigger.** A közönséges collider *akadály*: ami nekimegy, megáll rajta. A trigger collider *érzékelő*: semmit nem állít meg, mindenen átmegy, de a fizika szól a scriptnek, amikor egy másik collider belelóg. A tűzgolyónak pontosan ez kell: nem akar megállni a ládán, csak tudni akarja, hogy elérte.

Most a script. Hozd létre a `Scripts` mappában (**Create > MonoBehaviour Script**), a neve `Firebolt`:

```csharp
using UnityEngine;

public class Firebolt : MonoBehaviour
{
    [SerializeField] private float _speed = 14f;
    [SerializeField] private float _lifetime = 2f;

    private void Start()
    {
        Rigidbody2D body = GetComponent<Rigidbody2D>();
        body.linearVelocity = transform.right * _speed;

        Destroy(gameObject, _lifetime);
    }
}
```

Mentsd el, tedd rá a `Firebolt` objektumra (**Add Component**, a listában *Firebolt* néven találod), és indítsd el a játékot. A korong elindul jobbra, kirepül a képből, és két másodperc múlva a Hierarchyből is eltűnik a `Firebolt` sor. Állítsd le: a korong visszakerült a helyére, hiszen ami Play módban történik, az nem marad meg.

**`transform.right`.** Minden GameObjectnek van saját jobb iránya: az, amerre a Scene nézetben a piros nyila mutat. Amíg az objektum nincs elforgatva, ez megegyezik a világ jobb irányával: (1, 0, 0). Ha 180 fokkal elfordítod, balra mutat. A tűzgolyó tehát nem „jobbra” repül, hanem **arra, amerre néz**. Ezt használjuk ki a 8.8. pontban: a hősnek nem kell megmondania a lövedéknek, merre menjen; elég, ha a megfelelő irányba fordítva hozza létre.

**A sebességet egyszer állítjuk be.** A hős sebességét a `FixedUpdate` minden lépésben újraírta, mert a játékos bármikor irányt válthat. A tűzgolyóval nincs ilyen gond, és a Kinematic testet semmi nem lassítja: amit a `Start` beállít, azzal megy a végéig. Ezért a `Rigidbody2D` hivatkozása itt nem mező, csak helyi változó: egyetlenegyszer kell.

**`Destroy(gameObject, _lifetime)`.** A második paraméter késleltetés másodpercben. Erre azért van szükség, mert a lövés nem mindig talál: célt tévesztett lövedékből tíz perc játék után több száz repülne a végtelenbe, és a gép mindet számolná. Amit a kód létrehoz, annak a megszüntetéséről is a kódnak kell gondoskodnia.

> **Vigyázz:** `Destroy(gameObject)`, nem `Destroy(this)`. A `this` a script componentet jelenti: az utóbbi csak a `Firebolt` componentet venné le, a korong ott maradna, és repülne tovább.

## 8.5 A találat: trigger, tag, láda

Kell valami, amit el lehet találni. A pályára ládák kerülnek, amelyeket a tűzgolyó szétlő; a képük egyelőre egy barna négyzet (a végleges kép a csempés pályával együtt érkezik, a 17. fejezetben).

1. **GameObject > 2D Object > Sprites > Square.** A neve `Crate`; a Hierarchyben húzd a `Level` objektumra, hogy a gyereke legyen.
2. Transform: **Position** (0, -2, 0).
3. Sprite Renderer: **Color** `8B5A2B`, **Sorting Layer** `World`.
4. **Add Component > Box Collider 2D.** (Ez nem trigger: a láda akadály, a hős nem megy át rajta.)
5. Az Inspector tetején nyisd le a **Tag** listát: **Add Tag…** A **Tags** rész **+** gombjával vegyél fel egy új taget `Breakable` néven.
6. Jelöld ki újra a `Crate` objektumot, és a **Tag** listából válaszd a `Breakable` értéket.
7. Húzd a `Crate` objektumot a Hierarchyből a `Prefabs` mappába.

A tagről a 4. fejezetben volt szó: szöveges címke, amelyre a kód rákérdezhet. A `Player` tag készen várt; a `Breakable` az első, amelyet mi vettünk fel. A tűzgolyó ezzel dönti el, hogy amit eltalált, az törhető-e.

A `Firebolt` scriptbe új metódus kerül, a `Start` alá:

```csharp
    private void OnTriggerEnter2D(Collider2D other)
    {
        if (other.CompareTag("Breakable"))
        {
            Destroy(other.gameObject);
        }

        Destroy(gameObject);
    }
```

Play. A korong elindul, eléri a ládát, és mindkettő eltűnik. Állítsd le, és húzd a `Firebolt` objektumot a Scene nézetben a láda fölé, magasabbra (Y: 0), majd indítsd el újra: most elrepül a láda fölött, és a két másodperc végén tűnik el. Tedd vissza (Y: -1.5).

**`OnTriggerEnter2D`.** Üzenetmetódus, mint a `Start` vagy az `Update`: nem te hívod, hanem a motor, abban a pillanatban, amikor egy másik collider belép a triggerbe. A paramétere (`other`) a másik collider; rajta keresztül eléred a GameObjectjét (`other.gameObject`) és a tagjét is.

A metódus négy feltétellel fut le. Ha a lövedék átmegy valamin, és nem történik semmi, ezt a négyet nézd végig:

| # | Feltétel | Nálunk |
|---|---|---|
| 1 | a két collider közül legalább az egyik trigger | a tűzgolyóé az |
| 2 | a két objektum közül legalább az egyiken van Rigidbody 2D | a tűzgolyón van (Kinematic) |
| 3 | a két layer párja be van pipálva a Layer Collision Matrixban | PlayerAttack és Default: igen |
| 4 | a metódus neve és paramétere betűre pontos | `OnTriggerEnter2D(Collider2D other)` |

A 4. pontra a 0. fejezet is figyelmeztetett: ha `OnTriggerEnter2d`-t írsz, a program lefordul, hibaüzenet nincs, csak éppen soha nem történik semmi.

**`CompareTag`.** Ugyanazt adja, mint az `other.tag == "Breakable"`, de gyorsabb, és ha olyan taget írsz be, amely a projektben nem létezik, hibát jelez a Console-ban (az `==` szó nélkül hamisat adna). Tag összehasonlítására mindig ezt használd.

**A lövedék mindentől megszűnik, a láda csak attól, ha törhető.** A feltétel csak az `other` megszüntetésére vonatkozik; a `Destroy(gameObject)` sor mindenképp lefut. Így a tűzgolyó a talajon és a platformon is elhal, de azokat nem viszi magával.

A lövedék kész, legyen belőle prefab:

8. Húzd a `Firebolt` objektumot a Hierarchyből a `Prefabs` mappába.
9. A jelenetben álló példányt töröld (kijelölés, **Delete**). A tűzgolyókat ezentúl a hős hozza létre.

## 8.6 Csóva: az első részecskerendszer

A repülő korong még elég élettelen. A tűz, a füst, a szikra, a por olyan látvány, amelyet nem lehet képkockánként megrajzolni: sok apró, rövid életű darabból áll. Erre való a **Particle System** (részecskerendszer): egy component, amely másodpercenként megadott számú **részecskét** bocsát ki. Minden részecske egy kis kép; megszületik, él egy ideig, közben mozoghat, zsugorodhat, színt válthat, aztán eltűnik. Neked csak a szabályokat kell megadnod.

A csóva a tűzgolyó része, ezért a prefabon belül, a korong gyerekeként készül el.

1. A Project ablakban kattints duplán a `Firebolt` prefabra. Megnyílt a **prefab szerkesztő mód**: a Hierarchyben csak a prefab látszik, a Scene nézet tetején a **Scenes | Firebolt** útvonal áll.
2. Jelöld ki a `Firebolt` sort, majd **GameObject > Visual Effects > Particle System**. Az új objektum a `Firebolt` gyereke lett (ha mégsem, húzd rá). A neve legyen `Trail`. A Scene nézetben rögtön dolgozni kezd: fehér négyzeteket szór, ez az alapbeállítás.
3. A Transformján a **Position** és a **Rotation** is legyen (0, 0, 0). (Az új Particle System X tengely körül -90 fokkal elforgatva jön létre: ez a 3D-s világban hasznos, nekünk nem kell.)

A Particle System beállításai az Inspectorban **modulokra** oszlanak: legfelül a fő modul áll (a neve a GameObject neve: *Trail*), alatta a többi, mindegyik a saját fejlécével és pipájával. Egy modult a fejlécére kattintva nyitsz le.

4. Állítsd be:

| Modul | Beállítás | Érték | Mit jelent? |
|---|---|---|---|
| fő modul | Start Lifetime | 0.3 | egy részecske ennyi másodpercig él |
| | Start Speed | 0 | a részecske ott marad, ahol megszületett |
| | Start Size | 0.3 | a mérete unitban |
| | Start Color | `FFC14D` | világosabb sárga, mint a korong |
| | Simulation Space | World | a részecske a világban marad, nem megy a koronggal |
| Emission | Rate over Time | 40 | másodpercenként ennyi részecske születik |
| Shape | (vedd ki a modul pipáját) | | a részecskék egy pontban születnek, a korong közepén |
| Size over Lifetime | (pipáld be a modult) | csökkenő görbe | a részecske az élete végére elfogy |
| Renderer | Sorting Layer ID | Effects | különben az erdő mögött lenne |
| | Order in Layer | -1 | a korong mögé rajzolódik |

A **Size over Lifetime** görbéjéhez kattints a modul **Size** mezőjére: az Inspector alján megjelenik a **Particle System Curves** panel, alatta néhány kész görbe. Az alapérték emelkedő (a részecske nő); válaszd azt, amelyik balról jobbra egyenesen lejt.

**Miért Simulation Space: World?** Az alapérték *Local*: a részecskék a rendszerrel együtt mozognak. Egy fáklya lángjánál ez jó; a csóvánál azt jelentené, hogy a részecskék együtt repülnek a koronggal, vagyis nincs csóva. *World* módban a megszületett részecske már a világé: a korong továbbmegy, ő marad.

**Miért négyzet a részecske?** Mert nincs képe: a részecskék anyaga (*Sprite-Lit-Default*) kép nélkül egy egyszínű négyzetet rajzol. Pixel art játékban ez éppen jól néz ki, meghagyjuk.

<p class="figure"><img class="shot" src="img/ch08-trail.jpg" alt="Prefab szerkesztő mód: a Hierarchyben a Firebolt és a Trail gyereke, a Scene nézetben a narancssárga korong, mellette a Particles panel, az Inspectorban a Particle System fő modulja" width="747"></p>

① a prefab szerkesztő mód fejléce ② a `Trail` a `Firebolt` gyereke ③ a korong, rajta a részecskék (a nagy kör csak a rendszer határa) ④ a **Particles** panel: itt állíthatod meg és indíthatod újra az előnézetet ⑤ a Particle System moduljai

A prefab szerkesztő módban a korong áll, ezért a csóvából most csak egy lüktető folt látszik a közepén: minden részecske ugyanott születik, és ott is fogy el. A játékban a korong másodpercenként 14 unitot tesz meg, a részecskék pedig ott maradnak, ahol megszülettek: ebből lesz a csóva.

5. Lépj ki a prefab szerkesztő módból: a Hierarchy fejlécében a **<** nyíl, vagy a Scene nézet tetején a **Scenes** felirat. (Az **Auto Save** be van kapcsolva, a prefab mentve van.)

## 8.7 Lobbanás a találat helyén

A második részecskerendszer egyetlen pillanatig dolgozik: a találat helyén szétszór harminc részecskét, és megszünteti önmagát. Ez önálló prefab lesz, mert a tűzgolyó a találat pillanatában megszűnik, és vele együtt minden gyereke is: a lobbanásnak tovább kell élnie nála.

1. **GameObject > Visual Effects > Particle System**, a neve `FireboltExplosion`. Transform: **Position** (-4, -1, 0), **Rotation** (0, 0, 0).
2. Állítsd be:

| Modul | Beállítás | Érték | Mit jelent? |
|---|---|---|---|
| fő modul | Duration | 0.5 | a rendszer ennyi ideig működik |
| | Looping | (vedd ki a pipát) | egyszer játszik, nem ismétel |
| | Start Lifetime | 0.4 | |
| | Start Speed | 4 | a részecskék ekkora sebességgel indulnak szét |
| | Start Size | 0.25 | |
| | Start Color | `FFC14D` | |
| | Stop Action | Destroy | ha végzett, a GameObject megszűnik |
| Emission | Rate over Time | 0 | folyamatosan semmi nem születik |
| | Bursts | a **+** gombbal egy sor: Time 0, Count 30 | a 0. pillanatban egyszerre harminc |
| Shape | Shape | Circle | a részecskék egy kör mentén, kifelé indulnak |
| | Radius | 0.1 | |
| Size over Lifetime | (pipáld be) | csökkenő görbe | |
| Renderer | Sorting Layer ID | Effects | |

A Scene nézet **Particles** paneljén a **Restart** gombbal újra meg újra lejátszhatod: a részecskék gyűrű alakban szétfutnak, és elfogynak.

**Burst.** A csóva folyamatosan termelte a részecskéket (*Rate over Time*); a robbanás egyszerre adja ki mindet. A **burst** ezt jelenti: egy megadott pillanatban megadott számú részecske.

**Stop Action: Destroy.** Minden találat létrehoz egy `FireboltExplosion` objektumot. Ha ezek a lejátszás után ott maradnának a jelenetben, tíz perc játék után több száz halott részecskerendszer állna a Hierarchyben. A **Stop Action** megmondja, mi történjen, amikor a rendszer végzett, és az utolsó részecskéje is eltűnt: *Destroy* esetén a GameObject megszünteti önmagát, scriptet sem kell írni hozzá.

3. Húzd a `FireboltExplosion` objektumot a Hierarchyből a `Prefabs` mappába, a jelenetben álló példányt pedig töröld.

Most a tűzgolyónak kell tudnia róla. A `Firebolt` script végleges formája:

```csharp
using UnityEngine;

public class Firebolt : MonoBehaviour
{
    [SerializeField] private float _speed = 14f;
    [SerializeField] private float _lifetime = 2f;
    [SerializeField] private GameObject _explosionPrefab;

    private bool _hasHit;

    private void Start()
    {
        Rigidbody2D body = GetComponent<Rigidbody2D>();
        body.linearVelocity = transform.right * _speed;

        Destroy(gameObject, _lifetime);
    }

    private void OnTriggerEnter2D(Collider2D other)
    {
        if (_hasHit)
        {
            return;
        }

        _hasHit = true;

        if (other.CompareTag("Breakable"))
        {
            Destroy(other.gameObject);
        }

        Instantiate(_explosionPrefab, transform.position, Quaternion.identity);
        Destroy(gameObject);
    }
}
```

4. Mentsd el, majd nyisd meg a `Firebolt` prefabot (dupla kattintás), és jelöld ki a gyökerét, a `Firebolt` sort.
5. A **Firebolt** componenten megjelent az **Explosion Prefab** rekesz. Húzd bele a Project ablakból a `FireboltExplosion` prefabot. Lépj ki.

<p class="figure"><img class="shot" src="img/ch08-firebolt-inspector.png" alt="A Firebolt prefab gyökere az Inspectorban: Layer PlayerAttack, Sprite Renderer, Rigidbody 2D Kinematic, Circle Collider 2D Is Trigger pipával, Firebolt script az Explosion Prefab rekesszel" width="300"></p>

① **Layer:** PlayerAttack ② **Body Type:** Kinematic ③ **Is Trigger** ④ az **Explosion Prefab** rekeszben a `FireboltExplosion`

**`Instantiate(minta, hely, forgatás)`.** A 0. fejezetben már láttad: GameObjectet nem `new`-val, hanem egy mintából, az `Instantiate` hívásával hozol létre. Az első paraméter a prefab, a második a hely (itt: ahol a tűzgolyó éppen van), a harmadik a forgatás. A `Quaternion.identity` azt jelenti: nincs elforgatva. (A Unity a forgatást `Quaternion` típusban tárolja. A belsejét nem kell értened, két dolgot elég tudni róla: a `Quaternion.identity` a „semmi forgatás”, a `Quaternion.Euler(x, y, z)` pedig fokokból készít forgatást. A következő pontban ez is előkerül.)

**Mire való a `_hasHit`?** A `Destroy` nem azonnal hat: az objektum csak a képkocka végén szűnik meg. Ha a tűzgolyó ugyanabban a fizikai lépésben két collidert is elér (például a ládát és alatta a talajt), az `OnTriggerEnter2D` kétszer fut le, és két lobbanás jönne létre egy helyett. A `_hasHit` mező az első találat után lezárja a metódust.

## 8.8 A hős lő: PlayerCaster

A lövés a hős dolga, de nem a `PlayerMovement` scripté. Az a mozgásért felel, és már így sem rövid. A varázslat külön componentbe kerül: **egy component, egy feladat.** Így később a mozgáshoz nem kell hozzányúlni, ha a varázslat változik, és fordítva.

Új script, a neve `PlayerCaster`:

```csharp
using UnityEngine;
using UnityEngine.InputSystem;

public class PlayerCaster : MonoBehaviour
{
    [SerializeField] private GameObject _fireboltPrefab;
    [SerializeField] private Vector2 _castOffset = new Vector2(0.8f, 1f);
    [SerializeField] private float _cooldown = 0.5f;

    private SpriteRenderer _spriteRenderer;
    private InputAction _castAction;
    private float _cooldownTimer;

    private void Awake()
    {
        _spriteRenderer = GetComponent<SpriteRenderer>();
        _castAction = InputSystem.actions.FindAction("Cast");
    }

    private void Update()
    {
        _cooldownTimer -= Time.deltaTime;

        if (_castAction.WasPressedThisFrame() && _cooldownTimer <= 0f)
        {
            Cast();
            _cooldownTimer = _cooldown;
        }
    }

    private void Cast()
    {
        Vector3 position = transform.position;
        position.y += _castOffset.y;

        Quaternion rotation;

        if (_spriteRenderer.flipX)
        {
            position.x -= _castOffset.x;
            rotation = Quaternion.Euler(0f, 0f, 180f);
        }
        else
        {
            position.x += _castOffset.x;
            rotation = Quaternion.identity;
        }

        Instantiate(_fireboltPrefab, position, rotation);
    }

    private void OnDrawGizmosSelected()
    {
        Gizmos.color = Color.red;
        Gizmos.DrawWireSphere(transform.position + new Vector3(_castOffset.x, _castOffset.y, 0f), 0.1f);
    }
}
```

1. Mentsd el, és tedd a scriptet a `Player` objektumra (**Add Component**, *Player Caster*).
2. A **Firebolt Prefab** rekeszbe húzd be a Project ablakból a `Firebolt` prefabot. (A rekesz jobb szélén a kis kör is megnyit egy választóablakot; ott az **Assets** fülön keresd, mert a prefab nem a jelenetben van.)
3. Play, kattints a Game nézetbe, és nyomd meg a **K** billentyűt.

<p class="figure"><img class="shot" src="img/ch08-play.jpg" alt="Play mód: a hős előtt narancssárga tűzgolyó repül csóvával a barna láda felé; az Inspectorban a Player Caster component, a Project ablakban a Prefabs mappa az új prefabokkal" width="747"></p>

① a hős ② a tűzgolyó a csóvájával ③ a láda ④ a **Player Caster** component ⑤ a három új prefab: `Crate`, `Firebolt`, `FireboltExplosion`

Próbáld végig:

- a tűzgolyó a hős keze magasságából indul, csóvát húz, és a ládát elérve lobbanással eltűnik, a ládával együtt;
- fordulj balra (**A**), és lőj: a tűzgolyó balra repül;
- nyomd meg kétszer gyorsan a gombot: csak egy lövés indul;
- lőj balra, ahol nincs semmi: a Hierarchyben megjelenik egy `Firebolt(Clone)` sor, és két másodperc múlva eltűnik. (A *(Clone)* utótagot az `Instantiate` teszi a név mögé.)

**Honnan indul?** A hős pivotja a talpánál van (4. fejezet), a lövedéknek viszont a keze elől kell indulnia. A `_castOffset` mondja meg, mennyivel előrébb és feljebb: 0,8 unittal a hős előtt, 1 unittal a talpa fölött. Jelöld ki a `Player` objektumot a Scene nézetben: a piros kis kör ezt a pontot mutatja (a gizmo a jobbra néző állást rajzolja ki). Ha a hős balra néz, az X eltolást kivonjuk, nem hozzáadjuk.

**Merre megy?** A `PlayerMovement` a hős irányát a Sprite Renderer `flipX` mezőjében tartja nyilván (6. fejezet); a `PlayerCaster` innen olvassa ki. Jobbra néző hősnél a tűzgolyó forgatás nélkül jön létre, balra nézőnél a Z tengely körül 180 fokkal elforgatva: `Quaternion.Euler(0f, 0f, 180f)`. A `Firebolt` script pedig arra indul, amerre a saját `transform.right` iránya mutat (8.4. pont). A két script így nem is tud egymásról: az egyik elfordítva létrehoz, a másik megy előre.

**Cooldown.** A `_cooldownTimer` egy visszaszámláló: minden képkockában levonjuk belőle az eltelt időt (`Time.deltaTime`), és lőni csak akkor lehet, ha nullára vagy az alá ért. Lövéskor visszaáll a `_cooldown` értékére. A **cooldown** (töltési idő) a játékok egyik leggyakoribb fogása: enélkül az nyerne, aki a leggyorsabban tudja verni a gombot.

**Miért az `Update`-ben lövünk?** A 7. fejezet szabálya szerint a bemenetet az `Update` olvassa, a fizikát a `FixedUpdate` mozgatja. A lövésnél nincs mit mozgatni: az `Instantiate` nem fizikai művelet, egyszerűen létrehoz egy objektumot. A gombnyomásra ezért azonnal, ugyanabban a képkockában válaszolhatunk.

> **A lövésnek még nincs mozdulata.** A varázsló képei között ott a támadás animációja, de azt a közelharccal együtt, a 12. fejezetben kötjük be: ott tanuljuk meg azt is, hogyan lehet a lövést az animáció egy adott képkockájához igazítani.

## 8.9 A teljes kép, a prefab és a commit

A fejezet két scriptje a végleges formájában a 8.7. és a 8.8. pontban áll. A mintaprojektben ugyanezek magyarázó megjegyzésekkel és minden mezőn `[Tooltip]` szöveggel szerepelnek.

Ami a fejezetben létrejött:

| Mi | Hol | Mire való |
|---|---|---|
| `Cast` akció | `InputSystem_Actions` | K, jobb egérgomb, gamepad jobb oldali gomb |
| `Player`, `PlayerAttack` layer | Tags and Layers | a hős és a támadásai |
| két kivett pipa | Physics 2D, Layer Collision Matrix | a támadás nem találja el a hőst és a többi támadást |
| `Breakable` tag | Tags and Layers | ami szétlőhető |
| `Firebolt` prefab (gyereke: `Trail`) | `Prefabs` | a lövedék |
| `FireboltExplosion` prefab | `Prefabs` | a lobbanás |
| `Crate` prefab | `Prefabs` | szétlőhető láda |
| `Firebolt`, `PlayerCaster` script | `Scripts` | |

**A prefab.** A `Player Caster` component megint csak a jelenetben álló példányon van rajta.

1. Jelöld ki a `Player` objektumot, és nyisd le az **Overrides** listát. Egy sor van benne: **Player Caster (Script)**, zöld pluszjellel.
2. Kattints az **Apply All** gombra.

<p class="figure"><img class="shot" src="img/ch08-overrides.png" alt="Az Inspector teteje a lenyitott Overrides listával: Player, alatta Player Caster (Script) zöld pluszjellel, Revert All és Apply All gomb" width="300"></p>

Nézz rá a Console-ra (üresnek kell lennie), mentsd a scene-t, és commitolj:

```
git add .
git commit -m "Chapter 8: firebolt with Cast action, collision layers, particle trail and explosion, breakable crate"
git push
```

## Próbáld ki

A feladatok egy részében a `Player` példány mezőit írod át. A végén nyisd le az **Overrides** listát, és kattints a **Revert All** gombra (7. fejezet).

1. **A mátrix nélkül.** Írd át a `Player` példányon a **Cast Offset** X értékét 0.3-ra, és lőj: a tűzgolyó most a hős testén belül jön létre, mégis elrepül. Állítsd le, és a Layer Collision Matrixban pipáld vissza a Player és a PlayerAttack párját. Lőj újra. Mi történik, és miért? A végén vedd ki újra a pipát, és állítsd vissza az értéket.
2. **Lövés a földbe.** Legyen a **Cast Offset** Y értéke 0. Hol lobban el a tűzgolyó? Mit talált el? (Segítség: melyik layeren van a talaj, és be van-e pipálva a PlayerAttack mellett?) Állítsd vissza 1-re.
3. **Local vagy World.** Nyisd meg a `Firebolt` prefabot, és a `Trail` fő moduljában állítsd a **Simulation Space** értékét *Local*-ra. Lőj. Hová lett a csóva? Állítsd vissza *World*-re.
4. **Sűrűbb, hosszabb csóva.** Próbáld ki a `Trail` rendszeren: Rate over Time 10, majd 100; Start Lifetime 1. Melyik szám min változtat? Állítsd be úgy, ahogy neked tetszik.
5. **Ne gyűrű legyen.** A lobbanás részecskéi mind 4-es sebességgel indulnak, ezért futnak szét szabályos gyűrűben. Nyisd meg a `FireboltExplosion` prefabot, és a **Start Speed** mező jobb szélén a kis nyíllal válaszd a **Random Between Two Constants** módot: az értékek legyenek 1 és 6. Mi változott?
6. **Gyorstüzelés.** Állítsd a **Cooldown** értékét 0.1-re, majd 0-ra, és verd a gombot. Hány `Firebolt(Clone)` van egyszerre a Hierarchyben? Állítsd vissza 0.5-re.
7. **Ládasor.** Húzz be még három `Crate` prefabot a `Level` alá, és tedd őket egymás mellé, illetve egymásra. Hány lövés kell egy kettes toronyhoz? Miért nem esik le a felső láda, ha az alsót kilövöd? (Segítség: van rajta Rigidbody 2D?)
8. **A láda, amely leesik (nehezebb).** Nyisd meg a `Crate` prefabot, és adj hozzá Rigidbody 2D-t (Body Type: Dynamic). Próbáld ki újra a tornyot. Mi lett jobb? Mi lett furcsa, ha a hős nekifut a ládának? Ha tetszik, maradhat; ha nem, vedd le róla.

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | Az `InputSystem_Actions` készletben ott a `Cast` akció három kötéssel, és el van mentve. |
| ☐ | A `Player` a `Player` layeren, a `Firebolt` prefab a `PlayerAttack` layeren van. |
| ☐ | A Layer Collision Matrixban a Player és a PlayerAttack, illetve a PlayerAttack és a PlayerAttack párja nincs bepipálva. |
| ☐ | A **K** billentyűre a hős lő, jobbra és balra is arra, amerre néz. |
| ☐ | A tűzgolyó csóvát húz, a ládát szétlövi, és a találat helyén lobbanás látszik. |
| ☐ | A célt tévesztett tűzgolyó két másodperc múlva eltűnik a Hierarchyből, és a lobbanások sem maradnak ott. |
| ☐ | Két gyors gombnyomásra egy lövés indul. |
| ☐ | A `Prefabs` mappában ott a `Crate`, a `Firebolt` és a `FireboltExplosion`. |
| ☐ | A `Player` Overrides listájában ez áll: *No overrides*. |
| ☐ | A Console üres: nincs benne se hiba, se figyelmeztetés. |
| ☐ | El tudod mondani, mi a különbség a Dynamic és a Kinematic test, illetve a közönséges és a trigger collider között. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| `NullReferenceException` a `PlayerCaster` `Update` metódusában | az akció neve nem egyezik, vagy nem mentetted az akciókészletet | Input Actions Editor: a név `Cast`, majd **Save Asset** |
| A K-ra nem történik semmi, hiba sincs | a Game nézet nincs fókuszban, vagy a kötés **Path** mezője üres maradt | kattints a Game nézetbe; nézd meg a `Cast` alatti kötéseket |
| Piros hiba lövéskor vagy találatkor: *The Object you want to instantiate is null* (vagy *UnassignedReferenceException*) | üres a **Firebolt Prefab**, illetve az **Explosion Prefab** rekesz | húzd be a prefabot a Project ablakból; utána a hősön **Apply All** |
| A tűzgolyó nem látszik, pedig a Hierarchyben megjelenik | a Sprite Renderer a `Default` sorting layeren maradt | `Firebolt` prefab: Sorting Layer `Effects` |
| A tűzgolyó lefelé esik | a **Body Type** Dynamic maradt | `Firebolt` prefab, Rigidbody 2D: Kinematic |
| A tűzgolyó megakad a ládán, vagy eltolja | a Circle Collider 2D nem trigger | pipáld be az **Is Trigger** négyzetet |
| A tűzgolyó átmegy a ládán, nem történik semmi | a 8.5. pont négy feltétele közül valamelyik nem teljesül | nézd végig a táblázatot: trigger, Rigidbody 2D, mátrix, a metódus neve |
| A láda nem tűnik el, csak a tűzgolyó | a ládán nincs rajta a `Breakable` tag, vagy a kódban másképp írtad | `Crate` prefab: Tag `Breakable`; a kódban `"Breakable"` |
| A tűzgolyó a hős kezében lobban el | a `Player` nincs a `Player` layeren, a `Firebolt` nincs a `PlayerAttack` layeren, vagy a mátrixban bent maradt a pipa | 8.3. pont |
| Balra nézve is jobbra megy a lövedék | a `Firebolt` script fix irányt használ a `transform.right` helyett | `body.linearVelocity = transform.right * _speed;` |
| Nincs csóva | a **Simulation Space** Local, vagy a Renderer modul a `Default` sorting layeren maradt | `Trail`: Simulation Space World; Renderer: Sorting Layer ID `Effects` |
| A csóva a korong előtt látszik | az **Order in Layer** nem -1 | `Trail`, Renderer modul |
| A lobbanás folyamatosan szórja a részecskéket | bent maradt a **Looping** pipa, vagy a Rate over Time nem 0 | `FireboltExplosion`: Looping ki, Rate over Time 0, egy burst |
| A lobbanás vízszintes csík, nem gyűrű | a Transform **Rotation** X értéke -90 maradt | Rotation (0, 0, 0) |
| A Hierarchyben gyűlnek a `FireboltExplosion(Clone)` sorok | a **Stop Action** None maradt | fő modul: Stop Action **Destroy** |
| Egy találatra két lobbanás | hiányzik a `_hasHit` vizsgálat | 8.7. pont |
| A Console-ban szürke sor: *Default GameObject BitMask: Player already registered* | a layer nevének beírása közben keletkezett; nem hiba | **Clear** |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.8` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.8).

---

# 9. fejezet: Kamera

A fejezet végére a kamera követi a hőst: kis késéssel siklik utána, egy kicsit előre néz arra, amerre a hős fut, és megáll a pálya szélén. Kétszer építjük meg. Előbb saját scripttel, mert tíz sorból megérted, mit csinál egy követő kamera. Utána a Unity kameracsomagjával, a **Cinemachine**-nel, mert amit a tíz sor nem tud, azt ott már megírták.

**Új fogalmak:** `LateUpdate` a kamerán, `Vector3.SmoothDamp`, `ref` paraméter, csomag (package) és Package Manager, Cinemachine, Cinemachine Brain, Cinemachine Camera, Position Composer, holtsáv (dead zone), csillapítás (damping), előretekintés (lookahead), Confiner 2D, a scriptek futási sorrendje (execution order).

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.8` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.8). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.8 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 9.1 Mit várunk a kamerától?

A 6. fejezet hatodik feladatában a kamerát a hős gyerekévé tetted. Követte, de mereven: minden ugrásnál az egész világ ugrott vele, és zuhanás közben a hős mozdulatlanul állt a kép közepén. A játék terve (GDD) ennél többet kér:

| # | Elvárás | Hol oldjuk meg |
|---|---|---|
| 1 | a kamera követi a hőst | 9.2 |
| 2 | nem rángat: simán, kis késéssel megy utána | 9.2, 9.5 |
| 3 | apró mozdulatokra nem mozdul (holtsáv) | 9.5 |
| 4 | előre néz: abba az irányba többet mutat, amerre a hős halad | 9.5 |
| 5 | függőlegesen lustább, mint vízszintesen | 9.5 |
| 6 | soha nem mutat a pályán kívüli területet | 9.7 |

Az első kettőt a saját scriptünk is tudja. A többihez csomagot telepítünk.

## 9.2 Saját követő kamera

1. Az `Assets/_Project/Scripts` mappában hozz létre egy új scriptet (**Assets > Create > MonoBehaviour Script**), a neve legyen `CameraFollow`.
2. Írd bele:

```csharp
using UnityEngine;

public class CameraFollow : MonoBehaviour
{
    [Tooltip("Akit a kamera követ (a Player objektum).")]
    [SerializeField] private Transform _target;

    [Tooltip("Mennyivel legyen a kamera közepe a célpont pivotjához képest eltolva.")]
    [SerializeField] private Vector2 _offset = new Vector2(0f, 2.5f);

    [Tooltip("Körülbelül ennyi másodperc alatt éri utol a kamera a célpontot. 0: mereven követi.")]
    [SerializeField] private float _smoothTime = 0.2f;

    // A SmoothDamp ebben tartja nyilván a kamera pillanatnyi sebességét két hívás között.
    private Vector3 _velocity;

    // LateUpdate, nem Update: ekkorra a hős ebben a képkockában már a végleges helyén van.
    private void LateUpdate()
    {
        Vector3 goal = new Vector3(
            _target.position.x + _offset.x,
            _target.position.y + _offset.y,
            transform.position.z);

        transform.position = Vector3.SmoothDamp(transform.position, goal, ref _velocity, _smoothTime);
    }
}
```

3. Jelöld ki a `MainCamera` objektumot. A **Debug Camera Pan (Script)** component a 2. fejezet óta ül rajta, a 6. óta kikapcsolva. Mostantól nem kell: a component fejlécének jobb szélén kattints a **⋮** gombra, és válaszd a **Remove Component** sort. A script fájlja a `Scripts` mappában marad.
4. **Add Component**, a keresőbe: `Camera Follow`. A **Target** rekeszbe húzd be a Hierarchyből a `Player` objektumot. Az **Offset** legyen 0 és 2.5, a **Smooth Time** 0.2.
5. Mentsd a jelenetet, és indítsd el a játékot.

<p class="figure"><img class="shot" src="img/ch09-camerafollow.png" alt="A MainCamera az Inspectorban: Transform, Camera, Audio Listener, Universal Additional Camera Data, alul a Camera Follow script a Target, Offset és Smooth Time mezővel" width="300"></p>

A kamera az indulás pillanatában a helyéről (0, 0) odasiklik a hőshöz, aztán megy vele jobbra, balra, és ugráskor is.

**Miért `LateUpdate`?** Ugyanazért, amiért a 2. fejezet `ParallaxLayer` scriptjében: a Unity minden képkockában előbb az összes `Update` metódust futtatja le, és csak utána az összes `LateUpdate` metódust. A kamerának azt kell tudnia, hol van a hős **ebben** a képkockában. Ha `Update`-ben számolna, előfordulhatna, hogy a hős csak utána mozdul el, és a kamera egy képkockával mindig le lenne maradva. Ez a szemnek remegés.

**Miért marad a Z?** A kamera a 2D világ előtt áll, Z = -10-en, és onnan néz a Z = 0 síkra. Ha a hős pozícióját egy az egyben átvenné, a Z is 0 lenne: a kamera belecsúszna a képbe, és semmit nem látnál. Ezért a cél X és Y értéke a hősé, a Z a kameráé.

**Miért kell az eltolás?** A hős pivotja a talpánál van (4. fejezet). Eltolás nélkül a talpa kerülne a kép közepére, és a képernyő alsó felét a föld töltené ki. A 2.5 unitos eltolással a kamera közepe a hős feje fölött van, a hős a kép alsó harmadában áll, és többet látsz abból, ami fölötte és előtte van.

**Mit csinál a `SmoothDamp`?** Négy dolgot kap: hol van most a kamera, hová szeretne eljutni, mekkora a pillanatnyi sebessége, és nagyjából mennyi idő alatt érjen oda. Visszaadja, hol legyen a kamera ebben a képkockában. Minél messzebb a cél, annál gyorsabban indul, és a cél közelében lelassít: ettől „sima”.

**Mi az a `ref`?** A harmadik paraméter előtt ott a `ref` szó. Ez azt jelenti, hogy a metódus nem a `_velocity` értékének másolatát kapja meg, hanem magát a változót: ki is olvassa, és bele is ír. A `SmoothDamp` így jegyzi meg két képkocka között, mekkora sebességgel haladt a kamera. Ezért mező a `_velocity`, és nem a metóduson belüli változó: annak minden képkockában elveszne az értéke.

**Próbáld ki most.** Állítsd a **Smooth Time** értékét 0-ra, aztán 1-re, és fuss néhány kört. A 0 a merev kamera (ilyen volt a gyerekként felfűzött kamera is), az 1 mellett a hős kifut a képből, mire a kamera utoléri. A végén legyen megint 0.2.

<p class="figure"><img class="shot" src="img/ch09-follow-play.jpg" alt="Play mód a saját kamerával: a hős a pálya bal végén áll, a talaj bal széle a kép közepe táján ér véget, tőle balra csak a háttér látszik; az Inspectorban a MainCamera a Camera Follow scripttel" width="747"></p>

① a pálya bal vége előtt csak a háttér látszik ② a hős a kép alsó harmadában ③ a **Camera Follow** component

**Ami hiányzik.** Sétálj el a pálya bal végéig: a kamera a talaj széle elé is benéz, ahol nincs semmi. Nincs holtsáv, tehát minden apró lépésre megmozdul. Előre sem néz. Mindhármat meg lehetne írni, de sok sor lenne, és sok hibalehetőség. Van rá kész eszköz.

## 9.3 Csomagok és a Package Manager

A Unity szerkesztő nem egyetlen nagy program: a képességei **csomagokban** (package) érkeznek. Az Input System, a 2D fizika szerkesztőeszközei, az Universal Render Pipeline mind csomag, amelyet a projektsablon már telepített. Ami nincs benne a sablonban, azt a **Package Manager** ablakban adod hozzá.

A **Cinemachine** a Unity saját kameracsomagja: követő kamerák, holtsáv, pályahatár, kameraváltások, rázkódás.

1. **Window > Package Management > Package Manager.**
2. A bal oldali listában kattints a **Unity Registry** sorra: ez a Unity hivatalos csomagtára.
3. A keresőmezőbe írd be: `Cinemachine`.
4. Jelöld ki a **Packages** alatt a **Cinemachine** sort, és jobbra fent kattints az **Install** gombra. A telepítéshez internetkapcsolat kell. Várd meg, amíg a szerkesztő végez.
5. Zárd be az ablakot.

<p class="figure"><img class="shot" src="img/ch09-package-manager.png" alt="A Package Manager ablak: a keresőben Cinemachine, a Packages alatt a Cinemachine 6.7.0 sor kijelölve, jobbra a csomag leírása és az Install gomb" width="520"></p>

① keresés ② a csomag és a verziója ③ **Install**

Két helyen látod, hogy sikerült. A **GameObject** menüben megjelent egy **Cinemachine** almenü. A projekt `Packages/manifest.json` fájljába pedig bekerült egy új sor:

```
"com.unity.cinemachine": "6.7.0",
```

Ez a fájl benne van a gitben. Aki a projektedet letölti, annak a Unity az első megnyitáskor magától telepíti ugyanezt a csomagot, ugyanebben a verzióban: a csomagot magát nem kell feltöltened.

**Ha az interneten keresel:** a Cinemachine mostani változata (a csomag leírása *Cinemachine 3* néven említi) sok mindent átnevezett. Régebbi videókban és leírásokban *Virtual Camera* és *Framing Transposer* szerepel: ezeknek a mai neve **Cinemachine Camera** és **Position Composer**. Ha egy leírásban olyan gombot keresel, amely nálad nincs, valószínűleg a régi változatról szól.

## 9.4 Cinemachine Camera és Cinemachine Brain

A Cinemachine nem cseréli le a kamerát. A képet továbbra is a `MainCamera` rajzolja. Két új szereplő jön:

| Szereplő | Hol van | Mit csinál |
|---|---|---|
| **Cinemachine Camera** | külön GameObjecten | nem rajzol semmit: **leírja**, hol álljon a kamera, mit kövessen, mekkorát lásson |
| **Cinemachine Brain** | a `MainCamera` objektumon | minden képkockában megnézi, melyik Cinemachine Camera az élő, és odaviszi a `MainCamera` objektumot |

Olyan ez, mint a forgatáson az operatőr és az utasításai: a `MainCamera` a gép, a Cinemachine Camera a papír, amelyen az áll, mit kell mutatnia. Egy jelenetben több ilyen „papír” is lehet (például egy a pályához, egy a főellenség terméhez), és a Brain simán átúsztatja a képet egyikből a másikba. Nekünk most egy kell.

1. **Két dolog ne mozgassa a kamerát.** Jelöld ki a `MainCamera` objektumot, és a **Camera Follow (Script)** componentet vedd le róla ugyanúgy, ahogy az előbb a másikat: **⋮ > Remove Component**. A script fájlja megmarad.
2. **GameObject > Cinemachine > Targeted Cameras > 2D Camera.** A Hierarchyben megjelenik egy `CinemachineCamera` nevű objektum. Nevezd át: `FollowCamera`.
3. Kattints a `MainCamera` objektumra: az Inspector alján ott az új **Cinemachine Brain** component. Ezt a szerkesztő tette rá, neked nem kell semmit állítanod rajta.

<p class="figure"><img class="shot" src="img/ch09-brain.png" alt="A MainCamera az Inspectorban: a Camera Follow helyén a Cinemachine Brain component, a Live Camera mezőben a FollowCamera" width="300"></p>

4. Jelöld ki a `FollowCamera` objektumot. A **Cinemachine Camera** componentben nyisd le a **Lens** részt, és az **Orthographic Size** mezőbe írd be: 4.5. (Az új kamera ezt az értéket a Scene nézet pillanatnyi nagyításából veszi át, ezért szinte biztosan nem annyi, amennyi kell.)
5. A **Tracking Target** rekeszbe húzd be a Hierarchyből a `Player` objektumot.
6. Nézd meg a **Procedural Components** részt: a **Position Control** értéke *Position Composer*, a **Rotation Control** értéke *None*. Ezt a *2D Camera* menüpont állította be. A Position Composer külön componentként is megjelent a Cinemachine Camera alatt: a következő pontban ezt állítjuk be.
7. Mentsd a jelenetet, és indítsd el a játékot: a kamera követi a hőst.

**A kép méretét mostantól itt állítod.** A 2. fejezetben a `MainCamera` **Size** mezőjébe írtuk a 4.5-öt. Amíg a Brain dolgozik, a `MainCamera` helyét és a lencse adatait is ő írja felül az élő Cinemachine Camera alapján. Ha a `MainCamera` Transformját vagy méretét kézzel átírod, a következő képkockában visszaáll: a `FollowCamera` objektumon állítsd.

## 9.5 Position Composer: holtsáv, csillapítás, előretekintés

Jelöld ki a `FollowCamera` objektumot, és a **Cinemachine Position Composer** componentben állítsd be ezeket:

| Mező | Érték | Mit jelent |
|---|---|---|
| **Screen Position** | 0 / 0 | hová kerüljön a képernyőn a követett pont; a 0 / 0 a kép közepe |
| **Dead Zone** | pipa; **Size** 0.1 / 0.2 | holtsáv: a kép szélességének tizede, magasságának ötöde. Amíg a követett pont ezen a téglalapon belül marad, a kamera nem mozdul |
| **Target Offset** | 0 / 2.5 / 0 | a követett pont nem a hős pivotja (a talpa), hanem a fölötte 2.5 unittal lévő pont. Ugyanaz az eltolás, mint a saját scriptben |
| **Damping** | 0.5 / 1.5 / 1 | csillapítás: nagyjából ennyi másodperc alatt hozza be a kamera a lemaradását vízszintesen (X) és függőlegesen (Y). A függőleges a nagyobb: ugráskor a kamera lustán indul el |
| **Lookahead** | pipa; **Time** 0.3, **Smoothing** 5, **Ignore Y** pipa | előretekintés: a kamera nem azt a pontot követi, ahol a hős van, hanem ahol 0.3 másodperc múlva lesz, ha így halad tovább |

<p class="figure"><img class="shot" src="img/ch09-composer-inspector.png" alt="A Cinemachine Position Composer component: Dead Zone pipa, Size 0.1 és 0.2, Target Offset 0, 2.5, 0, Damping 0.5, 1.5, 1, Lookahead pipa, Time 0.3, Smoothing 5, Ignore Y pipa" width="300"></p>

① holtsáv ② a követett pont eltolása ③ csillapítás ④ előretekintés

**Honnan a 0.3?** A GDD szerint a kamera 2 unittal néz előre. A hős 7 unit/másodperccel fut: 7 × 0.3 = 2.1. A **Smoothing** azt tompítja, hogy irányváltáskor a kamera ne csapódjon át egyik oldalról a másikra. Az **Ignore Y** miatt csak vízszintesen néz előre: ugráskor nem szalad el felfelé.

**Miért lustább függőlegesen?** A platformerben a hős folyton ugrál. Ha a kamera minden ugrást azonnal lekövetne, a talaj fel-le járna a képen, és ez fárasztó. A holtsáv a kis szökkenéseket teljesen lenyeli, a nagy ugrást a kamera késve és lágyan követi.

Indítsd el a játékot úgy, hogy a `FollowCamera` van kijelölve, és kattints a Game nézetbe. Segédvonalakat látsz:

<p class="figure"><img class="shot" src="img/ch09-composer-play.jpg" alt="Play mód: a Game nézetben vízszintes és függőleges segédvonalak határolják a kép közepén a holtsávot, a hős feje fölött sárga pont; az Inspectorban a Cinemachine Camera Lens, Tracking Target, Game View Guides és Position Control mezője" width="747"></p>

① a holtsáv téglalapja ② a követett pont (a hős fölött, futás közben előtte) ③ **Orthographic Size** ④ **Tracking Target** ⑤ **Game View Guides** ⑥ **Position Control**

A sárga pont az, amit a kamera valójában követ: a hős pivotja, plusz az eltolás, plusz az előretekintés. Futás közben a hős elé szalad, megálláskor visszahúzódik fölé. A vonalak a holtsávot rajzolják ki; a szerkesztő a holtsávon kívüli részt halványan befesti, ezért a téglalapon belül a kép sötétebbnek látszik. Mindez csak a szerkesztő segédrajza: a kész játékban nincs benne. A **Game View Guides** listában kapcsolhatod ki (*Disabled*); az *Interactive* állásban a vonalakat a Game nézetben egérrel is odébb lehet húzni.

Ezek kiinduló értékek. A jó kamera érzés dolga: a fejezet végi feladatokban elrontjuk egyenként mindegyiket, hogy lásd, melyik szám mit csinál.

<!-- pdf-page-break -->

## 9.6 A háttér is jöjjön velünk

A 2. fejezet háttérképei pontosan egy képernyőnyi magasak (9 unit), és akkor a kamera csak vízszintesen mozgott. Most függőlegesen is mozog. Amint feljebb kerül, mint ahol eddig állt, a háttér fölött kilátszik egy egyszínű sáv a kamera háttérszínéből.

A megoldás: a háttérrétegek vízszintesen maradjanak le a kameráról (ez a parallaxis), függőlegesen viszont menjenek vele teljesen. Nyisd meg a `ParallaxLayer` scriptet, és a `LateUpdate` metódust írd át erre:

```csharp
    private void LateUpdate()
    {
        Vector3 cameraPosition = _cameraTransform.position;
        float followed = cameraPosition.x * _followFactor;
        float lag = cameraPosition.x - followed;

        // Ha a lemaradás eléri egy kép szélességét, a réteg egy képnyit előreugrik.
        // A minta ismétlődik, ezért az ugrás a Game nézetben nem látszik.
        float wrap = Mathf.Round(lag / _tileWidth) * _tileWidth;

        transform.position = new Vector3(
            _startPosition.x + followed + wrap,
            _startPosition.y + cameraPosition.y,
            _startPosition.z);
    }
```

Két változás van: a kamera pozícióját egyszer olvassuk ki egy `Vector3` változóba, és az új pozíció Y értékéhez hozzáadjuk a kamera magasságát.

A `public class ParallaxLayer` sor **fölé** pedig írd be ezt:

```csharp
// A háttérnek a kamera UTÁN kell igazodnia. A kamerát a Cinemachine mozgatja,
// szintén a LateUpdate-ben; ez a sor mondja meg, hogy a mi LateUpdate-ünk később fusson az övénél.
[DefaultExecutionOrder(100)]
public class ParallaxLayer : MonoBehaviour
```

**Mi ez a sor?** A 9.2. pontban azt mondtuk: a `LateUpdate` azért jó a kamerának, mert a hős addigra a helyén van. Most a háttér van ugyanebben a helyzetben a kamerával: a Cinemachine Brain is a `LateUpdate`-ben teszi a helyére a kamerát, a háttér is ott igazodik hozzá. Azt viszont a Unity nem ígéri meg, hogy két különböző script `LateUpdate` metódusa közül melyik fut előbb. Ha a háttér futna előbb, a kamera **előző** képkockabeli helyéhez igazodna, és a háttér finoman remegne. Minden scriptnek van egy sorszáma, alapértelmezés szerint 0: a kisebb sorszámú fut előbb. A `[DefaultExecutionOrder(100)]` azt mondja: ez a script a többiek után jöjjön. Ugyanezt a **Edit > Project Settings > Script Execution Order** oldalon is be lehet állítani; a kódba írva az az előnye, hogy a script magával viszi.

Mentsd a fájlt, menj vissza a Unitybe, és várd meg a fordítást. Play: ugrás közben sem látszik sáv a háttér fölött.

**Szerkesztés közben más a kép.** Ha a játék nem fut, a Game nézetben a háttér fölött továbbra is láthatsz egy sávot. A Cinemachine szerkesztés közben is a hősre állítja a kamerát, a `ParallaxLayer` viszont csak játék közben fut. Ez nem hiba: ami számít, az a Play mód képe.

## 9.7 Pályahatár: Confiner 2D

A kamera még mindig benéz a pálya vége elé. Rajzolunk a pálya köré egy láthatatlan téglalapot, és megmondjuk a Cinemachine-nek, hogy a kamera képe nem lóghat ki belőle.

**A téglalap.**

1. **GameObject > Create Empty**, a neve legyen `CameraBounds`. A **Position** legyen 21.5 / 1.5 / 0.
2. **Add Component > Box Collider 2D.** Pipáld be az **Is Trigger** négyzetet, a **Size** legyen 63 / 12.
3. Kattints a Scene fülre, és görgess kifelé, amíg az egész pályát látod: a zöld keret a talaj bal szélétől a jobb széléig ér.

| | Honnan | Meddig | Méret | Közép |
|---|---|---|---|---|
| vízszintesen | a `Ground_A` bal széle: -10 | a `Ground_D` jobb széle: 53 | 63 | 21.5 |
| függőlegesen | -4.5 | 7.5 | 12 | 1.5 |

Az alsó határ azért -4.5, mert amikor a hős a legalsó talajon áll, a kamera közepe 0 magasan van, és a 9 unit magas kép alja éppen -4.5-nél: ennél lejjebb soha nem kell látnunk. A felső határ bőven a legmagasabb platform fölött van. A saját pályádon mások lesznek a számok; a keretet az **Edit Collider** gombbal a Scene nézetben egérrel is igazíthatod.

<p class="figure"><img class="shot" src="img/ch09-bounds-scene.jpg" alt="A Scene nézetben az egész pálya, körülötte zöld téglalap; az Inspectorban a CameraBounds objektum: Layer CameraBounds, Box Collider 2D Is Trigger pipával, Size 63 és 12" width="747"></p>

① a zöld keret a collider ② saját layer (lásd lent) ③ **Is Trigger** ④ **Size** ⑤ a `CameraBounds` a Hierarchyben

**A csapda.** Indítsd el a játékot, és lőj egyet (**K**). A tűzgolyó a hős kezében lobban el. Miért? A `CameraBounds` trigger, tehát a hőst nem állítja meg, a tűzgolyó viszont éppen azt figyeli, mihez ér hozzá (`OnTriggerEnter2D`), és ez a téglalap az egész pályát kitölti: a tűzgolyó már a belsejében születik meg. Az egyik „eltalálja” a másikat.

Az eszközt a 8. fejezetből ismered: saját layer, és a Layer Collision Matrix.

4. Jelöld ki a `CameraBounds` objektumot. Az Inspector tetején a **Layer** listában válaszd az **Add Layer…** sort, és a **User Layer 8** mezőbe írd be: `CameraBounds`.
5. Jelöld ki újra a `CameraBounds` objektumot, és a **Layer** listában válaszd a `CameraBounds` sort.
6. **Edit > Project Settings > Physics 2D > Layer Collision Matrix.** A `CameraBounds` oszlopában vedd ki **mind a kilenc** pipát. Zárd be az ablakot.

<p class="figure"><img class="shot" src="img/ch09-bounds-matrix.png" alt="A Layer Collision Matrix: a bal szélső CameraBounds oszlop mind a kilenc négyzete üres" width="400"></p>

① a `CameraBounds` layer semmivel nem ütközik

Play, lövés: a tűzgolyó megint elrepül. A téglalap a fizika számára mostantól nem létezik. A Cinemachine-t ez nem zavarja: ő nem ütközést figyel, csak a collider **alakját** olvassa ki.

**A Confiner.**

7. Jelöld ki a `FollowCamera` objektumot. A **Cinemachine Camera** componentben az **Add Extension** listából válaszd a **CinemachineConfiner2D** sort.
8. Az Inspector alján megjelent a **Cinemachine Confiner 2D** component, benne egy figyelmeztetés: *Bounding Shape 2D must be a PolygonCollider2D, BoxCollider2D, or CompositeCollider2D.* A **Bounding Shape 2D** rekeszbe húzd be a Hierarchyből a `CameraBounds` objektumot: a figyelmeztetés eltűnik.
9. A **Damping** (0.5) és a **Slowing Distance** (5) maradjon: ezek azt állítják, milyen lágyan fékezzen a kamera a határhoz érve.
10. Mentsd a jelenetet, és indítsd el a játékot.

<p class="figure"><img class="shot" src="img/ch09-confiner-inspector.png" alt="A Cinemachine Confiner 2D component: Bounding Shape 2D mezőben a CameraBounds Box Collider 2D, Damping 0.5, Slowing Distance 5, Oversize Window, Invalidate Bounding Shape Cache gomb" width="300"></p>

<p class="figure"><img class="shot" src="img/ch09-confiner-play.jpg" alt="Play mód a pálya bal szélén: a talaj bal vége pontosan a kép szélénél van, a hős a kép bal felén áll, a sárga követett pont a holtsávon kívül, balra van" width="747"></p>

① a talaj széle a kép szélén: a kamera nem megy tovább balra ② a követett pont kívül került a holtsávon, a kamera mégsem mozdul ③ a holtsáv ④ a `FollowCamera` van kijelölve, ezért látszanak a segédvonalak

A hős most már nem a kép közepén indul: a kamera szeretne balra menni, de a határ nem engedi. Fuss el jobbra: a kamera elindul, amint a hős a kép közepéhez ér. Ha leesel egy szakadékba, a kamera nem megy utánad: a határ alja megállítja, a hős pedig kizuhan a képből. Hogy ilyenkor mi történjen, az a következő fejezet dolga.

**Ha később átalakítod a pályát,** a `CameraBounds` méretét is igazítsd hozzá. Ha a kamera ezután is a régi határnál állna meg, a Confiner componentben kattints az **Invalidate Bounding Shape Cache** gombra: a Confiner megjegyzi a collider alakját, ezzel a gombbal olvastatod be újra.

## 9.8 Összefoglalás, mentés

| Objektum | Component | Szerep |
|---|---|---|
| `MainCamera` | Camera, **Cinemachine Brain** | ő rajzolja a képet; a helyét a Brain írja |
| `FollowCamera` | **Cinemachine Camera**, **Position Composer**, **Confiner 2D** | leírja, mit kövessen a kamera, hogyan, és meddig mehet |
| `CameraBounds` | Box Collider 2D (trigger), `CameraBounds` layer | a pálya határa a kamerának |
| a hat háttérréteg | `ParallaxLayer` | vízszintesen lemarad a kameráról, függőlegesen vele megy |

**Saját script vagy Cinemachine?** A saját script tíz sor, minden sorát érted, és egy egyképernyős játékhoz vagy egy hétvégi game jamhez elég. A Cinemachine-t a stúdiókban is használják: amit ebben a fejezetben kattintgatással beállítottál, azt kézzel megírni és kijavítgatni napok munkája lenne. A kettő nem zárja ki egymást: aki megírta a sajátját, az érti, mit állít a csúszkákkal.

A `Scripts` mappában most két script van, amelyet semmi nem használ: a `DebugCameraPan` és a `CameraFollow`. Egyelőre maradjanak; a 10. fejezet végén rendet rakunk a projektben.

Mentsd a jelenetet (**Ctrl+S**), és commitolj:

```
git add .
git commit -m "Chapter 9: follow camera with own script, then Cinemachine with dead zone, lookahead and level bounds"
git push
```

A változások között ott lesz a `Packages/manifest.json` és a `Packages/packages-lock.json` is: ezek rögzítik, hogy a projekt a Cinemachine csomagot használja.

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti értéket.

1. **Csillapítás.** A Position Composer **Damping** X értéke legyen 0, aztán 3. Melyik a merev kamera? Melyiknél fut ki a hős a képből? Ezután az Y legyen 0, és ugorj néhányat: érted már, miért lustább a kamera függőlegesen?
2. **Holtsáv.** A **Dead Zone Size** legyen 0.5 / 0.5. Lépkedj jobbra-balra a kép közepén: mikor mozdul meg a kamera? Mi a baja a nagy holtsávnak, amikor az ellenség a kép széle felől jön?
3. **Előretekintés.** Kapcsold ki a **Lookahead** pipát, és fuss. Aztán kapcsold vissza, a **Time** legyen 1. Váltogasd gyorsan az irányt. Mi zavaró? Mit javít rajta, ha a **Smoothing** értékét 20-ra emeled?
4. **Segédvonalak.** A `FollowCamera` **Game View Guides** értéke legyen *Disabled*. Mi tűnt el a Game nézetből? Változott-e közben a kamera viselkedése?
5. **Túl kicsi határ.** A `CameraBounds` collider **Size** X értéke legyen 20. Fuss jobbra. Mi történik a kamerával, és mi a hőssel?
6. **Megint a csapda.** Tedd vissza a `CameraBounds` objektumot a `Default` layerre, és lőj. Magyarázd el a padtársadnak, miért lobban el a tűzgolyó, és miért nem a hősbe ütközik bele.
7. **Nagyítás.** A `FollowCamera` **Lens > Orthographic Size** értéke legyen 3, aztán 7. Melyiknél látsz többet a pályából? A 7-es értéknél a kép 14 unit magas, a határ csak 12: mit csinál ilyenkor a kamera?

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | A Package Managerben a Cinemachine telepítve van, a `Packages/manifest.json` fájlban ott a sora. |
| ☐ | A `MainCamera` objektumon van Cinemachine Brain, és nincs rajta se `DebugCameraPan`, se `CameraFollow`. |
| ☐ | A `FollowCamera` **Tracking Target** rekeszében a `Player` áll, a **Lens > Orthographic Size** 4.5. |
| ☐ | A kamera követi a hőst, futás közben kicsit előre néz, megálláskor visszaáll. |
| ☐ | Kis szökkenésre a kamera nem mozdul, nagy ugrást késve és lágyan követ. |
| ☐ | Játék közben a háttér fölött és alatt nem látszik egyszínű sáv. |
| ☐ | A pálya bal és jobb szélén a kamera megáll: a talaj vége előtt nem látszik üres terület. |
| ☐ | A `CameraBounds` a saját layerén van, és a Layer Collision Matrixban az oszlopa üres. |
| ☐ | A tűzgolyó ugyanúgy repül és talál, mint a 8. fejezet végén. |
| ☐ | A Console üres: nincs benne se hiba, se figyelmeztetés. |
| ☐ | El tudod mondani, mi a dolga a Cinemachine Brainnek és mi a Cinemachine Camerának. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| `UnassignedReferenceException` a `CameraFollow` scriptben | üres a **Target** rekesz | húzd be a `Player` objektumot |
| A saját scripttel a kép eltűnik, csak a háttérszín látszik | a cél Z értéke a hősé lett | a `goal` harmadik értéke `transform.position.z` legyen |
| A **GameObject** menüben nincs **Cinemachine** | a csomag nincs telepítve | 9.3. pont |
| A Position Composerben sárga figyelmeztetés: *A Tracking Target is required in the CinemachineCamera.* | üres a **Tracking Target** rekesz | `FollowCamera`: húzd be a `Player` objektumot |
| A kamera áll, nem követi a hőst | üres a **Tracking Target**, vagy a `FollowCamera` objektum ki van kapcsolva | nézd meg mindkettőt |
| A hős óriási, vagy apró a képen | a **Lens > Orthographic Size** nem 4.5 | `FollowCamera`, Cinemachine Camera, Lens |
| A `MainCamera` pozíciója nem írható át, mindig visszaugrik | a Cinemachine Brain írja | a `FollowCamera` beállításain változtass |
| A kamera rángat vagy furcsán siklik | a `MainCamera` objektumon rajta maradt a `CameraFollow` vagy a bekapcsolt `DebugCameraPan` | vedd le: **⋮ > Remove Component** |
| Játék közben egyszínű sáv a háttér fölött | a `ParallaxLayer` a régi: nem adja hozzá a kamera magasságát | 9.6. pont |
| Ugyanez, de csak akkor, ha a játék nem fut | így működik: a `ParallaxLayer` csak Play módban fut | nincs teendő |
| A háttér futás közben finoman remeg | hiányzik a `[DefaultExecutionOrder(100)]` sor | 9.6. pont |
| A tűzgolyó a hős kezében lobban el | a `CameraBounds` a `Default` layeren maradt, vagy az oszlopában maradt pipa | 9.7. pont, 4–6. lépés |
| A kamera nem áll meg a pálya szélén | üres a **Bounding Shape 2D** rekesz, vagy a collider nagyobb a pályánál | 9.7. pont |
| A kamera a pálya közepén megáll, a hős kifut a képből | a `CameraBounds` kisebb a pályánál | igazítsd a **Size** és a **Position** értékét |
| A Game nézetben vonalak és egy sárga pont látszik | a Cinemachine segédrajza, mert a `FollowCamera` van kijelölve | jelölj ki mást, vagy **Game View Guides**: *Disabled* |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.9` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.9).

---

# 10. fejezet: Az első játék: lezuhanás, újraindítás

A fejezet végére a szakadéknak következménye lesz: ha a hős leesik, a pálya egy másodperc múlva elölről indul. Ez mindössze egy láthatatlan csík a pálya alatt és egy húszsoros script, mégis ettől lesz a futkározásból játék. A végén megállunk: rendet rakunk a projektben, és megírod a saját játékod tervét egy oldalon.

**Új fogalmak:** vesztési feltétel (lose condition), kill zone, `SceneManager`, `LoadScene`, jelenet újratöltése, build index, `Invoke`, `nameof`, Find References In Scene, mérföldkő (milestone), one-pager.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.9` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.9). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.9 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 10.1 Mitől játék a játék?

A hős fut, ugrik, lő, a kamera követi. Mégsem játék még: nem lehet benne hibázni. Ha a hős leesik a pálya széléről, a végtelenségig zuhan, és neked kell leállítanod a szerkesztőt.

Egy játékban a hibának **tétje** van. Azt a szabályt, amely megmondja, mikor veszít a játékos, **vesztési feltételnek** (lose condition) hívjuk; a párja a győzelmi feltétel (win condition), az majd a pálya végén lévő kapuval érkezik. A Cinderwood terve (GDD) két vesztési feltételt ír le: elfogy a hős élete, vagy a hős kiesik a pályáról. Az élet a 11. fejezet dolga. A kiesést most oldjuk meg, mert ahhoz minden megvan: trigger collider (8. fejezet), tag (4. fejezet), és a pálya, amelyet újra lehet indítani.

A megoldás a platformer játékok egyik legrégebbi fogása, a **kill zone**: egy nagy, láthatatlan érzékelő a pálya alatt. Ami beleesik, annak vége.

## 10.2 A `KillZone` objektum

1. Nyisd meg a `Level01` jelenetet. **GameObject > Create Empty**, a neve legyen `KillZone`. Maradjon a jelenet gyökerében, ne a `Level` gyereke legyen: nem a pálya egyik darabja, hanem a pálya szabálya.
2. A Transform **Position** értéke legyen (21.5, -8, 0).
3. **Add Component > Box Collider 2D.** Pipáld be az **Is Trigger** négyzetet, a **Size** legyen 120 × 2.

<p class="figure"><img class="shot" src="img/ch10-killzone.jpg" alt="A Scene nézetben a pálya alatt hosszú zöld csík, az Inspectorban a KillZone Transform és Box Collider 2D componentje" width="747"></p>

① A `KillZone` collidere: hosszú zöld csík a pálya alatt. ② Az új objektum a Hierarchy gyökerében. ③ **Position** (21.5, -8, 0). ④ **Is Trigger** bepipálva. ⑤ **Size** 120 × 2.

**Miért éppen itt, és miért ekkora?**

| Érték | Miért |
|---|---|
| Y = -8 | A kép alsó széle a 9. fejezet óta soha nem megy Y = -4.5 alá (ott van a `CameraBounds` alja). A csík teteje Y = -7-nél van: mire a hős eléri, már teljesen kiesett a képből. A játékos így azt látja, hogy a hős lezuhant, nem azt, hogy a levegőben megakadt valamin. |
| X = 21.5 | A pálya közepe (a pálya X = -10-től 53-ig tart). |
| szélesség 120 | A pálya 63 unit széles, a csík majdnem a kétszerese. A hős a pálya két végén túl is le tud esni, és zuhanás közben oldalra is sodródhat: a csíknak ott is alatta kell lennie. |
| magasság 2 | Elég vastag ahhoz, hogy egy gyorsan zuhanó test se ugorja át két fizikai lépés között. |

**Miért trigger?** Közönséges colliderként láthatatlan padló lenne: a hős megállna rajta a kép alatt, és semmi nem történne. A trigger nem állít meg semmit, csak szól, ha valaki belelóg (8.4. pont).

## 10.3 Ki esett bele?

Előbb csak figyelünk: a script kiírja, ki lépett a csíkba.

1. Az `Assets/_Project/Scripts` mappában hozz létre egy új scriptet (**Assets > Create > MonoBehaviour Script**), a neve legyen `KillZone`.
2. Írd bele:

```csharp
using UnityEngine;

public class KillZone : MonoBehaviour
{
    private void OnTriggerEnter2D(Collider2D other)
    {
        Debug.Log($"A KillZone-ba esett: {other.name}");
    }
}
```

3. Mentsd el, és tedd rá a `KillZone` objektumra (**Add Component**, a keresőbe: `KillZone`).
4. **Play.** Sétálj le a pálya bal széléről (**A**), és nézd a Console ablakot.

<p class="figure"><img class="shot" src="img/ch10-log.jpg" alt="Play mód: a Game nézetben nincs ott a hős, a Console-ban egy üzenet, az Animator paraméterei között nagy negatív VelocityY" width="747"></p>

① A Console üzenete: *A KillZone-ba esett: Player*. ② A Game nézet: a kamera megállt a pálya határán, a hős már nincs a képen. ③ Az Animator `VelocityY` paramétere: a hős még mindig zuhan, egyre gyorsabban.

Az `OnTriggerEnter2D` a 8. fejezetből ismerős: ott a tűzgolyó kérdezte meg, kihez ért hozzá. Most fordított a helyzet: a csík áll egy helyben, és a hős esik bele. A 8.5. pont négy feltétele itt is teljesül: a csík trigger, a hősön van Rigidbody 2D, a csík `Default` layere és a hős `Player` layere a Layer Collision Matrix szerint ütközhet egymással, a metódus neve pedig betűre pontos.

Állítsd le a játékot. A csíkba később más is beleeshet: egy ellenség, egy lelökött láda, egy zuhanás közben kilőtt tűzgolyó. Ezek miatt nem akarjuk újraindítani a pályát, ezért megkérdezzük, a hős érkezett-e. A hősön a 4. fejezet óta ott a `Player` tag:

```csharp
    private void OnTriggerEnter2D(Collider2D other)
    {
        // Csak a hős számít: egy tűzgolyó vagy egy leeső láda miatt nem indul újra a pálya.
        if (!other.CompareTag("Player"))
        {
            return;
        }

        Debug.Log("A hős lezuhant.");
    }
```

Ez a forma (a metódus elején kiszűrjük, ami nem érdekel, és visszatérünk) a **korai kilépés** (early return). A lényeg így nem kerül egy `if` belsejébe, és a metódus felülről lefelé olvasható: „ha nem a hős, nincs dolgunk; különben…”.

## 10.4 Újraindítás: a `SceneManager`

A jeleneteket a `SceneManager` osztály kezeli. Külön névtérben lakik, ezért a fájl elejére új `using` sor kell:

```csharp
using UnityEngine;
using UnityEngine.SceneManagement;
```

A `Debug.Log` sor helyére pedig ez kerül:

```csharp
        Scene current = SceneManager.GetActiveScene();
        SceneManager.LoadScene(current.buildIndex);
```

**`GetActiveScene`.** Visszaadja az éppen futó jelenetet. A `Scene` egy kis adatcsomag: benne van a jelenet neve (`name`), az útvonala (`path`) és a sorszáma (`buildIndex`).

**`buildIndex`.** A jelenet sorszáma a **Scene List**ben. A 2. fejezetben vetted fel a listára a `Level01` jelenetet (**File > Build Profiles > Scene List**), ott kapta a 0-s sorszámot.

**`LoadScene`.** Betölt egy jelenetet a sorszáma vagy a neve alapján; a `SceneManager.LoadScene("Level01")` ugyanezt tenné. Mi mégsem a nevet írjuk be: így a script bármelyik pályán működik, és akkor sem romlik el, ha a pályát egyszer átnevezed.

> **Fontos:** a `LoadScene` csak olyan jelenetet tud betölteni, amely szerepel a Scene Listben. Ha a `Level01` nem lenne a listán, a hős lezuhanásakor hibaüzenet jelenne meg a Console-ban, és nem történne semmi.

Mentsd a scriptet, és próbáld ki. Előtte lődd szét a ládát (**K**), aztán sétálj le a pálya széléről.

<p class="figure"><img class="shot" src="img/ch10-restarted.jpg" alt="Újraindítás után: a hős a kezdőhelyén áll, a láda a helyén van, a Hierarchy összecsukva, az Inspector üres" width="747"></p>

① A hős újra a kezdőhelyén áll. ② A szétlőtt láda megint ott van. ③ A Hierarchy összecsukódott: ezek már új objektumok. ④ Az Inspector üres, mert az az objektum, amelyet kijelöltél, megszűnt.

**Mit jelent az, hogy „újratölt”?** A `LoadScene` a jelenet minden objektumát megsemmisíti (mindegyiken lefut az `OnDestroy`, ahogy az 1. fejezetben a `Spinner` scripten láttad), aztán a jelenetfájlból mindent újra felépít, és megint lefut minden `Awake` és `Start`. Ezért került vissza a láda, és ezért áll a hős ott, ahová a szerkesztőben tetted. A pálya újraindításához nem kell egyenként visszaállítanod semmit: a jelenetfájl a pálya kezdőállapota.

Ennek ára is van: ami a jelenetben élt, az elveszett. Ha a hős gyűjtött volna tíz érmét, az is nullázódna. Egyelőre ezt akarjuk. Hogy mi maradhat meg két betöltés között (pontszám, beállítások, mentett állás), arra később külön fejezet lesz.

## 10.5 Egy pillanatnyi szünet: `Invoke`

Most a pálya abban a pillanatban indul újra, ahogy a hős eléri a csíkot. Ez túl hirtelen: a játékosnak idő kell, hogy felfogja, mi történt. Várjunk egy másodpercet.

A kész script:

```csharp
using UnityEngine;
using UnityEngine.SceneManagement;

/// <summary>
/// A pálya alatti "takarító" trigger: ha a hős beleesik, rövid szünet után újraindítja a pályát.
/// Olyan GameObjectre való, amelyen trigger collider van.
/// </summary>
public class KillZone : MonoBehaviour
{
    [Tooltip("Ennyi másodperc telik el a lezuhanás és a pálya újraindulása között.")]
    [SerializeField] private float _restartDelay = 1f;

    private void OnTriggerEnter2D(Collider2D other)
    {
        // Csak a hős számít: egy tűzgolyó vagy egy leeső láda miatt nem indul újra a pálya.
        if (!other.CompareTag("Player"))
        {
            return;
        }

        Invoke(nameof(RestartLevel), _restartDelay);
    }

    private void RestartLevel()
    {
        // Az éppen futó jelenetet töltjük be újra: minden objektuma a mentett állapotából indul.
        Scene current = SceneManager.GetActiveScene();
        SceneManager.LoadScene(current.buildIndex);
    }
}
```

Mentés után a `KillZone` objektumon megjelenik az új mező:

<p class="figure"><img class="shot" src="img/ch10-killzone-script.png" alt="A Kill Zone (Script) component az Inspectorban, Restart Delay 1" width="300"></p>

**`Invoke`.** A `MonoBehaviour` metódusa: „hívd meg ezt a metódusomat ennyi másodperc múlva”. Az első paramétere a metódus **neve szövegként**, a második a várakozás. Az újraindítás ezért külön metódusba került (`RestartLevel`): az `Invoke` csak paraméter nélküli metódust tud hívni.

**`nameof`.** Írhatnánk azt is, hogy `Invoke("RestartLevel", _restartDelay)`. Csakhogy az idézőjelek között a fordító nem ellenőriz semmit: ha elgépeled, vagy később átnevezed a metódust, a kód lefordul, csak éppen nem indul újra a pálya. A `nameof(RestartLevel)` ugyanazt a szöveget adja, de a fordító ellenőrzi, hogy létezik-e ilyen nevű metódus, és a Visual Studio átnevezéskor ezt is átírja. Ahol egy metódus vagy mező nevét szövegként kell megadni, mindig `nameof`-ot írj.

**Mi történik a várakozás alatt?** Semmi különös: a játék fut tovább, a hős zuhan a kép alatt, a kamera áll a pálya határán. Az `Invoke` a játék idejével számol: ha később szünetet építünk a játékba, és megállítjuk az időt, ez a visszaszámlálás is megáll.

Próbáld ki: a lezuhanás után egy lélegzetvételnyi csend, aztán a pálya elölről indul. A 11. fejezetben a hős életet kap, és ezt a scriptet átalakítjuk: a `KillZone` nem maga indítja majd újra a pályát, csak megöli a hőst.

<!-- pdf-page-break -->

## 10.6 Rendrakás az első mérföldkőnél

A projekt most ér az első **mérföldkőhöz** (milestone): a hős fut, ugrik, lő, meghal, és a pálya újraindul. A játékfejlesztők ezt az állapotot *first playable*-nek hívják: csúnya, rövid, de játszható. Ilyenkor érdemes megállni és rendet rakni, mielőtt újabb dolgok épülnek a tetejére. Ez nem új tananyag, hanem szokás; minden mérföldkőnél megismételjük.

**1. A játék jelenetei.** **File > Build Profiles > Scene List.** A listában pontosan a játék jeleneteinek kell állniuk: most egyetlen sor, a `_Project/Scenes/Level01`, a 0-s sorszámmal. A `Sandbox` nincs a listán, és nem is kell odakerülnie.

**2. Ami már nem kell.** A `Scripts` mappában két script maradt, amelyet a 9. fejezet óta semmi nem használ: a `DebugCameraPan` (a 2. fejezet próbakamerája) és a `CameraFollow` (a saját követő kameránk, amelyet a Cinemachine váltott le). Mielőtt törölsz valamit, győződj meg róla, hogy tényleg senki nem használja:

- A Project ablakban kattints jobb gombbal a scriptre, és válaszd a **Find References In Scene** pontot. A Hierarchy keresőmezőjébe egy `ref` címke kerül a script nevével, a lista pedig csak azokat az objektumokat mutatja, amelyeken a script rajta van. A Scene nézet a többi objektumot kiszürkíti.
- Ha a lista üres, a megnyitott jelenetben senki nem használja. A keresést a mező végén lévő **×** törli.

<p class="figure"><img class="shot" src="img/ch10-find-references.jpg" alt="Find References In Scene a KillZone scriptre: a Hierarchy keresőmezőjében ref címke, a listában egyetlen objektum, a Scene nézet kiszürkítve" width="747"></p>

A képen a próba a `KillZone` scripttel készült, amelyet használunk. ① A keresőmező a `ref` címkével; mellette az áll, hogy egy találat van. ② Az egyetlen találat: a `KillZone` objektum. ③ A Scene nézet minden mást kiszürkít. ④ A script, amelyre rákérdeztünk.

> **Vigyázz:** a keresés csak a *megnyitott* jelenetet nézi. A `Spinner` scriptre a `Level01` jelenetben üres listát kapsz, pedig a `Sandbox` használja. Az üres lista tehát kérdés, nem ítélet: gondold végig, van-e másik jelenet vagy prefab, amelyik hivatkozhat rá.

A `DebugCameraPan` és a `CameraFollow` scriptet egyik jelenet sem használja. Jelöld ki mindkettőt a Project ablakban (**Ctrl** + kattintás), és nyomd meg a **Delete** billentyűt (vagy jobb gomb, **Delete**). A szerkesztő megerősítést kér, mert az ilyen törlést a **Ctrl+Z** nem hozza vissza.

**Miért itt töröljük, és nem a Fájlkezelőben?** Mert a szerkesztő a script mellől a `.meta` fájlt is eltünteti. A Fájlkezelőben könnyű ottfelejteni.

**Nem kár értük?** Nem vesztek el: a 9. fejezet commitjában mindkettő megvan, a git bármikor visszaadja. Erre való a verziókezelés: amit a történet megőriz, azt a munkamappában nem kell „hátha még jó lesz” alapon tartogatni.

**3. Ami marad.** A `Sandbox` jelenet, a `Spinner` script, a `TestBall` prefab és a `Bouncy` anyag a homokozó holmija: kísérletezni később is fogsz. A kész játékot nem hizlalják, mert abba csak az kerül be, amire a Scene List jelenetei hivatkoznak.

**4. Üres Console.** Indítsd el a játékot, és játszd végig, amit eddig építettél: futás mindkét irányba, ugrás, rövid és hosszú ugrás, lövés mindkét irányba, a láda szétlövése, lezuhanás, újraindulás. A végén a Console legyen üres: se hiba, se figyelmeztetés.

**5. Visszaállítási próba.** A commit után (10.8. pont) klónozd a repót egy másik mappába, vagy kérd meg a padtársadat, hogy klónozza a saját gépére, és nyissátok meg a Unity Hubból. Megnyílik hiba nélkül? Elindul a `Level01`? Az első megnyitás percekig tarthat, mert a szerkesztő újraépíti a `Library` mappát. Ha valami hiányzik, az azt jelenti, hogy a gépeden megvan, de a repóba nem került be: jobb most megtudni, mint a leadás előtti estén.

## 10.7 Mérföldkő: a saját játékod egy oldalon

Eddig a Cinderwoodot építetted, lépésről lépésre. Később saját játékot készítesz, és a tervezését most kezded el: mostanra tudod, mennyi munka egy hős, aki fut, ugrik és lő, tehát meg tudod becsülni, mi fér bele egy saját projektbe.

A terv első változata egyetlen oldal, a neve **one-pager**. A stúdiókban is ezzel kezdődik minden játék: aki egy oldalon nem tudja elmondani, mit akar készíteni, az száz oldalon sem fogja.

1. Nyisd meg a jegyzet repójában a `gdd-template.md` fájlt, és mentsd egy másolatát a saját repód `docs` mappájába `gdd.md` néven.
2. Töltsd ki az **1. pontját** (One-pager), a többit hagyd üresen:

| Sor | Mit írj bele |
|---|---|
| High concept | egyetlen mondat: ki a játékos, mit csinál, mitől jó |
| Genre, Platform | műfaj; Windows, web vagy mindkettő |
| Target audience | kinek szól, mennyi ideig tart egy menet |
| Camera and view, Input | nézet és irányítás |
| Scope | hány pálya, hány ellenség, hány képesség. Légy őszinte. |
| Comparable games | két-három játék, és hogy melyikből mit veszel át |
| Design pillars | három rövid elv, amelyhez minden későbbi döntést mérni lehet |

3. Mutasd meg az oktatódnak, mielőtt bármit építenél belőle.

Mintának ott a Cinderwood terve (a játék repójában: `docs/cinderwood-gdd.pdf`): az első oldala ugyanez a táblázat, kitöltve.

> **Tanács a mérethez (scope):** a leggyakoribb hiba a túl nagy terv. Egy jól irányítható hős, egy pálya, két ellenségtípus és egy főellenség már teljes játék. Amit most egy oldalon ígérsz, azt neked kell megépítened.

## 10.8 Összefoglalás, mentés

| Objektum | Component | Szerep |
|---|---|---|
| `KillZone` | Box Collider 2D (trigger, 120 × 2), `KillZone` script | a pálya alja: ha a hős beleesik, egy másodperc múlva újraindul a pálya |

| Új eszköz | Mire jó |
|---|---|
| `SceneManager.GetActiveScene()` | az éppen futó jelenet (név, útvonal, sorszám) |
| `SceneManager.LoadScene(...)` | jelenet betöltése sorszám vagy név alapján; csak a Scene List jeleneteire működik |
| `Invoke(nameof(Metódus), idő)` | paraméter nélküli metódus hívása késleltetve |
| **Find References In Scene** | megmutatja, a megnyitott jelenetben mely objektumok használnak egy assetet |

Mentsd a jelenetet (**Ctrl+S**), és commitolj:

```
git add .
git commit -m "Chapter 10: kill zone and level restart; first milestone cleanup"
git push
```

A változások között a két törölt script és a `.meta` fájljaik is ott lesznek: a törlés is változás, azt is commitolni kell.

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti értéket.

1. **Várakozás.** A **Restart Delay** legyen 0, aztán 3. Melyik túl hirtelen, melyik idegesítő? Keresd meg azt az értéket, amelyik neked a legjobb, és indokold meg.
2. **Túl mélyen.** A `KillZone` **Position** Y értéke legyen -30. Mennyi idő telik el a lezuhanás és az újraindulás között? Miért rossz ez a játékosnak?
3. **Túl keskeny.** A collider **Size** X értéke legyen 20. Keress olyan helyet a pályán, ahol a hős leesik, és a pálya mégsem indul újra.
4. **Padló.** Vedd ki az **Is Trigger** pipát, és ess le. Hol áll meg a hős? Miért nem indul újra a pálya? (Segítség: nézd meg a metódus nevét.)
5. **Tag nélkül.** A Hierarchyban jelöld ki a `Player` objektumot, és a **Tag** legyen `Untagged`. Ess le. Mi történik, és miért? Utána állítsd vissza a `Player` taget.
6. **Ki jár még erre?** Írj a tag-ellenőrzés *elé* egy `Debug.Log` sort, amely kiírja az `other.name` értékét. Ess le, és zuhanás közben lőj néhányat (**K**). Mi kerül a Console-ba? A végén töröld a sort.
7. **Halálos szakadék.** Készíts másolatot a `KillZone` objektumról (**Ctrl+D**), a neve legyen `PitKillZone`. Tedd a pálya egyik szakadékába, közvetlenül a talaj szintje alá, és a méretét igazítsd a szakadékhoz. Miben más így a lezuhanás? Melyik változat illik jobban egy gyors tempójú játékhoz?
8. **Nehezebb: újraindítás gombbal.** Vegyél fel egy `Restart` akciót az **R** billentyűre (ahogy a 8.2. pontban a `Cast` akciót), és írj egy `LevelRestarter` scriptet, amely az `Update` metódusban figyeli, és megnyomására azonnal újratölti a jelenetet. Melyik objektumra tetted, és miért?

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | A `KillZone` a jelenet gyökerében van, a pozíciója (21.5, -8, 0). |
| ☐ | A Box Collider 2D trigger, a mérete 120 × 2, és a csík a Scene nézetben a pálya teljes hossza alatt látszik. |
| ☐ | A `KillZone` scriptben ott a `using UnityEngine.SceneManagement;` sor, az `Invoke` pedig `nameof`-fal kapja a metódus nevét. |
| ☐ | A hős a pálya mindkét végén és minden szakadékában lezuhanva újraindítja a pályát. |
| ☐ | Az újraindulás előtt körülbelül egy másodperc telik el. |
| ☐ | Újraindulás után a szétlőtt láda megint a helyén van. |
| ☐ | A Scene List egyetlen sora a `_Project/Scenes/Level01`. |
| ☐ | A `Scripts` mappában nincs `DebugCameraPan` és `CameraFollow`. |
| ☐ | A Console üres: nincs benne se hiba, se figyelmeztetés. |
| ☐ | El tudod mondani, mit csinál a `LoadScene` a jelenet objektumaival, és miért kerül vissza a láda. |
| ☐ | A saját játékod one-pagere elkészült, és az oktatód látta. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A hős lezuhan, és semmi nem történik | a `KillZone` script nincs az objektumon, vagy a csík nincs a hős alatt | nézd meg az Inspectorban és a Scene nézetben (10.2., 10.3. pont) |
| A hős megáll a kép alatt egy láthatatlan padlón | a collider nem trigger | pipáld be az **Is Trigger** négyzetet |
| A csíkba esik, mégsem indul újra | a hős tagje nem `Player`, vagy a tag neve a kódban el van gépelve | `Player` objektum, **Tag** lista; a kódban `"Player"` |
| A fordító nem ismeri a `SceneManager` vagy a `Scene` nevet | hiányzik a `using` sor | `using UnityEngine.SceneManagement;` |
| Lezuhanáskor hiba a Console-ban, a pálya nem töltődik be | a jelenet nincs a Scene Listben | **File > Build Profiles > Scene List > Add Open Scenes** (2. fejezet) |
| A pálya indulás után azonnal újraindul, újra meg újra | a `KillZone` rossz helyen van, és a hős már induláskor belelóg (például Y = 8 lett -8 helyett) | **Position** (21.5, -8, 0) |
| A pálya nagyon sokára indul újra | a `KillZone` túl mélyen van, vagy a **Restart Delay** túl nagy | Y = -8, **Restart Delay** 1 |
| A várakozás letelik, és nem történik semmi | az `Invoke` szövegként kapta a nevet, és az nem egyezik a metóduséval | `Invoke(nameof(RestartLevel), _restartDelay)` |
| Újraindulás után a Hierarchy összecsukódik, a kijelölés eltűnik | így működik: a jelenet minden objektuma új | nincs teendő |
| A **Find References In Scene** után alig látszik valami a Hierarchyban | a keresőmezőben ott maradt a `ref` szűrő | a mező végén a **×** |
| Törlés után egy objektumon hiányzó scriptre figyelmeztető component marad | olyan scriptet töröltél, amelyet valami még használt | `git restore` a törölt fájlokra (a `.meta` fájlra is), vagy vedd le a componentet |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.10` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.10).

---

# 11. fejezet: Sebzés és élet

A fejezet végére a hősnek tíz életpontja lesz. A tüske kettőt elvesz belőle, a hős ilyenkor hátralökődik és villog, és ha az élete elfogy, a pálya újraindul. A láda sem törik össze többé az első tűzgolyótól. Mindezt egyetlen `Health` script szolgálja ki: ugyanaz kerül a hősre, a ládára, és a következő fejezetekben az ellenségekre is.

**Új fogalmak:** életerő (health), sebzés (damage), veszélyforrás (hazard), interface (`IDamageable`), `TryGetComponent`, `OnTriggerStay2D`, védett idő (invulnerability), időbélyeg (`Time.time`), Sleeping Mode, C# esemény (`event`, `Action`), feliratkozás és leiratkozás (`OnEnable`, `OnDisable`), visszalökés (knockback), az Inspector Debug módja.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.10` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.10). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.10 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 11.1 Mit kér a terv?

A Cinderwood terve (GDD) ezt írja a sebzésről:

| Mi | Érték |
|---|---|
| a hős életereje | 10 |
| a tüske sebzése | 2, és visszalök |
| a tűzgolyó sebzése | 3 |
| sebzés után | a hős 0,8 másodpercig sebezhetetlen, villog, és hátralökődik |
| vesztési feltétel | az életerő elfogy, vagy a hős kiesik a pályáról |

A kiesést a 10. fejezetben megoldottuk. Most az életerő jön, és vele egy tervezési kérdés. A szereplők három csoportba sorolhatók:

| Akinek élete van | Aki sebez | Aki reagál a sebzésre |
|---|---|---|
| a hős, a láda, később az ellenségek | a tüske, a tűzgolyó, a `KillZone` | a hős villog, hátralökődik, meghal; a láda eltűnik |

A 8. fejezetben a tűzgolyó maga döntötte el, mi lesz azzal, amit eltalált: megnézte, `Breakable`-e a tagje, és ha igen, megszüntette. Egy ládával ez még működik. De ha így folytatnánk, a tűzgolyónak tudnia kellene, hogy a goblint hogyan kell megsebezni, a gombát hogyan, a főellenséget hogyan; és ugyanezt a tüskének, a botnak, a lengő rönknek is. Minden új támadás és minden új célpont az összes többit érintené.

A megoldás az, hogy szétválasztjuk a három szerepet:

- aki sebez, az csak annyit mond: „kaptál ennyi sebzést, innen”;
- akinek élete van, az maga tartja számon, és maga dönti el, mikor fogyott el;
- aki reagál, az nem a sebzést figyeli, hanem azt, amit az életerő **bejelent**.

A fejezet ezt a három lépést járja végig.

## 11.2 A szerződés: `IDamageable`

Az első lépéshez az kell, hogy a tűzgolyó bármit meg tudjon sebezni anélkül, hogy tudná, mi az. A C# erre az **interface**-t adja: egy listát arról, hogy valami **mit tud**, anélkül, hogy megmondaná, **hogyan** csinálja. Olyan, mint egy konnektor szabványa: a töltőt nem érdekli, milyen erőmű van a fal mögött, csak az, hogy a dugó beleillik.

1. Az `Assets/_Project/Scripts` mappában: **Assets > Create > Scripting > Empty C# Script**, a neve legyen `IDamageable`. (A szokott **MonoBehaviour Script** most nem jó: az interface nem component.)
2. Nyisd meg, és a teljes tartalmát cseréld le erre:

```csharp
using UnityEngine;

public interface IDamageable
{
    void TakeDamage(int amount, Vector2 sourcePosition);
}
```

**Mit jelent ez?** Aki `IDamageable`, annak van egy `TakeDamage` metódusa: meg lehet neki mondani, mennyi sebzést kapott (`amount`), és honnan (`sourcePosition`; a visszalökés irányához kell majd). Az interface-ben a metódusnak nincs törzse, csak a fejléce áll ott pontosvesszővel: a törzset az az osztály írja meg, amelyik vállalja a szerződést.

**A név.** Az interface neve nagy `I` betűvel kezdődik, utána jellemzően egy tulajdonság áll: *damageable*, vagyis sebezhető. Később lesz még ilyen: ami felvehető, ami használható.

> **Az interface nem kerül GameObjectre.** Hiába keresed az Add Component listájában: nem component, csak egy ígéret. Componentre az az osztály való, amelyik megvalósítja.

## 11.3 Az életerő: `Health`

A második lépés az a script, amelyik az életpontokat számon tartja.

1. Hozz létre egy új scriptet (**Assets > Create > MonoBehaviour Script**), a neve `Health`.
2. Az első változat:

```csharp
using UnityEngine;

public class Health : MonoBehaviour, IDamageable
{
    [SerializeField] private int _maxHealth = 3;
    [SerializeField] private bool _destroyOnDeath = true;

    private int _currentHealth;

    public bool IsDead => _currentHealth <= 0;

    private void Awake()
    {
        _currentHealth = _maxHealth;
    }

    public void TakeDamage(int amount, Vector2 sourcePosition)
    {
        if (IsDead)
        {
            return;
        }

        _currentHealth = Mathf.Max(_currentHealth - amount, 0);

        if (IsDead && _destroyOnDeath)
        {
            Destroy(gameObject);
        }
    }
}
```

**`: MonoBehaviour, IDamageable`.** Az osztály neve után most két dolog áll. Az első az ősosztály (ettől component), a második az interface, amelyet az osztály megvalósít. Ha a `TakeDamage` metódust kihagynád vagy más paraméterekkel írnád meg, a fordító szólna: aki vállalta a szerződést, annak teljesítenie kell.

**`IsDead => …`.** Csak olvasható tulajdonság rövid alakja: aki lekérdezi, mindig a nyíl utáni kifejezés pillanatnyi értékét kapja. Nem tárolunk külön „halott” jelzőt, amelyet elfelejthetnénk átállítani: az halott, akinek nulla az életereje.

**`Mathf.Max(…, 0)`.** Az életerő nem mehet nulla alá. Ha a ládának 2 pontja maradt, és 3 sebzést kap, az eredmény 0, nem -1.

**Két érték, két mező.** A `_maxHealth` a tervező beállítása, az Inspectorban látszik. A `_currentHealth` a játék közben változó érték: `private`, és nincs rajta `[SerializeField]`, mert senkinek nem kell kézzel átírnia.

### A láda

3. A Project ablakban kattints duplán a `Crate` prefabra (prefab szerkesztő mód, 8.6. pont).
4. **Add Component > Health.** A **Max Health** legyen `6`, a **Destroy On Death** maradjon bepipálva. Lépj ki a prefabból.

### A tűzgolyó

A `Firebolt` scriptben két változtatás kell. A mezők közé kerül a sebzés:

```csharp
    [SerializeField] private int _damage = 3;
```

Az `OnTriggerEnter2D` metódusban pedig a tag vizsgálata helyére ez:

```csharp
        if (other.TryGetComponent(out IDamageable target))
        {
            target.TakeDamage(_damage, transform.position);
        }
```

**`TryGetComponent`.** A `GetComponent` rokona. Megkeresi az objektumon a kért típusú componentet; ha van, beteszi az `out` után megadott változóba, és `true` értéket ad, ha nincs, `false` értéket. Keresés és ellenőrzés egy lépésben.

**Interface-t is kereshetsz.** A kacsacsőrök között most nem egy osztály, hanem az `IDamageable` áll: a Unity bármilyen componentet megtalál, amelyik megvalósítja. A tűzgolyó nem tudja, és nem is akarja tudni, hogy ládát, goblint vagy varázskaput talált-e el. Ha sebezhető, megsebzi.

A `Breakable` tagre a kódnak ezentúl nincs szüksége. A ládán maradhat, nem zavar.

5. Mentsd a scripteket, és **Play**. Lőj a ládára (**K**): az első tűzgolyó után a láda még áll, a másodikra eltűnik (6 − 3 − 3).

### Belenézni egy private mezőbe: Debug mód

A láda életereje `private` mező, az Inspector nem mutatja. Hibakereséshez mégis jó lenne látni.

6. Jelöld ki a `Crate` objektumot. Az Inspector fülének jobb szélén kattints a **⋮** gombra, és válaszd a **Debug** sort.

Az Inspector tetején megjelenik egy sáv: **Inspector mode: Debug**. Ebben a módban minden component a nyers adatait mutatja, a `private` mezőket is, szürkével: a **Health** alatt ott a **Current Health**. Indítsd el a játékot, lőj egyet, és nézd, ahogy 6-ból 3 lesz. A sáv jobb szélén az **Exit Debug** gomb visz vissza a megszokott nézetbe.

> **A Debug mód csak nézelődésre való.** Itt a Unity belső mezői is látszanak és átírhatók; amit nem ismersz, azt ne bántsd.

## 11.4 Tüskék

Jöhet az első **veszélyforrás** (hazard): valami, ami a pályán áll, és sebez, ha hozzáérsz. A csomagban nincs tüske, ezért helykitöltőt készítünk három fehér háromszögből; a formáját később bármikor lecserélheted.

1. A Hierarchyben kattints jobb gombbal a `Level` sorra: **Create Empty**. A neve legyen `Spikes`, a **Position** (2.5, -2.5, 0). (Ha nem a `Level` gyereke lett, húzd rá.) A -2.5 a talaj teteje: a `Spikes` nullpontja a fű vonalán van.
2. Jobb gomb a `Spikes` soron: **2D Object > Sprites > Triangle.** Az új háromszög a `Spikes` gyereke. A neve legyen `Spike_A`.
3. A `Spike_A` beállításai:

| Component | Beállítás | Érték |
|---|---|---|
| Transform | **Position** | (-0.5, 0.0775, 0) |
| Transform | **Scale** | (0.5, 0.5, 1) |
| Sprite Renderer | **Sorting Layer** | `World` |
| Sprite Renderer | **Order in Layer** | `-1` |

4. Készíts róla két másolatot (**Ctrl+D**): a `Spike_B` **Position** X értéke legyen `0`, a `Spike_C` értéke `0.5`.

**Honnan jön a 0.0775?** A beépített háromszög pivotja nem az alján van, hanem a súlypontjában, a magassága harmadánál. Fél méretben a háromszög alja 0,14 unittal van a pivot alatt. Ha a Position Y értéke 0 lenne, a tüske félig a földben állna; ha 0.14, akkor pontosan a fű tetején. Mi a 4. fejezetben a hős talpát két képponttal (0,0625 unittal) a fűbe engedtük, és a tüskét ugyanoda tesszük: 0.14 − 0.0625 = 0.0775. Így a tüske a fűből nő ki, nem a tetején egyensúlyoz.

**Miért -1 az Order in Layer?** A tüske és a talaj ugyanazon a sorting layeren van (`World`). Ha az Order in Layer értékük is egyezik, semmi nem mondja meg, melyik kerül a másik elé: lehet, hogy ma a fű takarja a tüske alját, holnap fordítva. A -1 kimondja, hogy a tüske a talaj **mögött** van, így a fű mindig eltakarja az alját. Ez ugyanaz a csapda, amelyről a 2. fejezet 2.4. pontja szólt („a szerkesztőben még jó volt”): ha két sprite fedi egymást, a sorrendjüket ne bízd a véletlenre.

5. Jelöld ki a `Spikes` objektumot (a szülőt): **Add Component > Box Collider 2D**.

| Beállítás | Érték |
|---|---|
| **Is Trigger** | bepipálva |
| **Offset** | X `0`, Y `0.15` |
| **Size** | X `1.5`, Y `0.3` |

A három tüske együtt 1,5 unit széles, a collider ezt fedi le a fű vonalától 0,3 unit magasságig. A tüskék hegye ennél kicsit magasabban van, és ez szándékos.

> **A játékos javára tévedj.** A sebző collider legyen egy hajszállal kisebb annál, amit a szem lát. Ha a játékos úgy látja, hogy épp nem ért hozzá a tüskéhez, de a játék szerint igen, azt igazságtalannak érzi. Fordítva soha senki nem panaszkodik.

<p class="figure"><img class="shot" src="img/ch11-spikes.jpg" alt="A Scene nézetben három fehér háromszög a füvön, a Hierarchyben a Spikes objektum három gyerekkel, az Inspectorban a Spikes Transform és Box Collider 2D componentje" width="747"></p>

① a `Spikes` a `Level` gyereke, alatta a három háromszög · ② a tüskék a fű vonalán, körülöttük a trigger zöld kerete · ③ **Is Trigger** bepipálva

### A sebző script

6. Új script `DamageOnTouch` néven:

```csharp
using UnityEngine;

public class DamageOnTouch : MonoBehaviour
{
    [SerializeField] private int _damage = 2;

    private void OnTriggerStay2D(Collider2D other)
    {
        if (other.TryGetComponent(out IDamageable target))
        {
            target.TakeDamage(_damage, transform.position);
        }
    }
}
```

7. Tedd rá a `Spikes` objektumra. A **Damage** értéke maradjon `2`.

**`OnTriggerStay2D`.** A 8. fejezetben az `OnTriggerEnter2D` metódust használtuk: az egyszer fut le, a belépés pillanatában. A `Stay` változat mindaddig újra meg újra lefut, amíg valaki a triggerben van. A tüskéhez ez illik: aki benne áll, az nem ússza meg egyetlen szúrással.

A script ugyanaz a három sor, mint a tűzgolyóban. Ez az interface haszna: a tüske sem tudja, kit szúr meg.

<p class="figure"><img class="shot" src="img/ch11-spikes-inspector.png" alt="A Spikes Inspectora: Box Collider 2D Is Trigger pipával, Offset 0 és 0.15, Size 1.5 és 0.3; alatta a Damage On Touch script, Damage 2" width="300"></p>

① **Is Trigger** · ② **Offset** és **Size** · ③ **Damage:** 2

8. Készíts a tüskéből prefabot: húzd a `Spikes` sort a Hierarchyből a Project ablak `Prefabs` mappájába.

### A hős életet kap

9. Jelöld ki a `Player` objektumot: **Add Component > Health.** A **Max Health** legyen `10`, a **Destroy On Death** pipát pedig **vedd ki**.

**Miért nem szűnik meg a hős?** A ládánál a halál egyszerű: eltűnik. A hősre viszont sok minden hivatkozik (a kamera őt követi, a scriptjei rajta futnak), és a halála után még dolgunk van vele: meg kell mutatni, hogy meghalt, aztán újra kell indítani a pályát. Hogy a halál mit jelent, azt a hősnél mi akarjuk megírni.

10. Kapcsold az Inspectort Debug módba, indítsd el a játékot, lődd szét a ládát (vagy ugord át), és sétálj a tüskék közé.

A **Current Health** egy szempillantás alatt 10-ről 0-ra esik, és ezen kívül semmi nem történik. Két baj van:

- A tüske másodpercenként ötvenszer sebez, mert a `Stay` minden fizikai lépésben lefut. A hős tizedmásodperc alatt meghal, és esélye sincs kilépni.
- A játékos semmit nem lát az egészből. A hős áll a tüskében, és nulla élettel is vígan fut tovább.

Az elsőt a védett idő oldja meg, a másodikat az események.

## 11.5 Védett idő

Szinte minden akciójátékban van egy rövid idő a sebzés után, amíg a hős nem sebezhető újra. Enélkül egyetlen hiba az összes életedbe kerülne; így viszont a hiba után kapsz egy lélegzetvételnyi időt, hogy kimenekülj. A neve **védett idő** (invulnerability; a játékosok *i-frame*-nek is hívják).

A `Health` scriptbe három új sor kerül. A mezők közé:

```csharp
    [SerializeField] private float _invulnerableTime = 0f;
```

```csharp
    private float _invulnerableUntil;
```

Az `IsDead` alá:

```csharp
    public bool IsInvulnerable => Time.time < _invulnerableUntil;
```

A `TakeDamage` pedig így változik:

```csharp
    public void TakeDamage(int amount, Vector2 sourcePosition)
    {
        if (IsDead || IsInvulnerable)
        {
            return;
        }

        _currentHealth = Mathf.Max(_currentHealth - amount, 0);

        if (IsDead)
        {
            if (_destroyOnDeath)
            {
                Destroy(gameObject);
            }

            return;
        }

        _invulnerableUntil = Time.time + _invulnerableTime;
    }
```

**Időbélyeg.** A `Time.time` a játék órája: azt mutatja, hány másodperc telt el az indulás óta. Sebzéskor felírjuk, meddig tart a védelem (`most + 0,8`), és amíg az óra ennél kevesebbet mutat, minden találat lepereg. Ez másik módszer, mint a 7. és a 8. fejezet visszaszámlálói: ott minden képkockában levontuk az eltelt időt egy számlálóból, ehhez pedig `Update` kellett. Az időbélyeghez nem kell: egyszer felírjuk, és csak akkor nézünk rá, amikor valaki rákérdez.

1. Mentsd a scriptet. A `Player` objektumon az **Invulnerable Time** legyen `0.8`. (A ládán marad 0: a ládának nem jár védelem.)
2. **Play.** Sétálj a tüskék közé, **állj meg**, és figyeld a **Current Health** értékét.

Tízből nyolc lett. Aztán… semmi. Várhatsz tíz másodpercet is, nyolc marad, pedig a védett idő rég lejárt, és a hős nyakig áll a tüskében.

### Az alvó test csapdája

Ez a Unity fizikájának egyik takarékossági fogása. Az a Rigidbody 2D, amelyik egy ideje nem mozdul, **elalszik**: a fizika nem számol vele, amíg valami fel nem ébreszti (nekimegy valami, vagy megmozdítod). Száz mozdulatlan ládánál ez rengeteg munkát megspórol. Csakhogy az alvó testről a fizika a triggereknek sem szól: az `OnTriggerStay2D` egyszerűen nem fut le többé. A mozdulatlanul álló hőst a tüske „elfelejti”.

3. A `Player` objektumon a **Rigidbody 2D** componentben a **Sleeping Mode** legyen **Never Sleep**.

| Sleeping Mode | Jelentése |
|---|---|
| **Never Sleep** | a test soha nem alszik el |
| **Start Awake** | ébren indul, és elalhat, ha megnyugszik (ez az alapérték) |
| **Start Asleep** | alva indul, és akkor ébred fel, ha valami hozzáér |

4. Próbáld ki újra: a tüskében álló hős élete most 0,8 másodpercenként csökken: 10, 8, 6, 4, 2, 0.

A hősnél ez a beállítás nem kerül semmibe: úgyis szinte mindig mozog, és csak egy van belőle. A ládákon, köveken hagyd meg az alapértéket.

> **Jegyezd meg a tünetet:** ha egy `Stay` esemény „néha nem jön”, és éppen akkor nem, amikor a szereplő áll, először a Sleeping Mode-ra gyanakodj.

## 11.6 Aki figyel, az értesül: események

Jöhet a harmadik lépés: a reakció. A hősnek hátra kell lökődnie és villognia kell. Kézenfekvő lenne ezt a `Health` scriptbe írni, a `TakeDamage` végére. Csakhogy a `Health` a ládán is ott van, és ott lesz a goblinon is: a láda nem villog, a goblin pedig másképp fog reagálni, mint a hős. Ha minden reakciót a `Health` intézne, pár fejezet múlva tele lenne „ha hős, akkor…, ha goblin, akkor…” elágazásokkal.

Fordítsuk meg. A `Health` ne tudja, ki mit csinál, ha megsérül; csak **jelentse be**, hogy megsérült. Akit érdekel, az figyel rá, és teszi a dolgát. Erre való a C# **eseménye** (event).

Gondolj a csengőre az iskolában. A csengő nem tudja, ki hallja: megszólal, és kész. A diákok kimennek szünetre, a büfés kinyit, a portás becsukja a kaput. Ha jövőre új büfés jön, a csengőhöz nem kell hozzányúlni.

A `Health` teljes, végleges változata:

```csharp
using System;
using UnityEngine;

public class Health : MonoBehaviour, IDamageable
{
    [SerializeField] private int _maxHealth = 3;
    [SerializeField] private float _invulnerableTime = 0f;
    [SerializeField] private bool _destroyOnDeath = true;

    private int _currentHealth;
    private float _invulnerableUntil;

    public event Action<Vector2> Damaged;
    public event Action Died;

    public int CurrentHealth => _currentHealth;
    public int MaxHealth => _maxHealth;
    public bool IsDead => _currentHealth <= 0;
    public bool IsInvulnerable => Time.time < _invulnerableUntil;

    private void Awake()
    {
        _currentHealth = _maxHealth;
    }

    public void TakeDamage(int amount, Vector2 sourcePosition)
    {
        if (IsDead || IsInvulnerable)
        {
            return;
        }

        _currentHealth = Mathf.Max(_currentHealth - amount, 0);

        if (IsDead)
        {
            Die();
            return;
        }

        _invulnerableUntil = Time.time + _invulnerableTime;
        OnDamaged(sourcePosition);
    }

    public void Kill()
    {
        if (IsDead)
        {
            return;
        }

        _currentHealth = 0;
        Die();
    }

    private void Die()
    {
        OnDied();

        if (_destroyOnDeath)
        {
            Destroy(gameObject);
        }
    }

    private void OnDamaged(Vector2 sourcePosition)
    {
        Damaged?.Invoke(sourcePosition);
    }

    private void OnDied()
    {
        Died?.Invoke();
    }
}
```

**`using System;`** Az `Action` típus a .NET `System` névteréből jön, nem a Unityből.

**`public event Action Died;`** Ez a csengő. Az `event` szó mondja meg, hogy eseményről van szó; az `Action` azt, hogy aki figyel rá, annak egy paraméter nélküli, `void` metódust kell adnia. Az `Action<Vector2>` ugyanez egy `Vector2` paraméterrel: a `Damaged` esemény azt is elárulja, honnan jött a sebzés.

**A név múlt idejű.** Az esemény arról szól, ami megtörtént: *Damaged* (megsérült), *Died* (meghalt). Nem parancs, hanem hír.

**`Died?.Invoke();`** Így szólal meg a csengő: az `Invoke` sorban meghív mindenkit, aki feliratkozott. A `?.` azért kell, mert ha senki nem iratkozott fel, az esemény értéke `null`, és a sima `.Invoke()` hibát dobna. A ládára senki nem figyel, ott ez a sor egyszerűen nem csinál semmit.

**`OnDamaged`, `OnDied`.** Az eseményt külön kis metódus váltja ki, a neve `On` + az esemény neve. Így a kódban egyetlen helyen dől el, hogyan szól az esemény, és a `TakeDamage` olvasható marad. Kívülről senki nem tudja megszólaltatni: az `event` szó miatt más osztály csak fel- és leiratkozhat.

**`Die` és `Kill`.** A halál most két helyről jöhet: a sebzésből, és az új `Kill` metódusból, amely a védett időtől függetlenül, azonnal öl (a 11.7. pontban a `KillZone` hívja). A közös teendő a `Die` metódusba került.

**`CurrentHealth`, `MaxHealth`.** Kívülről olvasható, de nem írható értékek. Most még senki nem használja őket; az életcsík (15. fejezet) ebből fog rajzolni.

### A `PlayerMovement` kap egy ajtót

A visszalökés annyi, hogy a hős sebességét egy pillanatra mi állítjuk be. Csakhogy a `PlayerMovement` minden fizikai lépésben felülírja a vízszintes sebességet azzal, amit a játékos nyom: a lökésünk egy ötvenedmásodpercig élne. A mozgásért felelős scriptnek kell tehát egy metódus, amellyel rövid időre el lehet venni tőle az irányítást.

A `PlayerMovement` mezői közé:

```csharp
    private float _controlLockTimer;
```

Új metódus (például az `Awake` után):

```csharp
    public void Knockback(Vector2 velocity, float duration)
    {
        _rigidbody.linearVelocity = velocity;
        _controlLockTimer = duration;
    }
```

A `FixedUpdate` metódusban pedig a vízszintes sebesség beállítása (`_rigidbody.linearVelocityX = …`) **elé**:

```csharp
        if (_controlLockTimer > 0f)
        {
            _controlLockTimer -= Time.fixedDeltaTime;
            _jumpCutRequested = false;
            return;
        }
```

Amíg a számláló tart, a `FixedUpdate` nem nyúl a sebességhez: a hőst a lökés és a gravitáció viszi. (A `_jumpCutRequested` törlése azért kell, hogy a lökés közben elengedett ugrásgomb ne vágja el utólag a következő ugrást.) Ez az első `public` metódus a hős scriptjeiben: ajtó, amelyen át más scriptek szólhatnak a mozgásnak.

### A hős reakciója: `PlayerHurt`

```csharp
using UnityEngine;

public class PlayerHurt : MonoBehaviour
{
    [SerializeField] private Vector2 _knockbackVelocity = new Vector2(6f, 8f);
    [SerializeField] private float _knockbackDuration = 0.2f;
    [SerializeField] private float _flashInterval = 0.1f;

    private Health _health;
    private PlayerMovement _movement;
    private SpriteRenderer _spriteRenderer;

    private void Awake()
    {
        _health = GetComponent<Health>();
        _movement = GetComponent<PlayerMovement>();
        _spriteRenderer = GetComponent<SpriteRenderer>();
    }

    private void OnEnable()
    {
        _health.Damaged += Health_Damaged;
    }

    private void OnDisable()
    {
        _health.Damaged -= Health_Damaged;
    }

    private void Health_Damaged(Vector2 sourcePosition)
    {
        float direction = 1f;

        if (sourcePosition.x > transform.position.x)
        {
            direction = -1f;
        }

        Vector2 velocity = new Vector2(direction * _knockbackVelocity.x, _knockbackVelocity.y);
        _movement.Knockback(velocity, _knockbackDuration);
    }

    private void Update()
    {
        if (_health.IsInvulnerable)
        {
            int phase = Mathf.FloorToInt(Time.time / _flashInterval);
            _spriteRenderer.enabled = phase % 2 == 0;
        }
        else
        {
            _spriteRenderer.enabled = true;
        }
    }
}
```

**Feliratkozás: `+=`.** A `_health.Damaged += Health_Damaged;` sor jelentése: „ha megszólal a `Damaged`, hívd meg az én `Health_Damaged` metódusomat”. Zárójel nincs a metódus neve után: nem meghívjuk, hanem átadjuk.

**Leiratkozás: `-=`.** Amit felvettél, azt add is le. Ha egy objektum megszűnik, de a feliratkozása megmarad, az esemény egy már nem létező objektum metódusát hívná, és hibát kapnál. A szabály egyszerű, és mindig ugyanaz: feliratkozás az `OnEnable` metódusban, leiratkozás az `OnDisable` metódusban. Ezt a Unity akkor hívja, amikor a component be-, illetve kikapcsol (a megszűnés előtt is).

**A feliratkozó neve.** `Health_Damaged`: kinek az eseménye, aláhúzás, melyik esemény. Ránézésre látszik róla, hogy nem mi hívjuk, hanem egy esemény.

**Az irány.** A lökés a sebzés forrásától **elfelé** visz. Ha a tüske a hőstől jobbra van, a hős balra repül; ezért kellett a `TakeDamage` második paramétere. A `_knockbackVelocity` X értéke a vízszintes, Y értéke a függőleges sebesség: a hős ívben pattan hátra.

**A villogás.** Amíg a védett idő tart, a script ki-be kapcsolja a Sprite Renderert. A `Time.time / _flashInterval` egész része tizedmásodpercenként eggyel nő; ha páros, a hős látszik, ha páratlan, nem. A villogás így két dolgot mond egyszerre a játékosnak: megsérültél, és most egy kis ideig nem eshet bajod.

1. Mentsd a scripteket, és tedd a `PlayerHurt` scriptet a `Player` objektumra. Az értékek maradhatnak: **Knockback Velocity** (6, 8), **Knockback Duration** 0.2, **Flash Interval** 0.1.
2. **Play.** Lődd szét a ládát, és fuss a tüskékbe.

<p class="figure"><img class="shot" src="img/ch11-hurt.jpg" alt="Megállított Play mód: a hős a tüskéktől balra a levegőben; az Inspector Debug módban, a Health alatt Current Health 8; az Animator ablakban Speed 6 és pozitív VelocityY" width="747"></p>

① a hős hátrafelé repül · ② a tüskék · ③ az Inspector Debug módban van · ④ **Current Health:** 8, alatta az időbélyeg, ameddig a védelem tart · ⑤ az Animator paraméterei: a hős 6-os sebességgel halad, és emelkedik

A hős a levegőben a `Player_Jump`, majd a `Player_Fall` mozdulatot mutatja: az Animator csak annyit lát, hogy a hős nincs a talajon. A sérülésnek saját mozdulata is van a varázsló képei között; azt a 12. fejezetben kötjük be.

## 11.7 A halál

Nulla életnél megszólal a `Died` esemény, de még senki nem figyel rá. A hős halálát külön script intézi:

```csharp
using UnityEngine;
using UnityEngine.SceneManagement;

public class PlayerDeath : MonoBehaviour
{
    [SerializeField] private float _restartDelay = 1f;
    [SerializeField] private Color _deadColor = new Color(0.35f, 0.35f, 0.35f, 1f);

    private Health _health;
    private PlayerMovement _movement;
    private PlayerCaster _caster;
    private Rigidbody2D _rigidbody;
    private SpriteRenderer _spriteRenderer;
    private Animator _animator;

    private void Awake()
    {
        _health = GetComponent<Health>();
        _movement = GetComponent<PlayerMovement>();
        _caster = GetComponent<PlayerCaster>();
        _rigidbody = GetComponent<Rigidbody2D>();
        _spriteRenderer = GetComponent<SpriteRenderer>();
        _animator = GetComponent<Animator>();
    }

    private void OnEnable()
    {
        _health.Died += Health_Died;
    }

    private void OnDisable()
    {
        _health.Died -= Health_Died;
    }

    private void Health_Died()
    {
        _movement.enabled = false;
        _caster.enabled = false;

        _rigidbody.linearVelocityX = 0f;

        _animator.enabled = false;
        _spriteRenderer.color = _deadColor;

        Invoke(nameof(RestartLevel), _restartDelay);
    }

    private void RestartLevel()
    {
        Scene current = SceneManager.GetActiveScene();
        SceneManager.LoadScene(current.buildIndex);
    }
}
```

**Mit csinál a `Health_Died`?** A halott hős nem fut és nem varázsol: a két script `enabled` értéke hamis lesz, ettől nem fut tovább az `Update` és a `FixedUpdate` metódusuk. (Ugyanez a pipa, amelyet az Inspectorban a component neve előtt látsz.) A hős vízszintesen megáll; függőlegesen a gravitáció viszi tovább, hogy a levegőben meghalt hős leessen. Az Animator megáll az utolsó képkockán, a hős pedig elsötétül: a `color` a sprite minden képpontját megszorozza, a sötétszürkétől a figura árnyékszerű lesz. Helykitöltő ez is, amíg a halál mozdulata el nem készül (12. fejezet).

**Az újraindítás** ismerős: szóról szóra az, amit a 10. fejezetben a `KillZone` scriptbe írtál. Most ide költözik, mert ide tartozik: a pálya nem attól indul újra, hogy valaki leesett, hanem attól, hogy **a hős meghalt**, akármitől.

1. Tedd a `PlayerDeath` scriptet a `Player` objektumra. A **Restart Delay** legyen `1`.

<p class="figure"><img class="shot" src="img/ch11-player-inspector.png" alt="A Player Inspectora: Health (Max Health 10, Invulnerable Time 0.8, Destroy On Death üres), Player Hurt (Knockback Velocity 6 és 8, Knockback Duration 0.2, Flash Interval 0.1), Player Death (Restart Delay 1, sötétszürke Dead Color)" width="300"></p>

① **Health:** 10 élet, 0,8 másodperc védett idő, a pipa üres · ② **Player Hurt** · ③ **Player Death**

### A `KillZone` leegyszerűsödik

A `KillZone` eddig maga indította újra a pályát. Mostantól csak megöli azt, ami beleesik; a többi a halott dolga. A teljes script:

```csharp
using UnityEngine;

public class KillZone : MonoBehaviour
{
    private void OnTriggerEnter2D(Collider2D other)
    {
        if (other.TryGetComponent(out Health health))
        {
            health.Kill();
        }
    }
}
```

Eltűnt belőle a tag vizsgálata, a `SceneManager`, az `Invoke` és a **Restart Delay** mező is. Cserébe többet tud: bárkit megöl, akinek élete van. Ha egyszer egy goblin esik a szakadékba, ő is meghal, és a pálya ettől nem indul újra, mert a goblin halálára más figyel majd, mint a hősére.

**Miért `Kill`, és miért nem egy nagy sebzés?** A `TakeDamage(9999, …)` a védett idő alatt leperegne: az a hős, akit egy tüske épp a szakadékba lökött, sértetlenül zuhanna a végtelenbe. A szakadék nem sebez, hanem öl; ezért kapott külön metódust.

**Miért `Health`, és miért nem `IDamageable`?** Mert a `Kill` nincs benne a szerződésben. Sebezni bármit lehet, ami sebezhető; megölni csak azt, aminek élete van.

2. Mentsd a scripteket. **Play.** Lődd szét a ládát, és menj bele ötször a tüskékbe: 8, 6, 4, 2, 0.

<p class="figure"><img class="shot" src="img/ch11-dead.jpg" alt="Play mód: a hős sötét árnyékként áll a tüskéknél; az Inspectorban az Animator, a Player Movement és a Player Caster előtt nincs pipa" width="747"></p>

① a halott hős: sötét, mozdulatlan · ② az **Animator**, a **Player Movement** és a **Player Caster** kikapcsolt

Egy másodperc múlva a pálya újraindul: a hős a kezdőhelyén áll, tíz élettel, a láda megint ott van.

3. Próbáld ki a szakadékot is: a hős lezuhan, és a pálya ugyanúgy újraindul, mint eddig. A játékos nem lát különbséget, a kódban viszont már egyetlen út vezet az újraindításhoz.

## 11.8 A teljes kép, a prefab és a commit

A fejezet scriptjeinek végleges formája a 11.2., a 11.4., a 11.6. és a 11.7. pontban áll. A mintaprojektben ugyanezek magyarázó megjegyzésekkel és minden mezőn `[Tooltip]` szöveggel szerepelnek.

Ki kivel beszél?

| Script | Hol van | Mit tud | Kiről tud |
|---|---|---|---|
| `IDamageable` | sehol (szerződés) | megmondja, mit jelent sebezhetőnek lenni | senkiről |
| `Health` | hős, láda | számolja az életet, bejelenti a sérülést és a halált | senkiről |
| `DamageOnTouch` | tüske | sebzi, ami hozzáér | csak az `IDamageable` szerződésről |
| `Firebolt` | tűzgolyó | sebzi, amit eltalál | csak az `IDamageable` szerződésről |
| `KillZone` | a pálya alatt | megöli, ami beleesik | a `Health` scriptről |
| `PlayerHurt` | hős | sérüléskor lök és villogtat | a `Health` és a `PlayerMovement` scriptről |
| `PlayerDeath` | hős | halálkor mindent leállít, és újraindítja a pályát | a `Health`, a `PlayerMovement` és a `PlayerCaster` scriptről |

Nézd meg a jobb szélső oszlopot. A `Health` senkiről nem tud, mégis mindenki rá épül; aki sebez, az nem tudja, kit sebez; aki reagál, az nem tudja, mi sebzett. A 13. fejezetben a goblin úgy kap életet, hogy ezekhez a scriptekhez hozzá sem nyúlunk.

**A prefab.** A `Player` új componentjei megint csak a jelenetbeli példányon vannak.

1. Jelöld ki a `Player` objektumot, és nyisd le az **Overrides** listát. Ott van benne a **Rigidbody 2D** (a Sleeping Mode miatt), és zöld pluszjellel a **Health**, a **Player Hurt** és a **Player Death**.
2. **Apply All.**

Kapcsold vissza az Inspectort a megszokott nézetbe (**Exit Debug**), nézz rá a Console-ra (üresnek kell lennie), mentsd a jelenetet, és commitolj:

```
git add .
git commit -m "Chapter 11: damage and health (IDamageable, Health events, spikes, knockback, death)"
git push
```

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti értéket.

1. **Mennyi védelem jár?** A hős **Invulnerable Time** értéke legyen 0.2, aztán 3. Melyik túl szigorú, melyik túl engedékeny? Mit tud megtenni a játékos három másodperc védelemmel, amit a tervező nem akart?
2. **A lökés.** Próbáld ki a **Knockback Velocity** értékét (0, 0), (15, 4) és (2, 14) beállítással, a **Knockback Duration** értékét pedig 1-gyel. Melyiknél érzed, hogy a játék elvette tőled a hőst? Mi lenne, ha a tüske egy szakadék szélén állna?
3. **A villogás üteme.** A **Flash Interval** legyen 0.03, aztán 0.3. Melyik idegesítő, melyiknél nem látszik, hogy a hős védett?
4. **Átfutni rajta.** Fuss neki a tüskéknek jobbra, és a lökés után azonnal fuss tovább jobbra. Át tudsz jutni rajtuk egyetlen sebzéssel? Hová érkezel? Hiba ez, vagy lehetőség? (Sok játékban a gyakorlott játékosok szándékosan így rövidítenek.)
5. **Az alvó hős.** Állítsd vissza a `Player` **Sleeping Mode** értékét **Start Awake**-re. Állj a tüskék közé mozdulatlanul, és figyeld a **Current Health** értékét Debug módban. Aztán lépj egy aprót. Mit látsz?
6. **Szívós láda.** A `Crate` prefab **Max Health** értéke legyen 1, aztán 7. Hány tűzgolyó kell hozzá? Számold ki előre, és utána ellenőrizd.
7. **Sebezhető, de nem él.** Készíts egy `Target` scriptet, amely megvalósítja az `IDamageable` interface-t, de nincs életereje: a `TakeDamage` metódusa csak véletlenszerű színre festi a saját Sprite Rendererét (`Random.ColorHSV()`). Tedd egy új négyzetre a pályán (collider is kell rá), és lőj rá. Mihez kellett hozzányúlnod a `Firebolt` scriptben?
8. **Nehezebb: aki a ládát gyászolja.** Írj egy `DeathLogger` scriptet, amely feliratkozik a saját GameObjectjén lévő `Health` `Died` eseményére, és kiírja a Console-ba: „Meghalt: ” és az objektum neve. Tedd a `Crate` prefabra, és lődd szét a ládát. Mikor fut le a leiratkozás?

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | Az `IDamageable` interface egyetlen metódust ír elő: `TakeDamage(int amount, Vector2 sourcePosition)`. |
| ☐ | A `Crate` prefabon van `Health` (Max Health 6, Destroy On Death bepipálva); a láda a második tűzgolyóra tűnik el. |
| ☐ | A `Spikes` prefab három háromszögből áll, a szülőn trigger Box Collider 2D és `DamageOnTouch` van, és a tüskék a fűből nőnek ki. |
| ☐ | A `Player` objektumon a `Health` értékei: 10, 0.8, a pipa üres; a Rigidbody 2D **Sleeping Mode** értéke Never Sleep. |
| ☐ | A tüske két életpontot vesz le, a hős hátralökődik és villog. |
| ☐ | A tüskében mozdulatlanul álló hős élete tovább fogy. |
| ☐ | Nulla életnél a hős elsötétül, nem irányítható, és a pálya körülbelül egy másodperc múlva újraindul. |
| ☐ | A szakadékba esve a pálya ugyanúgy újraindul; a `KillZone` scriptben nincs `SceneManager`. |
| ☐ | A Console üres. |
| ☐ | El tudod mondani, mi a különbség az `OnTriggerEnter2D` és az `OnTriggerStay2D` között, és mire való a védett idő. |
| ☐ | El tudod mondani, miért nem a `Health` script villogtatja a hőst, és mit jelent a `+=` és a `-=` egy eseménynél. |
| ☐ | A `Player` prefabra alkalmaztad a változásokat, és a fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A fordító szerint a `Health` nem valósítja meg az `IDamageable` interface-t | a `TakeDamage` neve, paraméterei vagy a `public` szó eltér | a fejléc pontosan: `public void TakeDamage(int amount, Vector2 sourcePosition)` |
| Az `IDamageable` nem tehető rá semmire | az interface nem component | nem is kell: a `Health` scriptet tedd az objektumra |
| A fordító nem ismeri az `Action` nevet | hiányzik a `using` sor | `using System;` a `Health` elején |
| A láda az első tűzgolyótól eltűnik | a `Firebolt` scriptben bent maradt a régi, taget vizsgáló rész, vagy a láda **Max Health** értéke 3 vagy kevesebb | a tag vizsgálata helyett `TryGetComponent`; Max Health 6 |
| A láda soha nem törik össze | a `Crate` prefabon nincs `Health`, vagy a **Destroy On Death** nincs bepipálva | `Crate` prefab: Health, pipa |
| A tüske nem sebez | a collider nem trigger, a `DamageOnTouch` nem a `Spikes` szülőn van, vagy a hősön nincs `Health` | 11.4. pont |
| A tüske csak egyszer sebez, pedig a hős benne áll | a hős teste elaludt | Rigidbody 2D: **Sleeping Mode**, Never Sleep |
| A hős a tüskében azonnal meghal | az **Invulnerable Time** 0 maradt | `Player`: 0.8 |
| A hős megsérül, de nem lökődik hátra | a `Knockback` hívása megtörténik, de a `FixedUpdate` azonnal felülírja a sebességet | a `_controlLockTimer` vizsgálata a vízszintes sebesség beállítása **előtt** legyen |
| A hős a sérülés után láthatatlan marad | a `PlayerHurt` `Update` metódusából hiányzik az `else` ág | az `else` ágban `_spriteRenderer.enabled = true;` |
| Sérüléskor `NullReferenceException` a Console-ban | a `PlayerHurt` vagy a `PlayerDeath` olyan objektumon van, amelyről hiányzik valamelyik keresett component | mindkét script a `Player` objektumra való, a `Health` mellé |
| A hős meghal, de a pálya nem indul újra | a `PlayerDeath` nincs a hősön, vagy a `Health` **Destroy On Death** pipája bent maradt, és a hős megszűnt | `Player`: Player Death; a pipa üres |
| A szakadékba esve nem történik semmi | a `KillZone` még a régi script, a hősön pedig nincs `Health` | 11.7. pont |
| A tüskék a levegőben lebegnek vagy a földbe süllyednek | a háromszögek Position Y értéke más | mindhárom gyereken Y `0.0775`, a `Spikes` Y értéke `-2.5` |
| A tüskék alja kilóg a fű elé | a háromszögek Order in Layer értéke nem kisebb a talajénál | mindhárom gyereken **Order in Layer** `-1` |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.11` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.11).

---

# 12. fejezet: Közelharc és akcióanimációk

A fejezet végére a varázsló a botjával is tud ütni, és minden tettének mozdulata lesz: lecsap, varázsol, megrándul, ha megsérül, és térdre rogy, ha elfogy az élete. A sebzés pedig nem a gombnyomás pillanatában történik, hanem akkor, amikor a bot a képen is odaér. Ehhez az Animator két új eszközét ismered meg: a réteget és az Animation Eventet.

**Új fogalmak:** közelharc (melee), a támadás három szakasza (felvezetés, találat, lecsengés), találati kör (hitbox), `Physics2D.OverlapCircleAll`, `LayerMask`, Trigger paraméter és `SetTrigger`, Animator-réteg (layer, Override, Weight), üres állapot, Animation Event.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.11` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.11). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.11 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 12.1 Mit kér a terv?

A Cinderwood terve (GDD) a hős két képességéről ezt írja:

| Képesség | Akció | Cooldown | Hatás |
|---|---|---|---|
| **Staff Strike** (botütés) | `Attack` | 0,4 másodperc | 2 sebzés a hős előtt, körülbelül 1,2 unit távolságig; **az animáció negyedik képkockáján talál** |
| **Firebolt** (tűzgolyó) | `Cast` | 0,5 másodperc | lövedék, 3 sebzés (8. és 11. fejezet) |

Az utolsó félmondat a fejezet lényege. Nézd meg a varázsló `Attack1` lapját (a 4. fejezetben szeletelted fel, nyolc képkocka):

| Képkocka | Mit látsz | Szakasz |
|---|---|---|
| 0, 1, 2 | a varázsló hátrahúzza, majd felemeli a botot | **felvezetés** (wind-up) |
| 3 | a bot lecsap, fehér ív húzódik utána | **találat** |
| 4, 5, 6, 7 | a bot visszatér, a varázsló kiegyenesedik | **lecsengés** (recovery) |

Minden ütés, rúgás és kardcsapás ebből a három szakaszból áll, a verekedős játékoktól a soulslike-okig. A felvezetés alatt a támadó már elszánta magát, de még nem sebez: ez az az idő, amíg az ellenfél reagálhat. A lecsengés alatt már nem sebez, de még nem szabad: ez az ára annak, hogy ütött. Egy gyors, gyenge ütésnél mindkettő rövid, egy lassú, erős csapásnál hosszú. A támadás „súlya” ebből a két számból jön.

Ebből következik a feladat: a sebzésnek a **3. képkockán** kell megtörténnie, nem a gombnyomáskor. Ha a láda már a mozdulat elején eltűnne, a játékos azt érezné, hogy a játék csal: a keze és a szeme mást mond.

A fejezet négy mozdulatot köt be:

| Mozdulat | Sprite lap | Mikor játszódik le |
|---|---|---|
| botütés | `Attack1` (8 képkocka) | az `Attack` akcióra |
| varázslás | `Attack2` (8 képkocka) | a `Cast` akcióra; a tűzgolyó a mozdulat közben indul |
| sérülés | `Hit` (4 képkocka) | amikor a hős sebzést kap |
| halál | `Death` (7 képkocka) | amikor elfogy az élete |

## 12.2 Második réteg az Animatorban

Hová tegyük a négy új állapotot? Az Animator gráfjában most négy állapot van (`Player_Idle`, `Player_Run`, `Player_Jump`, `Player_Fall`), és mind arról szól, **hogyan halad** a hős. Ütni viszont állva, futva és ugrás közben is lehet. Ha az ütést ide tennénk, minden meglévő állapotból nyíl kellene hozzá, és vissza is; ráadásul az **Any State** két átmenete (7. fejezet) az ugrás pillanatában félbeszakítaná. Négy új mozdulattal a gráf olvashatatlan lenne.

A megoldás a **réteg** (layer). Egy Animator Controllerben több állapotgép is futhat egyszerre, mindegyik a saját rétegén. A felső réteg felülírhatja azt, amit az alatta lévő mutat:

- a **Base Layer** marad, ami volt: állás, futás, ugrás, esés;
- egy új, `Actions` nevű réteg játssza le a tetteket: ütés, varázslás, sérülés, halál;
- amikor az `Actions` rétegen nem történik semmi, egy **üres állapotban** áll, és az alsó réteg látszik.

1. Jelöld ki a `Player` objektumot, és nyisd meg az **Animator** ablakot. A bal oldali sáv tetején két fül van: **Layers** és **Parameters**. Kattints a **Layers** fülre.
2. A lista fölött kattints a **+** gombra. Új sor jelenik meg: a neve legyen `Actions`.
3. Kattints az `Actions` sor jobb szélén a **fogaskerékre**. Egy kis panel nyílik:

| Beállítás | Érték | Mit jelent |
|---|---|---|
| **Weight** | `1` | mennyire érvényesül a réteg: 0 = egyáltalán nem, 1 = teljesen |
| **Blending** | **Override** | a réteg felülírja az alatta lévőt (a másik lehetőség, az **Additive**, hozzáadná) |

A többi maradjon, ahogy van.

<p class="figure"><img class="shot" src="img/ch12-layer-settings.png" alt="Az Animator ablak Layers füle két réteggel (Base Layer, Actions); az Actions réteg fogaskerekére kattintva megnyílt panelen Weight 1, Blending Override" width="560"></p>

① új réteg · ② az `Actions` réteg beállításai · ③ **Weight**: 1 · ④ **Blending**: Override

> **A Weight a fejezet leggyakoribb hibája.** Nézd meg kétszer, hogy 1-en áll-e. Nulla súllyal a réteg fut, az állapotai váltanak, az Animator ablakban minden rendben lévőnek látszik, a hősön mégsem változik semmi.

Az `Actions` réteg gráfja még üres: csak az **Any State**, az **Entry** és az **Exit** doboz áll benne. (Hogy melyik réteget látod, azt a lista kijelölt sora és a gráf fölötti felirat mutatja.)

4. Kattints a jobb gombbal a gráf üres területére: **Create State > Empty**. Az új doboz narancssárga, mert a réteg első állapota egyben az alapértelmezett is. Kattints rá, és az Inspector tetején írd át a nevét `Empty`-re. A **Motion** mezője üres (`None (Motion)`): maradjon is az.

**Mit csinál egy üres állapot?** Semmit, és éppen ez a dolga. Egy állapot, amelyhez nem tartozik clip, nem ír semmit a Sprite Renderer mezőibe, így az alatta lévő réteg képe marad érvényben. Amíg az `Actions` réteg az `Empty` állapotban áll, a hős pontosan úgy mozog, mint eddig. Indítsd el a játékot, és próbáld ki: semmi nem változott.

## 12.3 Négy új clip

Az 5. fejezetben a clipeket az Animation ablak listájából hoztad létre, és a Unity mindet betette a controllerbe, mégpedig a Base Layerre. Most más úton járunk, hogy a clipek az `Actions` rétegre kerüljenek.

1. A Project ablakban nyisd meg az `Assets/_Project/Animations/Player` mappát. **Assets > Create > Animation > Animation Clip** (vagy jobb gomb a mappában, **Create > Animation > Animation Clip**). A neve: `Player_Attack`.
2. Az Animator ablakban legyen az `Actions` réteg kijelölve. Húzd a `Player_Attack` clipet a Project ablakból a gráfra: új, szürke állapot jelenik meg a clip nevével.
3. Jelöld ki a `Player` objektumot, és az Animation ablak clipválasztó listájában válaszd a `Player_Attack` clipet. (A listában most már minden clip ott van, amely a controller bármelyik rétegén szerepel.)
4. A Project ablakban nyisd le az `Assets/ThirdParty/LuizMeloWizard` mappában az `Attack1` lapot, jelöld ki mind a nyolc sprite-ot (`Attack1_0` … `Attack1_7`), és húzd őket az idővonalra.
5. A **Samples** értéke legyen `20`.

<!-- pdf-page-break -->

Ugyanígy készítsd el a másik hármat:

| Clip | Sprite lap | Képkocka | Samples | Hossz | Ismétlődik? |
|---|---|---|---|---|---|
| `Player_Attack` | `Attack1` | 8 | `20` | 0,4 mp | mindegy |
| `Player_Cast` | `Attack2` | 8 | `16` | 0,5 mp | mindegy |
| `Player_Hit` | `Hit` | 4 | `10` | 0,4 mp | mindegy |
| `Player_Death` | `Death` | 7 | `10` | 0,7 mp | **nem** |

**Honnan jönnek a Samples értékek?** A tervből. A botütés cooldownja 0,4 másodperc, a mozdulat pedig nyolc képkocka: ha a kettő egyszerre ér véget, a hős éppen akkor üthet újra, amikor a botja visszaért. Nyolc képkocka 0,4 másodperc alatt: másodpercenként 20. A varázslásnál ugyanez: nyolc képkocka 0,5 másodperc alatt, vagyis 16. Az idő tehát a tervből indul, és a clip igazodik hozzá, nem fordítva.

**Ismétlődés.** Az első három clipnél mindegy, mert egy átmenet a végükön úgyis kilép belőlük. A halálnál nem: a hősnek térdre kell rogynia, és úgy maradnia.

6. Kattints a Project ablakban a `Player_Death` clipre, és az Inspectorban vedd ki a pipát a **Loop Time** mellől.

Az Animator ablakban most öt állapot áll az `Actions` rétegen. **Rendezd el őket**, mielőtt nyilakat húznál (7. fejezet): az **Any State** magasan, az `Empty` fölött; alatta balra a `Player_Hit`, jobbra a `Player_Death`; az `Empty` jobb oldalán egymás alatt a `Player_Attack` és a `Player_Cast`. Ugyanaz a forma, mint a Base Layeren: aki az egyiket ismeri, a másikon is eligazodik.

## 12.4 Trigger paraméterek és átmenetek

Az eddigi paramétereink **állapotot** írtak le: mekkora a sebesség, a talajon áll-e a hős. Ezeket a script minden képkockában frissíti. Az ütés más: nem állapot, hanem **esemény**. „Most ütött.” Erre való a negyedik paramétertípus, a **Trigger**: a script egyszer beállítja, és az első átmenet, amelyik felhasználja, vissza is állítja.

1. Az Animator ablak **Parameters** fülén a **+** gombbal vegyél fel négy **Trigger** paramétert: `Attack`, `Cast`, `Hurt`, `Die`. (A Trigger mellett nem jelölőnégyzet, hanem kis kör áll.)
2. Húzd meg a hét átmenetet (jobb gomb a kiinduló dobozon, **Make Transition**), és állítsd be őket:

| Honnan | Hová | Conditions | Has Exit Time | Egyéb |
|---|---|---|---|---|
| `Empty` | `Player_Attack` | `Attack` | üres | Transition Duration `0` |
| `Empty` | `Player_Cast` | `Cast` | üres | Transition Duration `0` |
| `Player_Attack` | `Empty` | nincs | **bepipálva**, Exit Time `1` | Transition Duration `0` |
| `Player_Cast` | `Empty` | nincs | **bepipálva**, Exit Time `1` | Transition Duration `0` |
| `Player_Hit` | `Empty` | nincs | **bepipálva**, Exit Time `1` | Transition Duration `0` |
| **Any State** | `Player_Hit` | `Hurt` | üres | Transition Duration `0`, **Can Transition To Self** üres |
| **Any State** | `Player_Death` | `Die` | üres | Transition Duration `0`, **Can Transition To Self** üres |

A sorrend most is számít (5. fejezet): ahol van feltétel, előbb azt vedd fel, és csak utána vedd ki a **Has Exit Time** pipáját.

<p class="figure"><img class="shot" src="img/ch12-actions-layer.png" alt="Az Animator ablak Parameters füle hét paraméterrel (az utolsó négy Trigger) és az Actions réteg gráfja: Any State, Player_Hit, Player_Death, Empty, Player_Attack, Player_Cast, a nyilak nem keresztezik egymást" width="560"></p>

① a négy Trigger paraméter · ② az `Empty` alapállapot · ③ az **Any State**, belőle a sérülés és a halál · ④ a botütés · ⑤ a varázslás

Olvasd végig a gráfot, mint egy mondatot:

- **Az `Empty` állapotból** indul az ütés és a varázslás. Ütés közben tehát nem lehet varázsolni, és fordítva: előbb vissza kell érni az `Empty` állapotba.
- **A visszaút kilépési idővel megy** (5. fejezet): az `Exit Time` 1 azt jelenti, hogy a clip a végéig lejátszódik, és csak akkor lép vissza. Feltétel nem kell hozzá.
- **A sérülés és a halál az Any State dobozból indul**, vagyis bármit félbeszakít. Akit ütés közben talál el a tüske, annak az ütése elmarad.
- **A `Player_Death` állapotból nem vezet ki nyíl.** A clip nem ismétlődik, az utolsó képkockáján megáll, és a hős úgy marad, amíg a pálya újra nem indul.

> **A Trigger megvárja a sorát.** Ha a script akkor állítja be az `Attack` triggert, amikor a réteg éppen nem az `Empty` állapotban van, a trigger nem vész el: beállítva marad, amíg egy átmenet fel nem használja. Ezért ha a varázslás vége előtt megnyomod az ütés gombját, az ütés a varázslás után rögtön elindul. A játékok ezt gyakran szándékosan használják (a 7. fejezet jump bufferének rokona). Ha nem akarod, az `Animator.ResetTrigger` metódussal törölhető.

## 12.5 Az Attack akció és a J billentyű

Az `Attack` akció a projekt akciókészletében a kezdetektől megvan (bal egérgomb, Enter, a gamepad bal oldali gombja). A 8. fejezetben a varázslatot a **K** billentyűre tettük; az ütés kerüljön mellé, a **J**-re, hogy a jobb kéz mindkettőt elérje.

1. Nyisd meg az `Assets/Settings` mappában az `InputSystem_Actions` eszközt (dupla kattintás).
2. A `Player` action mapben az `Attack` sorának jobb szélén kattints a **+** gombra: **Add Binding**.
3. Az új kötés **Path** értéke: **Listen**, nyomd meg a **J** billentyűt, és válaszd a `J [Keyboard]` sort. A **Use in control scheme** alatt pipáld be a **Keyboard&Mouse** sort.
4. **Save Asset**, és csukd be az ablakot.

## 12.6 A PlayerMelee script

A botütés külön componentbe kerül, ahogy a varázslat is (8. fejezet): **egy component, egy feladat.** Új script, a neve `PlayerMelee`:

```csharp
using UnityEngine;
using UnityEngine.InputSystem;

public class PlayerMelee : MonoBehaviour
{
    [SerializeField] private Vector2 _attackOffset = new Vector2(1.1f, 1f);
    [SerializeField] private float _attackRadius = 0.7f;
    [SerializeField] private int _damage = 2;
    [SerializeField] private float _cooldown = 0.4f;
    [SerializeField] private LayerMask _hitLayers;

    private SpriteRenderer _spriteRenderer;
    private Animator _animator;
    private InputAction _attackAction;
    private float _cooldownTimer;

    private void Awake()
    {
        _spriteRenderer = GetComponent<SpriteRenderer>();
        _animator = GetComponent<Animator>();
        _attackAction = InputSystem.actions.FindAction("Attack");
    }

    private void Update()
    {
        _cooldownTimer -= Time.deltaTime;

        if (_attackAction.WasPressedThisFrame() && _cooldownTimer <= 0f)
        {
            _animator.SetTrigger("Attack");
            _cooldownTimer = _cooldown;
        }
    }

    public void Strike()
    {
        Collider2D[] hits = Physics2D.OverlapCircleAll(GetAttackPoint(), _attackRadius, _hitLayers);

        foreach (Collider2D hit in hits)
        {
            if (hit.TryGetComponent(out IDamageable target))
            {
                target.TakeDamage(_damage, transform.position);
            }
        }
    }

    private Vector2 GetAttackPoint()
    {
        Vector2 point = transform.position;
        point.y += _attackOffset.y;

        if (_spriteRenderer != null && _spriteRenderer.flipX)
        {
            point.x -= _attackOffset.x;
        }
        else
        {
            point.x += _attackOffset.x;
        }

        return point;
    }

    private void OnDrawGizmosSelected()
    {
        Gizmos.color = Color.red;
        Gizmos.DrawWireSphere(GetAttackPoint(), _attackRadius);
    }
}
```

1. Mentsd el, és tedd a scriptet a `Player` objektumra (**Add Component**, *Player Melee*).
2. A **Hit Layers** listában pipáld be a **Default** sort (a lista elején a **Nothing** és az **Everything** áll, alattuk a layerek).
3. Play, és nyomd meg a **J** billentyűt.

A varázsló lecsap a botjával, aztán visszaáll. Próbáld ki futás és ugrás közben is. A láda mellett állva viszont hiába ütsz: a ládának semmi baja. Nézzük meg, miért.

**Az `Update` csak a mozdulatot indítja el.** A gombnyomásra két dolog történik: a `SetTrigger("Attack")` szól az Animatornak, hogy ütés következik, és elindul a cooldown. Sebzés itt nincs. A `SetTrigger` párja a már ismert `SetFloat` és `SetBool`; a paraméter nevét itt is betűre pontosan kell írni.

**A találat a `Strike` metódus dolga,** de azt még senki nem hívja meg. A 12.7. pontban megnézzük, mit csinál, a 12.8. pontban pedig azt, ki fogja meghívni.

## 12.7 A találati kör

A tűzgolyónak saját collidere van: repül, és a fizika szól neki, ha nekiment valaminek (`OnTriggerEnter2D`). A botnak nincs collidere, és nem is kell: az ütés egyetlen pillanat. Elég abban a pillanatban megkérdezni a fizikától: **mi van most a bot hegye körül?**

```csharp
Collider2D[] hits = Physics2D.OverlapCircleAll(GetAttackPoint(), _attackRadius, _hitLayers);
```

A `Physics2D.OverlapCircleAll` egy kört rajzol a megadott pont köré a megadott sugárral, és visszaadja az összes collidert, amely belelóg. A 7. fejezetben a rokonát használtad: a `Physics2D.OverlapBox` egy téglalapról mondta meg, van-e benne talaj. Ott egyetlen válasz kellett (van vagy nincs), itt mindenki kell, akit a bot elér: ezért a metódus neve `…All`, az eredménye pedig tömb.

A tömbön a `foreach` megy végig, és mindenkitől ugyanazt kérdezi, amit a 11. fejezetben a tűzgolyó és a tüske: **sebezhető vagy?** Akin van `IDamageable` (vagyis `Health`), az megkapja a sebzést; aki nem az, azzal nem történik semmi. A `PlayerMelee` nem tud ládáról, goblinról, életerőről: a 11. fejezet szerződése itt térül meg először.

**A harmadik paraméter: `LayerMask`.** A `_hitLayers` mező típusa `LayerMask`: az Inspectorban pipálható lista a projekt layereiről (a 7. fejezetben a `_groundLayer` ugyanilyen volt). A kör csak azokat a collidereket adja vissza, amelyek a bepipált layerek valamelyikén vannak. A láda a `Default` layeren áll, ezért most ez az egy pipa kell. Miért nem **Everything**?

- A hős saját kapszulája is collider, és a hősön is van `Health`. Ha a kör egyszer akkora lesz, hogy a hőst is eléri, a varázsló fejbe vágja saját magát.
- Minél kevesebb layert kérdezel, annál kevesebb dolga van a fizikának.

A 13. fejezetben az ellenségek saját layert kapnak, és az is ide kerül majd.

**Hol van a kör?** A `GetAttackPoint` ugyanúgy számol, mint a `PlayerCaster` a tűzgolyó helyével: a hős talpától az `_attackOffset` értékével előre és felfelé, és ha a hős balra néz (`flipX`), az X eltolást kivonja. Jelöld ki a `Player` objektumot a Scene nézetben: a piros kör az ütés területe.

<p class="figure"><img class="shot" src="img/ch12-gizmo.jpg" alt="Scene nézet: a kijelölt varázsló az ütés képkockáján, előtte piros kör a bot magasságában; az Inspectorban a Player Melee component: Attack Offset 1.1 és 1, Attack Radius 0.7, Damage 2, Cooldown 0.4, Hit Layers Default" width="747"></p>

① az ütés rajza (az Animation ablak előnézete a 3. képkockán áll) · ② a találati kör · ③ a **Player Melee** component · ④ **Hit Layers**: Default

A kör középpontja 1,1 unittal a hős előtt van, a sugara 0,7 unit: nagyjából ott, ahová a terv az ütést kéri. Nem követi pontosan a fehér ívet, és nem is kell. A találati terület (angolul **hitbox**) a játékokban szinte soha nem egyezik a rajzzal: egy kicsit nagyobb, egy kicsit előrébb van, hogy az ütés akkor is találjon, amikor a játékos úgy érzi, találnia kell. Hogy mekkora legyen, azt nem kiszámolni, hanem kipróbálni kell.

**A `_spriteRenderer != null` vizsgálat.** A gizmót a szerkesztő Play mód nélkül is kirajzolja, olyankor pedig az `Awake` még nem futott le, a `_spriteRenderer` üres. A vizsgálat nélkül a Console megtelne hibával, valahányszor kijelölöd a hőst.

## 12.8 Animation Event: a clip szól a scriptnek

A `Strike` kész, a kör a helyén van. Már csak az hiányzik, hogy valaki a megfelelő pillanatban meghívja. A megfelelő pillanatot pedig egyvalaki ismeri pontosan: a clip. Az **Animation Event** egy jelölő a clip idővonalán: amikor a lejátszás odaér, meghív egy metódust azon a GameObjecten, amelyiken az Animator van.

1. Jelöld ki a `Player` objektumot, és az Animation ablakban válaszd a `Player_Attack` clipet.
2. Kattints az idővonal számsorán a **3** jelre. A fehér lejátszófej odaugrik, a Scene és a Game nézetben pedig a varázsló a lecsapás képkockáján áll. (Ez előnézet: a **Preview** gomb bekapcsolt.)
3. A **Samples** mező sorának jobb végén három kis gomb áll. Kattints a jobb szélsőre: a súgója **Add event**. A számsor alatti keskeny sávban, a lejátszófejnél kis jelölő jelenik meg.
4. Kattints a jelölőre. Az Inspector címe **Animation Event** lett. A **Function** listát nyisd le: a hős scriptjei állnak benne. Válaszd ezt: **PlayerMelee > Methods > Strike ( )**.
5. Kapcsold ki az előnézetet (**Preview**).

<p class="figure"><img class="shot" src="img/ch12-event.jpg" alt="Az Animation ablakban a Player_Attack clip, a lejátszófej a 3. képkockán, alatta az esemény jelölője; az Inspectorban Animation Event, Function: PlayerMelee/Methods/Strike; a Game nézetben a varázsló lecsap" width="747"></p>

① a clip · ② **Add event** · ③ az esemény jelölője a 3. képkockán · ④ **Function**: a meghívott metódus · ⑤ figyelmeztetés az azonos nevű metódusokról (lásd lent) · ⑥ a 3. képkocka előnézete

6. Play. Állj a láda mellé, és üss háromszor.

A láda hat életpontjából az ütés kettőt-kettőt vesz le: a harmadikra eltűnik. Figyeld meg, **mikor**: nem a gombnyomásra, hanem amikor a fehér ív megjelenik.

<p class="figure"><img class="shot" src="img/ch12-strike.jpg" alt="Play mód megállítva az ütés közepén: a varázsló botja a láda fölött, fehér ívvel; az Animator ablak Actions rétegén a Player_Attack állapot fut" width="747"></p>

① a lecsapó bot · ② a láda · ③ az `Actions` rétegen a `Player_Attack` állapot fut · ④ a **Player Melee** component

**Hogyan találja meg az esemény a metódust?** A clip csak egy **nevet** tárol: `Strike`. Lejátszás közben az Animator a saját GameObjectjének scriptjein keres ilyen nevű metódust, és meghívja. Ebből három dolog következik:

- A script és az Animator **ugyanazon a GameObjecten** legyen. Nálunk mindkettő a `Player` objektumon van.
- Ha a metódust átnevezed, az esemény nem követi: a régi nevet keresi tovább, és a Console-ban hibaüzenet jelzi, hogy az eseménynek nincs fogadója (*has no receiver*). Ezt a fordító nem veszi észre, mert a név nem a kódban, hanem a clipben van.
- Ha **két script** is tartalmaz ugyanilyen nevű metódust, mindkettőé lefut. Erről szól a sárga figyelmeztetés az Inspectorban: a Unity felsorolja, mely metódusnevek szerepelnek a hős több scriptjében is (`OnEnable`, `OnDisable`, `OnDrawGizmosSelected`). Ezeket nem eseményből hívjuk, a figyelmeztetéssel tehát nincs teendő; de az eseményből hívott metódusoknak adj olyan nevet, amely a hős scriptjei között csak egyszer fordul elő.

> **Miért `public` a `Strike`?** Az esemény a `private` metódust is megtalálná. Mi mégis publikusnak írjuk, mert kívülről hívják: aki a scriptet olvassa, a `public` szóból látja, hogy a metódusnak a fájlon kívül is van gazdája. Egy `private` metódust, amelyet a kódban senki nem hív, előbb-utóbb valaki „fölöslegesként” kitöröl.

**Mit nyertünk?** A sebzés időzítése most a clipben van, nem a kódban. Ha a grafikus átrajzolja a mozdulatot, és a bot a 4. képkockán csap le, a jelölőt kell arrébb húzni, a scripthez nem kell nyúlni. És mivel a sérülés az **Any State** dobozból bármit megszakít, az a hős, akit a felvezetés közben eltalálnak, nem sebez: a lejátszás soha nem ér el a jelölőig.

## 12.9 A varázslat is megkapja a mozdulatát

A 8. fejezet végén megígértük: a tűzgolyó indulását az animációhoz igazítjuk. Az `Attack2` lapon a varázsló előrelendíti a kezét, és a 3. képkockán jelenik meg előtte a fénygömb: a tűzgolyónak ekkor és innen kell indulnia.

Nyisd meg a `PlayerCaster` scriptet, és három helyen írd át.

Új mező a többi privát mező közé, és egy új sor az `Awake` metódusba:

```csharp
    private Animator _animator;
```

```csharp
        _animator = GetComponent<Animator>();
```

Az `Update` metódusban a `Cast();` hívás helyére a trigger kerül:

```csharp
        if (_castAction.WasPressedThisFrame() && _cooldownTimer <= 0f)
        {
            _animator.SetTrigger("Cast");
            _cooldownTimer = _cooldown;
        }
```

A `Cast` metódus új nevet kap, és publikus lesz; a törzse változatlan:

```csharp
    public void ReleaseFirebolt()
    {
        // … ugyanaz, mint eddig …
    }
```

Ugyanazt csináltuk, mint a botütésnél: a gombnyomás csak a mozdulatot indítja, a tett egy metódusba került, amelyet a clip hív meg.

1. Mentsd el a scriptet. A `Player` objektumon a **Player Caster** component **Cast Offset** értékét írd át: X `1.2`, Y `1.3`. (A tűzgolyó eddig a nyugodtan álló varázsló keze elől indult; a varázslás mozdulatában a kéz előrébb és feljebb van.)
2. Az Animation ablakban válaszd a `Player_Cast` clipet, állítsd a lejátszófejet a **3** jelre, **Add event**, és a jelölő **Function** listájában: **PlayerCaster > Methods > ReleaseFirebolt ( )**.
3. Kapcsold ki az előnézetet, és Play: **K**.

<p class="figure"><img class="shot" src="img/ch12-cast.jpg" alt="Play mód megállítva a varázslás közepén: a varázsló előrenyújtott keze előtt narancssárga tűzgolyó; a Hierarchyben Firebolt(Clone); az Actions rétegen a Player_Cast állapot fut" width="747"></p>

① a varázslás mozdulata · ② a tűzgolyó a kéz előtt jelenik meg · ③ a létrejött `Firebolt(Clone)` · ④ az `Actions` rétegen a `Player_Cast` állapot fut

A tűzgolyó most a gombnyomás után egy pillanattal indul (három képkocka a 16-os ütemből: nem egészen két tizedmásodperc). Ez a varázslat felvezetése. Rövid, de érezhető: a lövésnek súlya lett, és akit közben eltalálnak, annak a varázslata elvész, a cooldown viszont elindult. Ha a késést soknak érzed, a jelölőt húzd előrébb; ha a varázslatot erősebbnek szánod, hátrébb.

## 12.10 Sérülés és halál

A két utolsó mozdulathoz az Animatorban már minden megvan, csak a két triggert kell beállítani. Ezt azok a scriptek teszik meg, amelyek a 11. fejezet óta a `Health` eseményeire figyelnek.

### A sérülés

A `PlayerHurt` scriptbe új mező, új sor az `Awake` metódusba, és egy sor a `Health_Damaged` elejére:

```csharp
    private Animator _animator;
```

```csharp
        _animator = GetComponent<Animator>();
```

```csharp
    private void Health_Damaged(Vector2 sourcePosition)
    {
        _animator.SetTrigger("Hurt");

        float direction = 1f;
        // … a visszalökés, mint eddig …
    }
```

<p class="figure"><img class="shot" src="img/ch12-hurt.jpg" alt="Play mód megállítva: a varázsló a tüskék előtt a levegőben, hátrahőkölő mozdulattal; az Actions rétegen a Player_Hit állapot fut" width="747"></p>

① a hős hátralökődik, és a sérülés mozdulatát játssza · ② az `Actions` rétegen a `Player_Hit` állapot fut

### A halál

A `PlayerDeath` a 11. fejezetben helykitöltővel dolgozott: megállította az Animatort, és elsötétítette a hőst. Most megkapja az igazi mozdulatot. Nyisd meg a scriptet:

1. Töröld a `_deadColor` és a `_spriteRenderer` mezőt, az `Awake` metódusból pedig a `_spriteRenderer = …` kezdetű sort: a hős többé nem sötétül el.
2. Vegyél fel egy új mezőt a `_caster` alá, és egy új sort az `Awake` metódusba:

```csharp
    private PlayerMelee _melee;
```

```csharp
        _melee = GetComponent<PlayerMelee>();
```

3. A `Health_Died` metódus új alakja:

```csharp
    private void Health_Died()
    {
        _movement.enabled = false;
        _caster.enabled = false;
        _melee.enabled = false;

        _rigidbody.linearVelocityX = 0f;

        _animator.SetTrigger("Die");

        Invoke(nameof(RestartLevel), _restartDelay);
    }
```

A halott hős most már ütni sem tud (a `PlayerMelee` is kikapcsol), az Animator pedig **bekapcsolva marad**, és megkapja a `Die` triggert. Mentés után a **Player Death** componentről eltűnik a **Dead Color** sor: a mezővel együtt az Inspector is elfelejti.

A hős térdre rogy, és úgy marad: a `Player_Death` clip nem ismétlődik, az állapotból pedig nem vezet ki átmenet. Egy másodperc múlva a pálya újraindul. (A mozdulat 0,7 másodperc, tehát éppen befér.)

<p class="figure"><img class="shot" src="img/ch12-dead.jpg" alt="Play mód megállítva: a varázsló a tüskék előtt térdel; az Inspectorban a Player Movement, a Player Caster és a Player Melee component pipája üres; az Actions rétegen a Player_Death állapot áll" width="747"></p>

① a hős térdre rogyott · ② a mozgás és a varázslat kikapcsolt · ③ a botütés is · ④ a `Player_Death` állapot a végén áll

Próbáld végig mindkét halált: a tüskékben (négy sebzés után az ötödik) és a szakadékban. A szakadékban a hőst nem látod, de a Console üres marad, és a pálya újraindul: a `KillZone`, a `Health` és a `PlayerDeath` közül egyiknek sem kellett megtudnia, hogy a halálnak mostantól mozdulata van.

## 12.11 A teljes kép, a prefab és a commit

Ki mit indít el?

| Mi történik | Ki szól az Animatornak | Mit csinál az `Actions` réteg | Mikor történik a tett |
|---|---|---|---|
| a játékos üt (J) | `PlayerMelee`: `SetTrigger("Attack")` | `Empty` → `Player_Attack` → `Empty` | a clip 3. képkockáján: `Strike` |
| a játékos varázsol (K) | `PlayerCaster`: `SetTrigger("Cast")` | `Empty` → `Player_Cast` → `Empty` | a clip 3. képkockáján: `ReleaseFirebolt` |
| a hős megsérül | `PlayerHurt`: `SetTrigger("Hurt")` | bármi → `Player_Hit` → `Empty` | azonnal (a lökés és a villogás a scriptben) |
| a hős meghal | `PlayerDeath`: `SetTrigger("Die")` | bármi → `Player_Death` | azonnal (a scriptek kikapcsolnak) |

A Base Layer közben végig teszi a dolgát: a `PlayerMovement` semmit nem tud az új rétegről.

A fejezet scriptjei a mintaprojektben magyarázó megjegyzésekkel és `[Tooltip]` szövegekkel szerepelnek.

**A prefab.** A `Player` változásai megint csak a jelenetbeli példányon vannak.

1. Jelöld ki a `Player` objektumot, és nyisd le az **Overrides** listát: ott van benne, ami a fejezetben a hősön változott, köztük a **Player Caster** (a Cast Offset miatt) és zöld pluszjellel a **Player Melee**.
2. **Apply All.**

(A clipek és a controller nem a prefab részei: azok önálló fájlok, a változásuk mentéskor a helyére kerül.)

Nézz rá a Console-ra, mentsd a jelenetet, és commitolj:

```
git add .
git commit -m "Chapter 12: melee and action animations (PlayerMelee, Animation Events, Actions layer, hit and death clips)"
git push
```

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti értéket.

1. **Korai és kései találat.** Húzd a `Player_Attack` clip eseményét a 0. képkockára, majd a 6.-ra, és üss a ládára. Melyik érződik csalásnak, melyik lomhának? Miért éppen a 3. a jó?
2. **Nulla súly.** Állítsd az `Actions` réteg **Weight** értékét 0-ra, és üss a láda mellett. Látod a mozdulatot? Sérül a láda? Mit mond ez arról, hogy a réteg súlya mire hat, és mire nem?
3. **Mekkora a bot?** Az **Attack Radius** legyen 0.3, aztán 1.5. Milyen messziről éred el a ládát? Az 1.5-ös körrel próbáld ki azt is, hogy a **Hit Layers** listában a **Player** layert is bepipálod. Mi történik az első ütésnél?
4. **Félbeszakított ütés.** Állj közvetlenül a tüskék elé, fuss beléjük, és a sérülés pillanatában nyomd meg az ütés gombját. Mi történik a lökés végén? (Segít a 12.4. pont doboza.)
5. **Súlyos csapás.** A `Player_Attack` clip **Samples** értéke legyen 10, a **Cooldown** pedig 0.8. Milyen lett az ütés? Mennyi sebzést adnál egy ilyen lassú csapásnak, hogy megérje használni?
6. **Örök halál.** Kapcsold vissza a `Player_Death` clipen a **Loop Time** pipát, és halj meg a tüskékben. Mit csinál a hős az újraindulásig?
7. **Beszédes esemény.** Írj a `PlayerMelee` scriptbe egy `public void Whoosh()` metódust, amely kiírja a Console-ba: „Suhint a bot”. Tegyél rá Animation Eventet a `Player_Attack` clip 2. képkockáján. (Amikor a játék hangot kap, ugyanilyen esemény szólaltatja majd meg a suhintást.)
8. **Nehezebb: kétféle ütés.** Jutalmazd a merész játékost: írd át a `Strike` metódust úgy, hogy ha a hős nincs a talajon, az ütés 3-at sebezzen. Honnan tudja meg a `PlayerMelee`, hogy a hős a talajon áll-e? (Kétféleképpen is megtudhatja: az Animatortól vagy a `PlayerMovement` scripttől. Melyik a tisztább?)

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | Az Animator Controllerben két réteg van: `Base Layer` és `Actions`; az `Actions` súlya 1, a keverése Override. |
| ☐ | Az `Actions` réteg alapértelmezett állapota az üres `Empty`; mellette négy állapot áll, és a nyilak nem keresztezik egymást. |
| ☐ | Négy Trigger paraméter van: `Attack`, `Cast`, `Hurt`, `Die`. |
| ☐ | A `Player_Attack` clip Samples értéke 20, a `Player_Cast` clipé 16; a `Player_Death` nem ismétlődik. |
| ☐ | A **J** billentyűre a hős lecsap a botjával; a láda a harmadik ütésre tűnik el, és akkor sérül, amikor a bot odaér. |
| ☐ | A **K** billentyűre a hős varázsmozdulatot tesz, a tűzgolyó a mozdulat közben, a keze elől indul. |
| ☐ | A tüskében a hős a sérülés mozdulatát játssza, hátralökődik és villog. |
| ☐ | Nulla életnél a hős térdre rogy, úgy marad, és a pálya körülbelül egy másodperc múlva újraindul. |
| ☐ | A Console üres. |
| ☐ | El tudod mondani, mi a támadás három szakasza, és miért nem a gombnyomáskor sebez a bot. |
| ☐ | El tudod mondani, mi a különbség a Bool és a Trigger paraméter között, és mire való az üres állapot. |
| ☐ | A `Player` prefabra alkalmaztad a változásokat, és a fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A **J** billentyűre semmi nem történik | az `Attack` akción nincs J kötés, vagy nem mentetted az akciókészletet | Input Actions Editor: 12.5. pont, **Save Asset** |
| Az Animator ablakban a `Player_Attack` állapot lefut, de a hős nem mozdul | az `Actions` réteg **Weight** értéke 0 | a réteg fogaskereke: Weight `1` |
| A hős megdermed az első képkockán, amint elindul a játék | az `Actions` réteg alapértelmezett állapota nem az `Empty`, hanem valamelyik clip | jobb gomb az `Empty` dobozon: **Set as Layer Default State** |
| A hős nem áll, nem fut, csak az új mozdulatokat tudja | az `Empty` állapot **Motion** mezőjében clip van | az `Empty` állapot Motion mezője legyen üres |
| A mozdulat lejátszódik, de a láda nem sérül | a clipen nincs Animation Event, vagy a **Hit Layers** listában semmi nincs bepipálva | 12.8. pont; Hit Layers: Default |
| Hibaüzenet a Console-ban: az eseménynek nincs fogadója (*has no receiver*) | a metódus neve a scriptben más, mint az eseményben, vagy a script nem a `Player` objektumon van | a jelölő **Function** listájában válaszd ki újra a metódust |
| A láda a gombnyomás pillanatában sérül | a `Strike` hívása az `Update` metódusban maradt | az `Update` csak a triggert állítja be |
| Az ütés vagy a varázslás újra és újra lejátszódik | a visszavezető átmenetről hiányzik a **Has Exit Time** | `Player_Attack` → `Empty`: Has Exit Time bepipálva, Exit Time `1` |
| A mozdulat vége elmosódik, vagy késve áll vissza | a **Transition Duration** nem 0 | mind a hét átmeneten 0 |
| A sérülés mozdulata remeg, vagy az első képkockán áll | az Any State átmeneten bent maradt a **Can Transition To Self** | vedd ki mindkét Any State átmenetnél |
| A tűzgolyó a gombnyomásra azonnal megjelenik, mozdulat nélkül | a `PlayerCaster` `Update` metódusa még a régi metódust hívja | 12.9. pont |
| A varázsló mozdul, de tűzgolyó nincs | a `Player_Cast` clipen nincs esemény, vagy a metódus neve nem `ReleaseFirebolt` | 12.9. pont, 2. lépés |
| A tűzgolyó a varázsló mellkasából indul | a **Cast Offset** a régi értéken maradt | `Player`: Cast Offset X `1.2`, Y `1.3` |
| A halott hős feláll, vagy újra és újra összeesik | a `Player_Death` clipen bent maradt a **Loop Time** | a clip Inspectorában vedd ki a pipát |
| `NullReferenceException` a `PlayerDeath` scriptben a halál pillanatában | a `PlayerMelee` nincs a hősön | **Add Component**: Player Melee |
| Sárga figyelmeztetés az Animation Event Inspectorában azonos nevű metódusokról | a hős több scriptjében is van `OnEnable`, `OnDisable` | nincs teendő (12.8. pont) |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.12` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.12).

---

# 13. fejezet: Az első ellenség és a szünet

A fejezet végére a pályán goblin járőrözik: fordul a szakadék szélén, észrevesz, megtorpan, aztán rád ront. Ha hozzád ér, sebez; ha te találod el, megrándul, és a harmadik botütésre összeesik. Közben megtanulod, hogyan lehet egy viselkedést **állapotgépként** megírni kódban. A fejezet végén a játék megkapja az első szünetét is: az **Esc** megállítja az időt.

**Új fogalmak:** ellenség, találati test (hurtbox), járőrözés (patrol), észlelési zóna (detection zone), perem (ledge), állapotgép kódban (state machine), `enum`, `switch`, `[Header]` csoportok ismét, `Physics2D.OverlapBox` és `OverlapCircle` mint érzékelő, `Rigidbody2D.simulated`, szünet, `Time.timeScale`, action map ki- és bekapcsolása.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.12` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.12). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.12 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 13.1 Mit kér a terv?

A Cinderwood terve (GDD) az első ellenségről ezt írja:

| Ellenség | Élet | Sebzés | Viselkedés |
|---|---|---|---|
| **Goblin** | 6 | 2 (érintésre) | Egy platformon járőrözik. Ha a játékos az észlelési zónájába lép, felé fordul, 0,35 másodpercig megtorpan (felvezetés), aztán rohamoz, amíg a játékos el nem hagyja a zónát, vagy a goblin a platform szélére nem ér. |

És mellé egy rajzot:

```
           a hős a zónába lép           0,35 mp letelt
  [Patrol] ------------------> [WindUp] --------------> [Charge]
      ^                                                     |
      |        a hős elhagyja a zónát, vagy perem jön       |
      +-----------------------------------------------------+

  bármelyik állapot --elfogy az élet--> [Dead]
```

Ilyen rajzot láttál már: az 5. fejezetben az Animator ablakban. Dobozok és nyilak; a doboz egy **állapot**, a nyíl egy **átmenet**, és a goblin egyszerre mindig pontosan egy dobozban van. Ez az **állapotgép** (state machine). Az Animator állapotgépe azt döntötte el, melyik *mozdulat* látszik. Ez a mostani azt dönti el, mit *csinál* a goblin, és ezt már nem ablakban rajzoljuk, hanem kódban írjuk meg.

Miért jó így gondolkodni? Próbáld meg a goblin viselkedését egyetlen mondatban, „ha…, akkor…, kivéve ha…” szerkezettel elmondani. Három „kivéve” után belegabalyodsz. Az állapotgépnél elég két kérdés: **melyik állapotban mit csinál**, és **mitől lép át egy másikba**. A kettő külön megválaszolható, és a rajzról leolvasható.

A tervhez képest egy állapottal több lesz. A 12. fejezetben a hős megrándult, ha megsérült; a goblinnak is jár ennyi, különben a játékos nem látja, hogy talált. Öt állapotunk lesz:

| Állapot | Mit csinál | Mitől lép tovább |
|---|---|---|
| `Patrol` (járőr) | lassan sétál, a peremnél és a falnál megfordul | ha meglátja a hőst: `WindUp` |
| `WindUp` (felvezetés) | áll, a hős felé néz | 0,35 másodperc után: `Charge` |
| `Charge` (roham) | gyorsan fut egyenesen előre | ha a hős kikerül a zónából, vagy perem jön: `Patrol` |
| `Hurt` (sérülés) | hátracsúszik, pirosan felvillan | 0,3 másodperc után: `Patrol` |
| `Dead` (halott) | összeesik, nem mozdul | soha; másfél másodperc múlva eltűnik |

A felvezetés ismerős a 12. fejezetből: a goblin elszánta magát, de még nem támad. Ez az a harmad másodperc, amíg a játékos reagálhat: elugorhat, vagy megüthet. **Felvezetés nélkül az ellenség igazságtalan.**

## 13.2 A goblin képei

| | |
|---|---|
| Csomag | **Monsters Creatures Fantasy** |
| Szerző | LuizMelo |
| Honnan | `luizmelo.itch.io/monsters-creatures-fantasy` |
| Fájl | `Monsters_Creatures_Fantasy.zip` |
| Licenc | CC0 (közkincs) |

Ugyanaz a rajzoló, mint a varázslónál, ezért a két figura stílusa illik egymáshoz. A csomagban négy szörny van (goblin, gomba, repülő szem, csontváz); most a `Goblin` mappa öt képe kell:

| Fájl | Mozdulat | Képkockák |
|---|---|---|
| `Idle.png` | áll | 4 |
| `Run.png` | fut | 8 |
| `Take Hit.png` | találat éri | 4 |
| `Death.png` | összeesik | 4 |
| `Attack.png` | üt | 8 |

Minden képkocka 150 × 150 képpont, és a goblin ebből nagyjából 36 képpont magas. Az `Attack` lapot is behozzuk, de ebben a fejezetben nem kötjük be: a mi goblinunk a testével sebez.

Vedd fel a csomagot a `CREDITS.md` fájlba:

```
| Monsters Creatures Fantasy | LuizMelo | https://luizmelo.itch.io/monsters-creatures-fantasy | CC0 |
```

1. A Project ablakban hozd létre az `Assets/ThirdParty/LuizMeloMonsters/Goblin` mappát, és hozd be az öt képet (2.2. pont).
2. Jelöld ki mind az ötöt, és az Inspectorban állítsd be, ahogy a 4.2. pontban a varázslónál, **egy különbséggel**:

| Beállítás | Érték |
|---|---|
| **Sprite Mode** | Multiple |
| **Pixels Per Unit** | **32** |
| **Filter Mode** | Point (no filter) |
| **Compression** | None |

3. **Apply.**

**Miért 32, ha a varázsló 48-at kapott?** A 4. fejezetben azt mondtuk: a Pixels Per Unit a te döntésed arról, mekkora legyen valami a világban. Számoljunk újra. A goblin 36 képpont magas. 48-as értékkel 36 / 48 = 0,75 unit lenne: a hős térdéig érne, és a tűzgolyó, amely a hős kezének magasságában repül, elsuhanna a feje fölött. 32-es értékkel 36 / 32 ≈ **1,1 unit**: valamivel magasabb egy csempénél, a hős mellkasáig ér. Ekkora ellenfelet jól látni, el lehet találni, és át lehet ugrani. Ráadásul a goblin képpontjai így pontosan akkorák, mint a talajéi.

4. Szeleteld fel mind az öt lapot a **Sprite Editor** ablakban, ahogy a 4.3. pontban: **Slice**, majd

| Mező | Érték |
|---|---|
| **Type** | Grid By Cell Size |
| **Pixel Size** | X `150`, Y `150` |
| **Pivot** | Custom |
| **Pivot Unit Mode** | Pixels |
| **Custom Pivot** | X `75`, Y `49` |

**Slice**, **Apply**. A lapok alatt annyi sprite-nak kell lennie, amennyit a fenti táblázat mutat (4, 8, 4, 4, 8).

A pivot megint a talp: a goblin lába a képkocka aljától 49 képpontra áll, a teste vízszintesen a képkocka közepén (75) van. Mivel mind az öt lap ugyanazt a pivotot kapja, a figura a mozdulatok között nem fog ugrálni.

> **Két `Idle_0` a projektben.** A sprite a lap nevéről kapja a nevét, ezért a goblin álló képkockái ugyanúgy `Idle_0`, `Idle_1`… nevűek, mint a varázslóéi. A Unity nem keveri össze őket, mert nem a név, hanem a fájl azonosítja a képet. Te viszont összekeverheted, ha névre keresel. Ebben a fejezetben a képeket mindig a `LuizMeloMonsters/Goblin` mappából húzd be.

## 13.3 Két új layer: Enemy és EnemyAttack

Mielőtt a goblin a pályára lép, el kell dönteni, kivel ütközik. Gondold végig, mit szeretnénk:

- a goblin **álljon meg a talajon**, mint a hős;
- a hős tűzgolyója **találja el** a goblint;
- a goblin és a hős **ne lökdösse egymást**: ha a goblin teste szilárd akadály lenne, a roham egyszerűen eltolná a hőst a platformról, vagy a hős a goblin fejére állhatna;
- a goblin **érintése sebezzen**.

Az utolsó kettő ellentmondani látszik: ne ütközzenek, de az érintés számítson. A megoldás két külön collider két külön layeren: a goblin **teste** a talajjal és a hős támadásaival ütközik, a hőssel nem; a goblin **sebző zónája** egy trigger, amely csak a hőst látja.

1. Nyisd meg a **Tags and Layers** oldalt (**Edit > Project Settings > Tags and Layers**, vagy az Inspector **Layer** listájának **Add Layer…** pontja), és vegyél fel két új layert: a **User Layer 9** neve legyen `Enemy`, a **User Layer 10** neve `EnemyAttack`.

<p class="figure"><img class="shot" src="img/ch13-layers.png" alt="A Tags and Layers oldal Layers listája: User Layer 3 Ground, 6 Player, 7 PlayerAttack, 8 CameraBounds, 9 Enemy, 10 EnemyAttack" width="560"></p>

> **Szürke sor a Console-ban.** Az `EnemyAttack` begépelése közben a mezőben egy pillanatra az `Enemy` szó áll, ami már foglalt név, ezért a Console egy szürke sort kaphat: *Default GameObject BitMask: Enemy already registered*. Nem hiba; **Clear**.

2. Az új layer alapból **mindennel** ütközik, a 9. fejezet `CameraBounds` határával is. Nyisd meg a **Physics 2D** oldal **Layer Collision Matrix** fülét (8.3. pont), és vedd ki a pipát ezekből a párokból:

| Pár | Miért nem ütközik |
|---|---|
| Enemy / Player | a testek ne lökdössék egymást |
| Enemy / CameraBounds | a kamera határa csak a kamerának szól |
| Enemy / EnemyAttack | a goblin ne sebezze saját magát és a társait |
| EnemyAttack / minden, **kivéve** a Player | a sebző zóna csak a hőst lássa |

Az `EnemyAttack` sorában és oszlopában tehát egyetlen pipa marad: a **Player** mellett.

<p class="figure"><img class="shot" src="img/ch13-matrix.png" alt="A Physics 2D oldal Layer Collision Matrix táblája a két új layerrel: az EnemyAttack oszlopában egyetlen pipa áll, a Player sorában; az Enemy nem ütközik a Player és a CameraBounds layerrel" width="400"></p>

A táblában az új layerek a bal szélső két oszlopot és az alsó két sort kapták. Az `EnemyAttack` oszlopában egyetlen pipa maradt (a **Player** sorában), az `Enemy` oszlopából pedig a **Player** és a **CameraBounds** sor pipája hiányzik.

A végeredmény, összefoglalva:

| | Ground | Player | PlayerAttack | Enemy |
|---|---|---|---|---|
| **Enemy** (a goblin teste) | ütközik | nem | ütközik (a tűzgolyó eltalálja) | ütközik (két goblin nem megy át egymáson) |
| **EnemyAttack** (a sebző zóna) | nem | **ütközik** | nem | nem |

## 13.4 A goblin a pályán

1. A Hierarchyben hozz létre egy üres objektumot a jelenet gyökerében (ott, ahol a `Player` is van): a neve `Goblin`, a **Layer** `Enemy`, a **Position** X `12`, Y `-2.5`. Ez a `Ground_B` talaj közepe, a fű szintjén.
2. Add hozzá a componenteket, és állítsd be őket:

| Component | Beállítás |
|---|---|
| **Sprite Renderer** | Sprite: a goblin `Idle_0` képe (húzd be a `LuizMeloMonsters/Goblin` mappából); Sorting Layer: `Characters`; Order in Layer: `-1` |
| **Rigidbody 2D** | Body Type: Dynamic; Gravity Scale: `3`; Collision Detection: Continuous; Sleeping Mode: Never Sleep; Interpolate: Interpolate; Constraints: **Freeze Rotation Z** bepipálva |
| **Capsule Collider 2D** | Offset: X `0`, Y `0.6625`; Size: X `0.7`, Y `1.2`; Direction: Vertical |
| **Health** | Max Health: `6`; Invulnerable Time: `0`; **Destroy On Death: üres** |

A Rigidbody 2D ugyanazokat az értékeket kapja, mint a hősé (4., 7. és 11. fejezet): a gravitáció ugyanúgy hat rá, és nem borul fel. A **Health** a 11. fejezet scriptje, változtatás nélkül: ezért írtuk meg általánosra. A **Destroy On Death** pipát azért vesszük ki, mert a goblin nem azonnal tűnik el, hanem előbb lejátssza a halálát; az eltüntetést a saját scriptje intézi.

**Order in Layer: -1.** A goblin és a hős ugyanazon a Sorting Layeren áll. Ha az Order in Layer értékük is egyezne, a 2.4. pont csapdájába sétálnánk: a Unity nem ígéri meg, melyiket rajzolja előre. A `-1` eldönti: amikor a goblin átszalad a hősön, a hős látszik elöl.

**A kapszula számai.** Az Offset Y értéke a hősnél megismert gondolat (4.6. pont): a kapszula alja 2 képponttal (2 / 32 = 0,0625 unit) a talp fölött van, így a goblin lába egy hajszálnyit a fűbe süllyed, és nem a fű tetején lebeg. A kapszula magassága viszont **nagyobb, mint a rajzolt figura**: 1,2 unit az 1,1 helyett. Ez szándékos. A tűzgolyó alja a talaj fölött nagyjából 1,1 unit magasan repül (a **Cast Offset** Y értéke 1,3, a golyó sugara 0,2), vagyis éppen csak súrolja a goblin feje búbját. Ha a kapszula pontosan akkora lenne, mint a rajz, a lövés hol találna, hol nem, és a játékos ezt igazságtalannak érezné.

> **A találati test nem a rajz.** Az a collider, amelyet a támadások eltalálhatnak, a figura **találati teste** (hurtbox). A játékok ritkán szabják pontosan a rajzra: az ellenségé inkább egy kicsit nagyobb (a játékos örül, ha a „majdnem” találat is talál), a hősé inkább egy kicsit kisebb (a „majdnem” sebzés ne sebezzen). A játékos a szemével mér, nem vonalzóval; a kétes helyzet dőljön el az ő javára.

3. A goblin kap egy gyereket a sebző zónának. Jobb gomb a `Goblin` objektumon: **Create Empty**, a neve `TouchDamage`, a **Layer** `EnemyAttack`.
4. A `TouchDamage` objektumra tegyél **Box Collider 2D** componentet, és pipáld be az **Is Trigger** négyzetet. Offset: X `0`, Y `0.65`; Size: X `0.6`, Y `1`. Add hozzá a 11. fejezet **Damage On Touch** scriptjét, a **Damage** legyen `2`.

A tüskék óta ismerős felállás: trigger collider és `DamageOnTouch`. A tüske állt, ez most a goblinnal együtt mozog, mert a gyereke. A sebző zóna egy kicsit **kisebb** a goblin testénél: ugyanaz az elv, mint az előbb, csak a másik irányból. Aki épphogy elsuhan a goblin mellett, az ne sérüljön.

> **Miért külön gyerekobjektum?** Egy GameObjectnek egy layere van. A goblin testének az `Enemy`, a sebző zónájának az `EnemyAttack` layeren kell lennie, ez egy objektumon nem megy. A gyerek a szülővel mozog, de a layere a sajátja.

### Négy mozdulat

A clipek úgy készülnek, ahogy az 5. fejezetben a hőséi.

1. Hozd létre az `Assets/_Project/Animations/Goblin` mappát.
2. Jelöld ki a `Goblin` objektumot, és az Animation ablakban kattints a **Create** gombra. A clip neve `Goblin_Idle`, a helye az új mappa. A Unity megint négy dolgot tett egyszerre (5.2. pont): létrehozta a clipet és a `Goblin` nevű Animator Controllert, a clipet betette alapállapotnak, a goblinra pedig **Animator** componentet tett.
3. Húzd az `Idle` lap négy sprite-ját (`Idle_0` … `Idle_3`, a goblin mappájából) az idővonalra, és a **Samples** értéke legyen `8`.
4. A másik három clipet a clipválasztó lista **Create New Clip…** pontjával hozd létre (5.3. pont; figyeld, melyik mappát kínálja fel a mentési ablak):

| Clip | Sprite lap | Képkocka | Samples | Hossz | Ismétlődik? |
|---|---|---|---|---|---|
| `Goblin_Idle` | `Idle` | 4 | `8` | 0,5 mp | igen |
| `Goblin_Run` | `Run` | 8 | `12` | 0,67 mp | igen |
| `Goblin_Hit` | `Take Hit` | 4 | `12` | 0,33 mp | mindegy |
| `Goblin_Death` | `Death` | 4 | `8` | 0,5 mp | **nem** |

5. Kattints a Project ablakban a `Goblin_Death` clipre, és az Inspectorban vedd ki a pipát a **Loop Time** mellől: a goblin essen össze, és maradjon fekve.

A sérülés hossza megint a tervből jön (12.3. pont): a `Hurt` állapot 0,3 másodpercig tart, a mozdulat négy képkocka. Négy képkocka 0,3 másodperc alatt másodpercenként 13 lenne; a 12 a hozzá legközelebbi szokásos érték.

<!-- pdf-page-break -->

### Az Animator

Az Animator ablakban most négy állapot áll egy rakáson. A goblinnak **egy réteg elég**: a hősnek azért kellett a második (12.2. pont), mert futás és ugrás közben is üthet. A goblin egyszerre egy dolgot csinál.

1. **Rendezd el az állapotokat**, mielőtt nyilakat húznál: bal oldalt fent az **Any State**; tőle jobbra egymás alatt a `Goblin_Death`, a `Goblin_Hit` és a `Goblin_Idle`; a `Goblin_Idle` bal oldalán az **Entry**, a jobb oldalán a `Goblin_Run`. Így egyik nyíl sem keresztezi a másikat.
2. A **Parameters** fülön vegyél fel három paramétert: `Speed` (**Float**), `Hurt` és `Die` (**Trigger**).
3. Húzd meg az öt átmenetet, és állítsd be őket. Ahol van feltétel, előbb azt vedd fel, és csak utána vedd ki a **Has Exit Time** pipáját (5. fejezet).

| Átmenet | Conditions | Has Exit Time | Egyéb |
|---|---|---|---|
| `Goblin_Idle` → `Goblin_Run` | `Speed` Greater `0.1` | üres | Transition Duration `0` |
| `Goblin_Run` → `Goblin_Idle` | `Speed` Less `0.1` | üres | Transition Duration `0` |
| **Any State** → `Goblin_Hit` | `Hurt` | üres | Transition Duration `0`, **Can Transition To Self** üres |
| **Any State** → `Goblin_Death` | `Die` | üres | Transition Duration `0`, **Can Transition To Self** üres |
| `Goblin_Hit` → `Goblin_Idle` | nincs | **bepipálva**, Exit Time `1` | Transition Duration `0` |

<p class="figure"><img class="shot" src="img/ch13-animator.png" alt="A Goblin controller az Animator ablakban: Parameters fül három paraméterrel (Speed, Hurt, Die); a gráfon Any State, Goblin_Death, Goblin_Hit, Goblin_Idle, Goblin_Run, a nyilak nem keresztezik egymást" width="560"></p>

① a három paraméter · ② **Any State** → `Goblin_Death`, ha `Die` · ③ **Any State** → `Goblin_Hit`, ha `Hurt` · ④ a sérülés a végén visszalép az álló mozdulatba · ⑤ állás és futás között a `Speed` dönt

Ismerős minden darabja: az alsó sor az 5. fejezet (állás és futás a `Speed` szerint), a felső kettő a 12. fejezet (sérülés és halál az Any State dobozból). A `Goblin_Death` állapotból itt sem vezet ki nyíl.

Indítsd el a játékot. A goblin áll a platformon, és az álló mozdulatát játssza; ha odamész hozzá, átmész rajta, és közben sebződsz: 2 élet, lökés, villogás, ahogy a tüskénél. A tűzgolyó eltalálja, de még semmi nem történik vele (a `Health` számol, csak senki nem figyel rá). Ideje mozgásba hozni.

<!-- pdf-page-break -->

## 13.5 Járőrözés: séta a peremig

Először csak az első állapot: a goblin sétál, és megfordul, mielőtt leesne vagy falnak menne. Ehhez „szeme” kell: három kis érzékelő pont.

| Pont | Hol van | Mit kérdez |
|---|---|---|
| talp | a goblin lába alatt | állok valamin? |
| perem | előtte, a talaj szintje alatt | van előttem talaj? |
| fal | előtte, derékmagasságban | van előttem fal? |

A 7. fejezetben a hős talpa alatti keretet a `Physics2D.OverlapBox` vizsgálta. Itt a rokonát használjuk: a `Physics2D.OverlapCircle` egy pont körüli kis körben keres collidert a megadott layeren. Ha talál, visszaadja; ha nem, `null` az eredmény.

Hozd létre a `Goblin` scriptet (`Assets/_Project/Scripts`), és írd bele az első változatot:

```csharp
using UnityEngine;

public class Goblin : MonoBehaviour
{
    [Header("Mozgás")]
    [SerializeField] private float _patrolSpeed = 2f;

    [Header("Talaj és fal")]
    [SerializeField] private Vector2 _ledgeCheckOffset = new Vector2(0.5f, -0.2f);
    [SerializeField] private Vector2 _wallCheckOffset = new Vector2(0.5f, 0.5f);
    [SerializeField] private float _checkRadius = 0.1f;
    [SerializeField] private LayerMask _groundLayer;

    private Rigidbody2D _body;
    private SpriteRenderer _spriteRenderer;
    private Animator _animator;
    private float _direction = 1f;

    private void Awake()
    {
        _body = GetComponent<Rigidbody2D>();
        _spriteRenderer = GetComponent<SpriteRenderer>();
        _animator = GetComponent<Animator>();
    }

    private void Update()
    {
        if (IsBlocked(_direction))
        {
            _direction = -_direction;
        }

        _spriteRenderer.flipX = _direction < 0f;
        _animator.SetFloat("Speed", Mathf.Abs(_body.linearVelocity.x));
    }

    private void FixedUpdate()
    {
        Move(_patrolSpeed);
    }

    private void Move(float speed)
    {
        _body.linearVelocity = new Vector2(_direction * speed, _body.linearVelocity.y);
    }

    private bool IsBlocked(float direction)
    {
        Vector2 position = transform.position;
        Vector2 feetPoint = position + new Vector2(0f, _ledgeCheckOffset.y);
        Vector2 ledgePoint = position + new Vector2(direction * _ledgeCheckOffset.x, _ledgeCheckOffset.y);
        Vector2 wallPoint = position + new Vector2(direction * _wallCheckOffset.x, _wallCheckOffset.y);

        bool isGrounded = Physics2D.OverlapCircle(feetPoint, _checkRadius, _groundLayer) != null;
        bool hasGroundAhead = Physics2D.OverlapCircle(ledgePoint, _checkRadius, _groundLayer) != null;
        bool hasWallAhead = Physics2D.OverlapCircle(wallPoint, _checkRadius, _groundLayer) != null;

        bool isAtLedge = isGrounded && !hasGroundAhead;

        return isAtLedge || hasWallAhead;
    }

    private void OnDrawGizmosSelected()
    {
        Vector2 position = transform.position;

        Gizmos.color = Color.cyan;
        Gizmos.DrawWireSphere(position + new Vector2(0f, _ledgeCheckOffset.y), _checkRadius);
        Gizmos.DrawWireSphere(position + new Vector2(_direction * _ledgeCheckOffset.x, _ledgeCheckOffset.y), _checkRadius);
        Gizmos.DrawWireSphere(position + new Vector2(_direction * _wallCheckOffset.x, _wallCheckOffset.y), _checkRadius);
    }
}
```

Tedd a scriptet a `Goblin` objektumra, és a **Ground Layer** mezőben pipáld be a **Ground** layert (7. fejezet: *Nothing* mellett a goblin semmit nem lát).

Nézzük a részeit:

- **`_direction`**: `1` jobbra, `-1` balra. Minden, ami iránytól függ (a sebesség, a tükrözés, az érzékelők helye), ezzel a számmal szoroz.
- **`Move`**: ugyanaz a gondolat, mint a hősnél a 6. fejezetben, csak a bemenet helyén az irány áll. A vízszintes sebességet mi írjuk, a függőlegeset meghagyjuk a gravitációnak. (A hősnél a `linearVelocityX` tulajdonsággal csak az egyik összetevőt írtuk át; itt az egész sebességvektort adjuk meg, a régi függőleges értékkel. A kettő ugyanazt teszi.)
- **`SetFloat("Speed", …)`**: a 6. fejezet sora. Az Animator ebből tudja, hogy az álló vagy a futó mozdulat kell.
- **`IsBlocked`**: a három érzékelő. A perem feltétele két részből áll: **alattam van talaj, előttem nincs**. Ha csak annyit kérdeznénk, „van előttem talaj?”, a levegőben lévő goblin (például amikor a pályára pottyan, vagy egy ütés a perem fölé löki) minden képkockában megfordulna.
- **`OnDrawGizmosSelected`**: a 7. és a 12. fejezetből ismerős. Jelöld ki a goblint, és a Scene nézetben megjelenik a három kék kör. Az érzékelők helyét ne fejben számold: nézd meg.

Play. A goblin futó mozdulattal elsétál a platform széléig, megfordul, elsétál a másikig, megfordul. Nem esik le, és ha falat teszel elé, attól is visszafordul.

> **Tipikus hiba: a goblin egy helyben toporog.** Ha a perem érzékelője túl magasan van (a talaj fölött), soha nem talál talajt, a goblin mindig peremet lát, és képkockánként megfordul. Jelöld ki a goblint, és nézd meg a kék köröket: a peremfigyelő körnek a talaj felszíne **alá** kell érnie.

## 13.6 Állapotgép kódban: `enum` és `switch`

Jöhet a többi állapot. Először nevet adunk nekik. A C# **`enum`** típusa pontosan erre való: felsorolás, amelynek az értékei nevek.

```csharp
    private enum State
    {
        Patrol,
        WindUp,
        Charge,
        Hurt,
        Dead
    }
```

A `State` innentől típus, mint az `int` vagy a `bool`, csak éppen öt értéke van, és mindegyiknek neve. Egy `State` típusú változó egyszerre egyet tárol közülük:

```csharp
    private State _state = State.Patrol;
    private float _stateTimer;
```

> **Miért nem öt `bool`?** Megtehetnéd: `_isPatrolling`, `_isWindingUp`, `_isCharging`… De öt `bool` harminckét kombinációt enged meg, és ebből csak öt értelmes. Semmi nem tiltja, hogy a goblin egyszerre legyen járőr és halott. Az `enum` változó egyszerre egy értéket tárol: a lehetetlen helyzetet le sem lehet írni vele.

A `_stateTimer` az állapot órája: visszafelé számol, és az állapotok arra használják, amire kell (a felvezetés hosszára, a sérülés idejére).

Az állapotváltás egyetlen metódus dolga lesz:

```csharp
    private void ChangeState(State newState, float duration)
    {
        _state = newState;
        _stateTimer = duration;
    }
```

Most apróságnak tűnik. Az értelme az, hogy **egy helyen** történik a váltás: ha később minden váltásnál szeretnél valamit (hangot, `Debug.Log` sort a hibakereséshez), egyetlen sort írsz ide.

### A `switch`

Az `Update` minden képkockában megnézi, melyik állapotban van a goblin, és az annak megfelelő metódust hívja. Ezt megírhatnád `if`, `else if` lánccal, de a C#-ban van rá külön szerkezet, a **`switch`**:

```csharp
    private void Update()
    {
        _stateTimer -= Time.deltaTime;

        switch (_state)
        {
            case State.Patrol:
                UpdatePatrol();
                break;
            case State.WindUp:
                UpdateWindUp();
                break;
            case State.Charge:
                UpdateCharge();
                break;
            case State.Hurt:
                UpdateHurt();
                break;
        }

        _spriteRenderer.flipX = _direction < 0f;
        _animator.SetFloat("Speed", Mathf.Abs(_body.linearVelocity.x));
    }
```

A `switch` a zárójelben lévő értéket nézi, és arra a `case` ágra ugrik, amelyik egyezik vele; a `break` zárja le az ágat. A `Dead` állapotnak nincs ága: a halott goblin nem dönt semmiről.

A `FixedUpdate` ugyanígy, csak ott a mozgás van (6. fejezet: a döntés az `Update`, a fizika a `FixedUpdate` dolga):

```csharp
    private void FixedUpdate()
    {
        switch (_state)
        {
            case State.Patrol:
                Move(_patrolSpeed);
                break;
            case State.WindUp:
                Move(0f);
                break;
            case State.Charge:
                Move(_chargeSpeed);
                break;
        }
    }
```

Olvasd össze a 13.1. pont táblázatával: járőrként lassan megy, felvezetéskor áll, rohamkor gyorsan megy. A `Hurt` és a `Dead` állapotban a script nem ír sebességet: a sérült goblint a lökés viszi, a halott nem mozdul.

### Az észlelés

A goblin egy téglalapban „lát”: ez az észlelési zóna. Megint a `Physics2D.OverlapBox`, de most a **Player** layerre szűrve:

```csharp
    [Header("Észlelés")]
    [SerializeField] private Vector2 _detectionOffset = new Vector2(0f, 0.75f);
    [SerializeField] private Vector2 _detectionSize = new Vector2(8f, 1.5f);
    [SerializeField] private LayerMask _playerLayer;
```

```csharp
    private Collider2D FindPlayer()
    {
        Vector2 center = (Vector2)transform.position + _detectionOffset;
        return Physics2D.OverlapBox(center, _detectionSize, 0f, _playerLayer);
    }
```

A zóna 8 unit széles és másfél unit magas: a goblin mindkét irányban 4 unitra lát el, de csak a saját szintjén. Aki a feje fölött ugrik át egy magasabb platformra, azt nem veszi észre.

### Az állapotok

```csharp
    private void UpdatePatrol()
    {
        Collider2D player = FindPlayer();

        if (_stateTimer <= 0f && player != null)
        {
            float directionToPlayer = 1f;

            if (player.transform.position.x < transform.position.x)
            {
                directionToPlayer = -1f;
            }

            if (!IsBlocked(directionToPlayer))
            {
                _direction = directionToPlayer;
                ChangeState(State.WindUp, _windUpTime);
                return;
            }
        }

        if (IsBlocked(_direction))
        {
            _direction = -_direction;
        }
    }

    private void UpdateWindUp()
    {
        if (_stateTimer <= 0f)
        {
            ChangeState(State.Charge, 0f);
        }
    }

    private void UpdateCharge()
    {
        if (FindPlayer() == null || IsBlocked(_direction))
        {
            ChangeState(State.Patrol, _restTime);
        }
    }
```

A hozzájuk tartozó mezők a **Mozgás** csoportba kerülnek, a `_patrolSpeed` alá:

```csharp
    [SerializeField] private float _chargeSpeed = 5f;
    [SerializeField] private float _windUpTime = 0.35f;
    [SerializeField] private float _restTime = 1f;
```

Három dolgot érdemes észrevenni:

- **A goblin a felvezetés elején dönti el az irányt, és roham közben nem fordul.** Ha a hős átugorja, a goblin elrohan alatta. Ez szándékos: a játékos így tud tenni valamit a roham ellen. Az az ellenség, amelyik roham közben is követ, elől nem lehet kitérni.
- **A roham után pihenő jön** (`_restTime`). A `ChangeState(State.Patrol, _restTime)` az órát egy másodpercre állítja, és a `Patrol` csak akkor figyel a hősre, ha az óra lejárt. E nélkül a perem szélén álló goblin azonnal újra észrevenné a hőst, megtorpanna, rohamozna, megint a peremnél találná magát: egy helyben rángatózna. A pihenő a játékosnak is jó: ez a goblin sebezhető pillanata.
- **Ha a hős felé perem vagy fal van, a goblin nem indul el** (`!IsBlocked(directionToPlayer)`). A szomszéd platformon álló hőst látja, de nem ugrik utána a szakadékba.

Írd be az új részeket a scriptbe (az `Update` és a `FixedUpdate` az új, `switch`-es változatra cserélődik), a Scene nézethez pedig az `OnDrawGizmosSelected` elejére a zóna sárga kerete:

```csharp
        Gizmos.color = Color.yellow;
        Gizmos.DrawWireCube(position + _detectionOffset, _detectionSize);
```

Az Inspectorban a **Player Layer** mezőben pipáld be a **Player** layert.

**Képernyőkép:** a kijelölt goblin a Scene nézetben az érzékelőivel

<p class="figure"><img class="shot" src="img/ch13-gizmo.jpg" alt="Scene nézet: a kijelölt goblin a talajon, körülötte a sárga észlelési zóna, a lábánál a kék érzékelő körök; az Inspectorban a Layer Enemy és a Goblin script mezői csoportokban; alul az Animator a goblin gráfjával" width="747"></p>

① a sárga keret az észlelési zóna · ② a kék körök: a talp alatt, és a goblin előtt lent (perem) és fent (fal) · ③ **Layer**: Enemy · ④ a `Goblin` script mezői csoportokban (a negyedik csoport a 13.7. pontban készül el)

Play. Sétálj a goblin platformjára. Amikor a sárga keretbe érsz, a goblin feléd fordul, megtorpan, aztán rád ront, átszalad rajtad (közben sebez), a perem előtt megáll, megfordul, és egy másodpercig úgy sétál, mintha ott sem lennél.

**Képernyőkép:** roham (a játék a szerkesztő Pause gombjával megállítva)

<p class="figure"><img class="shot" src="img/ch13-charge.jpg" alt="Play mód megállítva: a goblin futó mozdulattal a varázsló felé rohan; az Animator ablakban a Goblin_Run állapot aktív; az Inspectorban a goblin Position X értéke törtszám" width="747"></p>

① a goblin rohamoz a hős felé · ② az Animatorban a `Goblin_Run` állapot fut (kék csík) · ③ a **Position** X értéke lépésről lépésre változik: rohamban másodpercenként 5 unit

## 13.7 Sérülés és halál

A goblin `Health` componentje a 11. fejezet óta két eseményt kínál: `Damaged` és `Died`. A hősnél a `PlayerHurt` és a `PlayerDeath` iratkozott fel rájuk; a goblinnál maga a `Goblin` script, mert a sérülés és a halál itt az állapotgép két állapota.

Új mező, és az `Awake` új sora:

```csharp
    private Health _health;
```

```csharp
        _health = GetComponent<Health>();
```

Fel- és leiratkozás, ahogy a 11. fejezetben:

```csharp
    private void OnEnable()
    {
        _health.Damaged += Health_Damaged;
        _health.Died += Health_Died;
    }

    private void OnDisable()
    {
        _health.Damaged -= Health_Damaged;
        _health.Died -= Health_Died;
    }
```

A negyedik mezőcsoport:

```csharp
    [Header("Sérülés és halál")]
    [SerializeField] private float _hurtTime = 0.3f;
    [SerializeField] private float _hurtKnockback = 6f;
    [SerializeField] private Color _hurtColor = new Color(1f, 0.5f, 0.5f);
    [SerializeField] private float _corpseTime = 1.5f;
```

És a két eseménykezelő, a sérülés állapotának metódusával:

```csharp
    private void UpdateHurt()
    {
        if (_stateTimer <= 0f)
        {
            _spriteRenderer.color = Color.white;
            ChangeState(State.Patrol, 0f);
        }
    }

    private void Health_Damaged(Vector2 sourcePosition)
    {
        float awayDirection = 1f;

        if (sourcePosition.x > transform.position.x)
        {
            awayDirection = -1f;
        }

        _direction = -awayDirection;
        _body.linearVelocity = new Vector2(awayDirection * _hurtKnockback, _body.linearVelocity.y);
        _spriteRenderer.color = _hurtColor;
        _animator.SetTrigger("Hurt");
        ChangeState(State.Hurt, _hurtTime);
    }

    private void Health_Died()
    {
        ChangeState(State.Dead, 0f);

        _body.linearVelocity = Vector2.zero;
        _body.simulated = false;

        _spriteRenderer.color = Color.white;
        _animator.SetTrigger("Die");
        Destroy(gameObject, _corpseTime);
    }
```

- **A sérülés bármelyik állapotot félbeszakítja**, a rohamot is: az esemény kívülről jön, és egyszerűen átváltja az állapotot. Ezért éri meg rohamozó goblint megütni. A sérült goblin a találat forrásától elfelé csúszik, de **felé fordul** (`_direction = -awayDirection`): tudja, honnan kapta.
- **A sérülés után `Patrol` jön, pihenő nélkül** (`ChangeState(State.Patrol, 0f)`): ha a hős még a zónában van, a goblin azonnal újra felvezet. Aki megütötte, annak ez alatt a harmad másodperc alatt kell döntenie: üt még egyet, vagy kitér.
- **`_body.simulated = false`**: a halott goblin teste kikerül a fizikából. Nem esik, nem ütközik, és a gyerekének sebző zónája sem működik tovább: a tetem nem sebez. A `Destroy(gameObject, _corpseTime)` másfél másodperc múlva eltünteti.

- **A sérülést két jel mutatja egyszerre: a szín és a mozdulat.** A `SetTrigger("Hurt")` elindítja a `Goblin_Hit` clipet, a `_hurtColor` pedig pirosra színezi a figurát, amíg a `Hurt` állapot tart. A gyors harcban a szín az, amit a játékos a szeme sarkából is észrevesz. Halálkor a szín visszaáll fehérre, és a `SetTrigger("Die")` a `Goblin_Death` clipet indítja.

### A bot is találja el

Próbáld ki: a tűzgolyó sebzi a goblint, a bot nem. A 12. fejezetben megígértük az okát: a `PlayerMelee` találati köre csak a **Hit Layers** mezőben megadott layereken keres, és ott most csak a `Default` áll.

1. Jelöld ki a `Player` objektumot, és a **Player Melee** componenten nyisd le a **Hit Layers** listát. Pipáld be az **Enemy** layert is; a mezőben ez áll: *Default, Enemy*.

Play. Két tűzgolyó (3 + 3) vagy három botütés (2 + 2 + 2) végez a goblinnal; vegyesen: egy tűzgolyó és két ütés. Minden találatnál pirosra vált, megrándul és hátracsúszik, a végén összeesik, és másfél másodperc múlva eltűnik.

<p class="figure"><img class="shot" src="img/ch13-hurt.png" alt="A Game nézet: a varázsló botja lesújt, előtte a pirosra színeződött goblin a sérülés mozdulatában" width="560"></p>

> **Alacsony célpont.** A tűzgolyó csak azért találja el a goblint, mert a 13.4. pontban a találati testét a golyó magasságáig húztuk. Egy ennél alacsonyabb ellenség fölött a lövés átrepülne, és csak a bot érné el. Ez nem feltétlenül hiba: később, amikor a hős guggolni is megtanul, éppen erre épül majd néhány pályarész.

## 13.8 Szünet

A játékban most már van, aki bánt. Ideje, hogy a játékos megállíthassa az időt, ha csörög a telefon. A szünet gombos panelje a 15. fejezetben készül el (a HUD-dal együtt); most a lényeg jön: az **Esc** megállítja és újraindítja a játékot.

### Az akció

1. Nyisd meg az akciókészletet (**Edit > Project Settings > Input System Package**), és a **Player** map alatt vegyél fel egy új akciót, ahogy a 8.2. pontban a `Cast` akciót: a neve `Pause`, az **Action Type** Button.
2. Két kötést kap: **Escape** (billentyűzet) és **Start** (gamepad). **Save Asset.**

### Az idő megállítása

A Unityben az idő sebessége egyetlen szám: a **`Time.timeScale`**. Az értéke alapból `1`. Ha `0.5`, minden fele sebességgel megy; ha `0`, az idő áll: a fizika nem lép, a `Time.deltaTime` nulla, az animációk megállnak, az `Invoke` órája sem jár.

Mi **nem** áll meg? Az `Update` továbbra is lefut minden képkockában (csak éppen nulla idő telik el közben), és a bemenetet is megkapja. Ez jó hír, különben a szünetet nem lehetne feloldani. És rossz hír is, mindjárt meglátod, miért.

A szünet nem a hősé és nem a goblié: a játéké. Az ilyen, egész játékra vonatkozó scripteknek szokás egy külön, üres objektumot adni.

1. A Hierarchyben hozz létre egy üres objektumot a jelenet gyökerében, a neve `GameManager`, a Position (0, 0, 0).
2. Hozd létre a `PauseController` scriptet, és tedd rá:

```csharp
using UnityEngine;
using UnityEngine.InputSystem;

public class PauseController : MonoBehaviour
{
    private InputAction _pauseAction;
    private bool _isPaused;

    public bool IsPaused => _isPaused;

    private void Awake()
    {
        _pauseAction = InputSystem.actions.FindAction("Pause");
    }

    private void Update()
    {
        if (_pauseAction.WasPressedThisFrame())
        {
            SetPaused(!_isPaused);
        }
    }

    public void SetPaused(bool isPaused)
    {
        _isPaused = isPaused;

        if (_isPaused)
        {
            Time.timeScale = 0f;
        }
        else
        {
            Time.timeScale = 1f;
        }
    }
}
```

Play. Fuss, ugorj, és a levegőben nyomd meg az **Esc** billentyűt: a hős megáll a levegőben, a goblin lépés közben megdermed. Még egy **Esc**, és minden megy tovább.

(A `SetPaused` azért `public`, mert a 15. fejezet panelének *Folytatás* gombja is ezt hívja majd.)

### A csapda: a szünet alatt is megy a bemenet

Állítsd meg a játékot úgy, hogy a hős jobbra néz, és a szünet alatt nyomd meg az **A**, majd a **J** billentyűt.

A hős megfordult, és felvette az ütés első képkockáját. Ha most folytatod a játékot, lecsap, pedig a szünet alatt nyomtad meg a gombot. Mi történt?

- A `PlayerMovement` `Update` metódusa a szünet alatt is fut: beolvassa a bemenetet, és átírja a `flipX` értékét.
- A `PlayerMelee` `Update` metódusa is fut: beállítja az `Attack` triggert. Az Animator átvált az ütés állapotába, de mivel az idő áll, az első képkockán megdermed; folytatáskor végigjátssza.

A `timeScale` tehát az **időt** állítja meg, nem a **scripteket**. Javíthatnánk úgy, hogy minden scriptbe beírjuk: „ha szünet van, ne csinálj semmit”. Ez minden új scriptnél újabb sor, és egyszer biztosan kimarad. Van jobb: ne a scripteket hallgattassuk el, hanem a **bemenetet**.

Az akciók az akciókészletben csoportokban, **action map**ekben vannak; a hős minden akciója a `Player` mapben él. Egy map egyetlen hívással kikapcsolható, és akkor a benne lévő akciók nem jeleznek semmit: a `ReadValue` nullát ad, a `WasPressedThisFrame` hamisat.

Egészítsd ki a scriptet:

```csharp
    private InputActionMap _playerMap;
```

Az `Awake`-be:

```csharp
        _playerMap = InputSystem.actions.FindActionMap("Player");
```

A `SetPaused` két ága:

```csharp
        if (_isPaused)
        {
            Time.timeScale = 0f;
            _playerMap.Disable();
            _pauseAction.Enable();
        }
        else
        {
            Time.timeScale = 1f;
            _playerMap.Enable();
        }
```

És a script végére:

```csharp
    private void OnDestroy()
    {
        Time.timeScale = 1f;
        _playerMap.Enable();
    }
```

- **`_playerMap.Disable()`** az egész mapet kikapcsolja, benne a `Pause` akciót is. Ezért kell rögtön utána a **`_pauseAction.Enable()`**: ezt az egyet visszakapcsoljuk, különben a szünetből nem lehetne kilépni.
- **Az `OnDestroy` rendet rak.** A `Time.timeScale` és az akciók állapota nem a jelenethez tartozik, hanem az egész játékhoz: jelenetváltáskor megmarad. Most még nincs olyan helyzet, amelyben a jelenet szünet közben cserélődne le, de lesz: amikor a szünetpanelről újra lehet kezdeni a pályát, vagy vissza lehet lépni a főmenübe, pontosan ez történik. Ha a `GameManager` akkor úgy tűnne el, hogy az idő áll, és a bemenet ki van kapcsolva, az új jelenet is így indulna. Aki átállít valamit, ami túléli őt, az állítsa is vissza.

Próbáld ki újra: szünet, **A**, **J**, **K**. Semmi nem történik. **Esc**: a játék ott folytatódik, ahol abbahagytad, és a hős nem csap le magától.

## 13.9 A teljes kép, a prefab és a commit

A `Goblin` script három pontban (13.5–13.7.) épült fel. A részek sorrendje a kész fájlban: az `enum`; a mezők négy csoportban; `Awake`, `OnEnable`, `OnDisable`; `Update` és `FixedUpdate`; a négy állapot metódusa; `ChangeState`, `Move`, `FindPlayer`, `IsBlocked`; a két eseménykezelő; végül az `OnDrawGizmosSelected`. Ha elvesztél a darabok között, a teljes fájl megnézhető a mintaprojektben: [`Goblin.cs` a `v0.13` címkén](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.13/Assets/_Project/Scripts/Goblin.cs).

A fejezet scriptjei a mintaprojektben magyarázó megjegyzésekkel és `[Tooltip]` szövegekkel szerepelnek.

**A goblin prefabja.** Húzd a `Goblin` objektumot a Hierarchyből az `Assets/_Project/Prefabs` mappába. A következő goblin már egy mozdulat: behúzod a prefabot a pályára.

**A hős prefabja.** A `Player` **Hit Layers** mezője megint csak a jelenetbeli példányon változott: **Overrides**, **Apply All**.

Nézz rá a Console-ra, mentsd a jelenetet, és commitolj:

```
git add .
git commit -m "Chapter 13: first enemy and pause (Goblin state machine, Enemy layers, PauseController)"
git push
```

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti értéket.

1. **Igazságtalan goblin.** A **Wind Up Time** legyen 0, aztán 1. Melyiknél nincs esélyed reagálni? Melyiknél unalmas a harc? Mit üzen a játékosnak a felvezetés hossza az ellenség erejéről?
2. **Fáradhatatlan goblin.** A **Rest Time** legyen 0. Állj a goblin platformjának szélére, és figyeld, mit csinál a roham végén. Miért?
3. **Rövidlátó és sasszemű.** A **Detection Size** X értéke legyen 3, aztán 20. Hogyan változik a harc? A 20-as értéknél állj a szomszéd platformra: elindul feléd a goblin? Melyik sor felel ezért a scriptben?
4. **Leszédül.** A **Ledge Check Offset** X értéke legyen 0. Mit csinál a goblin a platform szélén? Miért kell az érzékelőnek a goblin *előtt* lennie?
5. **Lassított felvétel.** A `PauseController` scriptben írd át ideiglenesen a `0f` értéket `0.2f`-re, és nyomd meg az Esc billentyűt harc közben. Mire lehetne ezt egy játékban használni? Írd vissza.
6. **Őrjárat.** Húzz be még két goblint a prefabból: egyet a `Ground_C` talajra, egyet egy platformra. Mindegyik a saját platformján járőrözik? Mi történik, ha kettőt teszel ugyanarra a platformra?
7. **Naplózd az állapotot.** Írj a `ChangeState` metódus elejére egy `Debug.Log` sort, amely kiírja a régi és az új állapotot (`_state + " -> " + newState`). Játssz egy harcot, és olvasd vissza a Console-ból, mi történt. Egyezik a 13.1. pont rajzával? A végén töröld a sort.
8. **Mekkora legyen?** Állítsd a goblin öt lapjának **Pixels Per Unit** értékét 48-ra (**Apply**), és indítsd el a játékot. Eltalálja a tűzgolyó? Mit kellene még átírnod, hogy a kisebb goblin is jól működjön? Állítsd vissza 32-re.
9. **Nehezebb: gyáva goblin.** Vegyél fel egy hatodik állapotot `Flee` néven: ha a goblin élete 2-re vagy az alá csökken, a sérülés után ne járőrözzön, hanem két másodpercig fusson a hőstől elfelé (a peremnél álljon meg). Hány helyen kellett a scripthez nyúlnod? (A `Health` `CurrentHealth` tulajdonsága megmondja, mennyi élete maradt.)

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | Van `Enemy` és `EnemyAttack` layer; a goblin teste az elsőn, a `TouchDamage` gyereke a másodikon van. |
| ☐ | A Layer Collision Matrixban az `EnemyAttack` sorában csak a `Player` pipa maradt, és az `Enemy` nem ütközik a `Player` és a `CameraBounds` layerrel. |
| ☐ | A goblin öt lapja 32-es Pixels Per Unit értékkel, 150 × 150-es rácsra, (75, 49) pivottal van szeletelve. |
| ☐ | A goblinnak négy clipje és saját Animator Controllere van három paraméterrel (`Speed`, `Hurt`, `Die`); a gráf nyilai nem keresztezik egymást. |
| ☐ | A goblin járőrözik (futó mozdulattal), és a platform mindkét szélén megfordul. |
| ☐ | Ha a zónájába lépsz, megtorpan, aztán rohamoz; a roham végén egy másodpercig nem törődik veled. |
| ☐ | A goblin érintése 2 életet vesz el, és a hős hátralökődik. |
| ☐ | A tűzgolyó és a botütés is sebzi a goblint: pirosra vált és megrándul; a harmadik botütésre összeesik, és eltűnik. |
| ☐ | A `Player` **Hit Layers** mezőjében *Default, Enemy* áll, a prefabban is. |
| ☐ | Az **Esc** megállítja és folytatja a játékot; szünet alatt a hős nem reagál a billentyűkre. |
| ☐ | A `Prefabs` mappában ott a `Goblin`. |
| ☐ | A Console üres: nincs benne se hiba, se figyelmeztetés. |
| ☐ | Le tudod rajzolni a goblin állapotgépét, és meg tudod mutatni a kódban, melyik sor melyik nyíl. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A goblin óriási, vagy alig látszik | a **Pixels Per Unit** 100 maradt, vagy 48 lett | mind az öt lapon 32, **Apply** |
| A goblin a talaj fölött lebeg, vagy derékig süllyed | a pivot nem a talpnál van, vagy a kapszula Offset értéke más | Sprite Editor: Custom Pivot 75, 49 (Pixels); kapszula Offset Y 0.6625 |
| A goblin álló képpel csúszik, vagy állva is fut | a `Speed` paraméter neve más (kis- és nagybetű!), vagy az Idle és a Run közötti átmenet feltétele hiányzik | Animator: `Speed`, Greater / Less 0.1 |
| A goblin hol a hős előtt, hol mögötte látszik | a két Sprite Renderer Order in Layer értéke egyezik | a goblinon `-1` (2.4. pont) |
| A tűzgolyó átrepül a goblin fölött | a kapszula alacsonyabb a kelleténél | Capsule Collider 2D: Size Y 1.2, Offset Y 0.6625 |
| A goblin átesik a talajon | a mátrixban az Enemy és a Ground párjából is kivetted a pipát | Physics 2D, Layer Collision Matrix: Enemy / Ground bepipálva |
| A goblin egy helyben toporog, ide-oda fordul | a peremfigyelő kör a talaj fölött van, vagy a **Ground Layer** *Nothing* | jelöld ki a goblint, nézd meg a kék köröket; Ground Layer: Ground |
| A goblin lesétál a platformról | a **Ledge Check Offset** X értéke 0, vagy a **Ground Layer** *Everything* (a saját testét látja talajnak) | X: 0.5; Ground Layer: csak Ground |
| A goblin nem veszi észre a hőst | a **Player Layer** *Nothing*, vagy a `Player` nincs a `Player` layeren (8. fejezet) | Player Layer: Player |
| A goblin eltolja a hőst, vagy a hős megáll a fején | a mátrixban bent maradt az Enemy / Player pipa | vedd ki |
| A goblin érintése nem sebez | a `TouchDamage` nincs az `EnemyAttack` layeren, a collidere nem trigger, vagy a mátrixban az EnemyAttack / Player pipa is kikerült | 13.3. és 13.4. pont |
| A tűzgolyó a goblin közelében, a levegőben lobban el | a `TouchDamage` zónája a `Default` layeren maradt, a golyó azt találja el | Layer: `EnemyAttack` |
| A bot nem sebzi a goblint, a tűzgolyó igen | a **Hit Layers** mezőben nincs bepipálva az `Enemy` | `Player`, Player Melee: Hit Layers |
| A goblin a találatra azonnal eltűnik | a **Destroy On Death** bepipálva maradt, vagy a **Max Health** túl kicsi | Health: Max Health 6, Destroy On Death üres |
| A halott goblin tovább sebez, vagy lecsúszik a platformról | kimaradt a `_body.simulated = false;` sor | 13.7. pont |
| `NullReferenceException` a `PauseController` `Update` metódusában | a `Pause` akció nincs elmentve, vagy más a neve | Input Actions Editor: `Pause`, **Save Asset** |
| A szünetből nem lehet kilépni | kimaradt a `_pauseAction.Enable();` sor | 13.8. pont |
| Szünet alatt a hős megfordul vagy ütésre emeli a botot | a `Player` map nincs kikapcsolva | `_playerMap.Disable();` a szünet ágában |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.13` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.13).

---

# 14. fejezet: A lövő ellenség

A fejezet végére a pálya végén, egy elérhetetlen párkányon spóragomba ül. Észrevesz, összehúzza magát, és spórát lő oda, ahol éppen állsz. A bot nem éri el, ezért most először **rászorulsz a tűzgolyóra**, méghozzá ugrás közben. Közben megtanulod, hogyan céloz egy ellenség: hogyan lesz két pontból irány, és hogyan kapja meg a lövedék ezt az irányt attól, aki kilőtte.

**Új fogalmak:** lövő ellenség (ranged enemy), célzás, irányvektor (direction vector), normalizálás (`normalized`), `Physics2D.OverlapCircle` mint észlelés, `Collider2D.bounds`, típusos prefab-hivatkozás, az `Instantiate` visszatérési értéke, `Awake` és `Start` sorrendje, álló (static) collider test nélkül, `Collider2D.enabled`, `CancelInvoke`, megszakítható támadás, fedezék (cover), holttér (blind spot).

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.13` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.13). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.13 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 14.1 Mit kér a terv?

A Cinderwood terve (GDD) a második ellenségről ezt írja:

| Ellenség | Élet | Sebzés | Viselkedés |
|---|---|---|---|
| **Spore Mushroom** (spóragomba) | 4 | 2 (spóra) | Egy helyben áll. Ha a játékos 8 uniton belül van, 2 másodpercenként lassú spórát lő (6 unit/másodperc) oda, ahol a játékos a kilövés pillanatában állt. |

A pálya leírásában pedig ez áll róla: *spóragomba egy párkányon, amelyet a közelharc nem ér el: tűzgolyó kell hozzá.*

Tedd a goblin mellé:

| | Goblin | Spóragomba |
|---|---|---|
| Mozog? | járőrözik, rohamoz | nem |
| Mivel sebez? | a testével | lövedékkel, távolról |
| Mit kér a játékostól? | időzítést: mikor üssek, mikor ugorjak el | helyezkedést: hol álljak, honnan lőjek |
| Mivel győzhető le könnyen? | bottal | tűzgolyóval |

A két ellenség szándékosan más kérdést tesz fel. A goblin odajön hozzád; a gombához neked kell eljutnod, miközben lő. **Egy jó ellenség nem attól más, hogy más a rajza, hanem attól, hogy mást kell csinálnod ellene.**

Három dolgot érdemes kiolvasni a terv egyetlen sorából:

- **A spóra lassú.** A hős 7 unitot fut másodpercenként, a spóra 6-ot tesz meg. Ki lehet térni előle. A nehézség nem a sebessége, hanem az, hogy közben neked is célozni kell.
- **Oda lő, ahol voltál.** Nem követ, nem számol előre. Aki mozog, azt nem találja el; aki megáll célozni, azt igen.
- **Két másodperc szünet van két lövés között.** Ez a te időd: ennyi alatt kell lőnöd.

**Kell ide állapotgép kódban?** A goblinnak öt állapota volt, és külön `enum` meg `switch` tartotta rendben. A gomba viselkedése ennél sokkal egyszerűbb: áll, lő, megrándul, meghal. Ez pontosan az a négy *mozdulat*, amelyet az Animator úgyis nyilvántart. A scriptben ezért elég lesz **egy időzítő**: a többit az Animator állapotgépe elvégzi. Nem minden ellenséghez kell a legnagyobb szerszám.

A felvezetés itt sem marad el (12.1. és 13.1. pont), csak nem a kódban lesz: a gomba lövő mozdulata tizenegy képkocka, és a spórák a nyolcadikon válnak el a kalapjától. Az első hét képkocka, vagyis bő fél másodperc a felvezetés: a gomba összehúzza magát, és aki figyel, tudja, mi jön.

## 14.2 A gomba képei

A gomba ugyanabban a csomagban van, mint a goblin (13.2. pont), a lövéséhez viszont a csomag oldaláról egy második fájl is kell:

| | |
|---|---|
| Csomag | **Monsters Creatures Fantasy** |
| Szerző | LuizMelo |
| Honnan | `luizmelo.itch.io/monsters-creatures-fantasy` |
| Fájlok | `Monsters_Creatures_Fantasy.zip` (ez már megvan) és `Monster_Creatures_Fantasy(Version 1.3).zip` |
| Licenc | CC0 (közkincs) |

Az 1.3-as kiegészítő mind a négy szörnyhöz ad egy harmadik támadást, és mellé azt, amit a szörny eldob vagy kilő: a gombához a spóráját. Öt kép kell, a két zip `Mushroom` mappájából:

| Fájl | Melyik zipből | Mozdulat | Képkockák | Egy képkocka |
|---|---|---|---|---|
| `Idle.png` | alapcsomag | áll | 4 | 150 × 150 |
| `Take Hit.png` | alapcsomag | találat éri | 4 | 150 × 150 |
| `Death.png` | alapcsomag | összeesik | 4 | 150 × 150 |
| `Attack3.png` | 1.3 | spórát lő | 11 | 150 × 150 |
| `Projectile_sprite.png` | 1.3 | a spóra: négy képkocka repül, négy szétpukkan | 8 | 50 × 50 |

A gomba a 150 képpontos képkockából nagyjából 37 képpont magas: akkora, mint a goblin. A csomag már szerepel a `CREDITS.md` fájlban, új sor nem kell.

1. Hozd létre az `Assets/ThirdParty/LuizMeloMonsters/Mushroom` mappát, és hozd be az öt képet (2.2. pont).
2. Jelöld ki mind az ötöt, és állítsd be őket úgy, ahogy a goblin lapjait: **Sprite Mode** Multiple, **Pixels Per Unit** `32`, **Filter Mode** Point (no filter), **Compression** None. **Apply.**
3. A négy 150-es lapot szeleteld fel pontosan úgy, ahogy a goblinét (13.2. pont): **Grid By Cell Size**, X `150`, Y `150`; **Pivot** Custom, **Pivot Unit Mode** Pixels, **Custom Pivot** X `75`, Y `49`.
4. A `Projectile_sprite` lap más: **Grid By Cell Size**, X `50`, Y `50`; a **Pivot** maradjon **Center**. A lövedéknek nincs talpa: a közepénél fogjuk meg.

A lapok alatt 4, 4, 4, 11 és 8 sprite-nak kell lennie.

> **Most már három `Idle_0` van a projektben.** A varázslóé, a gobliné és a gombáé. Ebben a fejezetben a képeket mindig a `LuizMeloMonsters/Mushroom` mappából húzd be.

## 14.3 Min akadjon el a spóra?

A spóra az ellenség támadása, a helye tehát az `EnemyAttack` layer. Ez a layer a 13.3. pont óta egyetlen dolgot lát: a hőst. Egy érintésre sebző zónának ez elég volt. Egy repülő lövedéknél viszont van még egy kérdés: **mi történjen, ha a spóra a talajnak repül?**

Ha semmi, akkor a spóra átmegy a falon, a párkányon, a talajon, és a túloldalon eltalál. A játékos elbújik egy kőtömb mögé, és mégis megsérül: ezt mindenki igazságtalannak érzi. Ami a képen tömör, annak a lövedék számára is tömörnek kell lennie. Akkor lesz a terepből **fedezék** (cover).

1. Nyisd meg a **Physics 2D** oldal **Layer Collision Matrix** fülét (8.3. pont), és **tedd vissza a pipát** a **Ground** és az **EnemyAttack** párjához.

<p class="figure"><img class="shot" src="img/ch14-matrix.png" alt="A Physics 2D oldal Layer Collision Matrix táblája: az EnemyAttack oszlopában most két pipa áll, a Ground és a Player sorában" width="400"></p>

Az `EnemyAttack` oszlopában most két pipa áll: a **Ground** és a **Player** sorában.

**És a goblin?** A goblin sebző zónája is az `EnemyAttack` layeren van, vagyis mostantól az is „látja” a talajt. Baj ez? Nem. A zóna trigger, senkit nem állít meg; a `DamageOnTouch` pedig csak azzal törődik, amin van `IDamageable` (11.4. pont), és a talajon nincs. A talaj belelóg a zónába, a script megkérdezi, sebezhető-e, a válasz nem, és ennyi. Ezért volt érdemes a sebzést szerződéshez kötni, nem layerhez vagy taghez.

## 14.4 A lövedék: `Spore`

A lövedéket készítjük el előbb, ahogy a 8. fejezetben a tűzgolyót: legyen mit kilőni. A jelenetben rakjuk össze, a végén prefab lesz belőle.

1. Hozz létre egy üres objektumot: a neve `Spore`, a **Layer** `EnemyAttack`, a **Position** X `26`, Y `0` (a `Ground_C` talaj fölött, ahol jól látod).
2. Add hozzá a componenteket:

| Component | Beállítás |
|---|---|
| **Sprite Renderer** | Sprite: `Projectile_sprite_0`; Sorting Layer: `Characters`; Order in Layer: `1` |
| **Rigidbody 2D** | Body Type: **Kinematic** |
| **Circle Collider 2D** | **Is Trigger** bepipálva; Radius: `0.15` |

Kinematic test és trigger collider: ugyanaz a páros, mint a tűzgolyónál (8.4. pont). A script mozgatja, semmit nem lök el, csak érzékel. Az Order in Layer `1`, hogy a spóra a hős (0) előtt látsszon, amikor eléri. A collider sugara a rajzhoz igazodik: az 50 képpontos képkockából a repülő spóra csak 8–10 képpont széles, ez nagyjából 0,3 unit. Nagyobb collider olyan találatot is adna, amelyet a játékos nem lát: a 13.4. pont elve szerint a hőst érő „majdnem” találat ne találjon.

### Két mozdulat

1. Hozd létre az `Assets/_Project/Animations/Spore` mappát.
2. Jelöld ki a `Spore` objektumot, és az Animation ablakban a **Create** gombbal készítsd el a `Spore_Fly` clipet az új mappába. Húzd az idővonalra a `Projectile_sprite_0` … `Projectile_sprite_3` képeket; a **Samples** legyen `12`.
3. A **Create New Clip…** ponttal készíts még egyet `Spore_Burst` néven a `Projectile_sprite_4` … `Projectile_sprite_7` képekből, szintén `12`-es **Samples** értékkel. A Project ablakban kattints a clipre, és vedd ki a pipát a **Loop Time** mellől.
4. Az Animator ablakban vegyél fel egy `Burst` nevű **Trigger** paramétert, és húzz átmenetet a `Spore_Fly` állapotból a `Spore_Burst` állapotba: a feltétele `Burst`, a **Has Exit Time** üres, a **Transition Duration** `0`.

| Clip | Képkockák | Samples | Hossz | Ismétlődik? |
|---|---|---|---|---|
| `Spore_Fly` | 0–3 | `12` | 0,33 mp | igen |
| `Spore_Burst` | 4–7 | `12` | 0,33 mp | **nem** |

A tűzgolyó részecskékből állt (8.6. pont), a spóra rajzolt képkockákból. Mindkettő jó megoldás; a rajzolt lövedék olcsóbb, és illik a figura stílusához, a részecske élőbb, és nem kell hozzá rajzoló.

### A script

Hozd létre a `Scripts` mappában a `Spore` scriptet:

```csharp
using UnityEngine;

public class Spore : MonoBehaviour
{
    [SerializeField] private float _speed = 6f;
    [SerializeField] private float _lifetime = 4f;
    [SerializeField] private int _damage = 2;
    [SerializeField] private float _burstTime = 0.33f;

    private Rigidbody2D _body;
    private Animator _animator;
    private bool _hasHit;

    private void Awake()
    {
        _body = GetComponent<Rigidbody2D>();
        _animator = GetComponent<Animator>();
    }

    public void Launch(Vector2 direction)
    {
        _body.linearVelocity = direction.normalized * _speed;

        Destroy(gameObject, _lifetime);
    }

    private void OnTriggerEnter2D(Collider2D other)
    {
        if (_hasHit)
        {
            return;
        }

        _hasHit = true;

        if (other.TryGetComponent(out IDamageable target))
        {
            target.TakeDamage(_damage, transform.position);
        }

        _body.linearVelocity = Vector2.zero;
        _animator.SetTrigger("Burst");
        Destroy(gameObject, _burstTime);
    }
}
```

Az alsó fele ismerős: így talált a tűzgolyó is (11.3. pont). `_hasHit`, hogy egy spóra csak egyszer sebezzen; `TryGetComponent`, hogy csak azt sebezze, ami sebezhető; aztán megáll, lejátssza a szétpukkanást, és annyi idő múlva szűnik meg, amennyi a `Spore_Burst` clip hossza. Az újdonság a közepén van.

**`Launch(Vector2 direction)`: a spóra nem tudja, merre megy.** A tűzgolyó a saját forgatásából olvasta ki az irányt (`transform.right`), és a `Start` metódusban magától elindult. Az a megoldás addig kényelmes, amíg a lövedék csak jobbra vagy balra mehet. A spóra bármerre repülhet, ezért az irányt **adatként** kapja attól, aki kilövi: a gomba létrehozza, aztán meghívja rajta a `Launch` metódust. A kerek spórát közben forgatni sem kell.

| | Tűzgolyó | Spóra |
|---|---|---|
| Honnan tudja az irányt? | a saját forgatásából (`transform.right`) | paraméterben kapja (`Launch`) |
| Ki indítja el? | saját maga (`Start`) | aki létrehozta |
| Mikor jó? | ha a lövedék arra megy, amerre néz | ha a cél bárhol lehet |

**`direction.normalized`.** A `direction` egy nyíl: megmondja, merre van a cél, **és** azt is, milyen messze. Ha ezt szoroznánk a sebességgel, a távoli célra lőtt spóra gyorsabban repülne, mint a közelire lőtt. A `normalized` ugyanabba az irányba mutató, de pontosan **1 hosszú** nyilat ad. Ezt szorozva a sebességgel a spóra mindig 6 unitot tesz meg másodpercenként, akárhol áll a hős. A részletek a 14.7. pontban jönnek, számokkal.

**Miért `Awake`, és miért nem `Start`?** A 0. fejezet ábráján az `Awake` és a `Start` egymás alatt állt, és eddig mindegy volt, melyikbe írunk. Most nem az. Az `Instantiate` a visszatérése előtt lefuttatja az új objektum `Awake` metódusát; a `Start` viszont csak később, az objektum első képkockája előtt fut le. A gomba pedig az `Instantiate` után **azonnal** hívja a `Launch` metódust. Ha a `_body` mezőt a `Start` töltené ki, a `Launch` üres mezőt találna, és `NullReferenceException` lenne a vége.

| Metódus | Mikor fut | Mire való |
|---|---|---|
| `Awake` | létrehozáskor, még az `Instantiate` visszatérése előtt | a saját dolgaid előkészítése: `GetComponent` |
| `Start` | az első képkocka előtt | ami már másokra is számít |

Ökölszabály: **a saját componenteidet az `Awake` metódusban keresd meg.** Akkor mindegy, ki mikor szól hozzád.

3. Tedd a scriptet a `Spore` objektumra, és húzd az objektumot a Hierarchyből az `Assets/_Project/Prefabs` mappába. A jelenetbeli példányt **töröld**: spórát ezután csak a gomba hoz létre.

<p class="figure"><img class="shot" src="img/ch14-spore-prefab.png" alt="A Spore prefab az Inspectorban: Layer EnemyAttack; Sprite Renderer, Animator, Rigidbody 2D; Circle Collider 2D bepipált Is Trigger négyzettel, Radius 0.15; Spore script: Speed 6, Lifetime 4, Damage 2, Burst Time 0.33" width="400"></p>

① **Layer**: EnemyAttack · ② trigger, a rajzolt spórához mért sugárral · ③ a `Spore` script mezői a terv számaival

## 14.5 A gomba a pályán

A gombát először **a földre** tesszük, a `Ground_C` talajra: ott kényelmesen körbe lehet járni és ki lehet próbálni. A párkányra a 14.9. pontban költözik.

1. Hozz létre egy üres objektumot a jelenet gyökerében: a neve `SporeMushroom`, a **Layer** `Enemy`, a **Position** X `30`, Y `-1.5`.
2. Add hozzá a componenteket:

| Component | Beállítás |
|---|---|
| **Sprite Renderer** | Sprite: a gomba `Idle_0` képe; Sorting Layer: `Characters`; Order in Layer: `-1` |
| **Capsule Collider 2D** | Offset: X `0`, Y `0.6625`; Size: X `0.7`, Y `1.2`; Direction: Vertical |
| **Health** | Max Health: `4`; Invulnerable Time: `0`; **Destroy On Death: üres** |

A kapszula és a Health ugyanaz, mint a goblinnál (13.4. pont), csak az élet kevesebb. Két dolog viszont **hiányzik**, és mindkettő szándékos.

**Nincs Rigidbody 2D.** A gomba soha nem mozdul el, nem esik, nem lökhető. Annak a collidernek, amelyhez nem tartozik test, a Unity magától álló (Static) testet ad: így készültek a talajdarabok is (8.4. pont). A gomba a fizika szemében olyan, mint egy darab talaj, amelyet történetesen el lehet találni. Amit nem kell szimulálni, azt ne szimuláld: kevesebb a beállítás, kevesebb a hibalehetőség.

**Nincs `TouchDamage` gyerek.** A terv szerint a gomba csak a spórájával sebez. A hős ezért sértetlenül átsétálhat rajta (az `Enemy` és a `Player` layer nem ütközik): a gomba közelről védtelen. Éppen ezért ül majd olyan helyen, ahová nem lehet odamenni.

3. A próbákhoz ne kelljen minden alkalommal végigfutni a fél pályán: jelöld ki a `Player` objektumot, és a **Position** legyen ideiglenesen X `25`, Y `0`. A hős így a gomba közelében, a levegőből indul. **A fejezet végén visszatesszük** (14.10. pont).

### Négy mozdulat és az Animator

1. Hozd létre az `Assets/_Project/Animations/SporeMushroom` mappát, és készítsd el benne a gomba négy clipjét, ahogy a goblinét (13.4. pont); az első a `SporeMushroom_Idle` legyen, a **Create** gombbal.

| Clip | Sprite lap | Képkocka | Samples | Hossz | Ismétlődik? |
|---|---|---|---|---|---|
| `SporeMushroom_Idle` | `Idle` | 4 | `8` | 0,5 mp | igen |
| `SporeMushroom_Attack` | `Attack3` | 11 | `12` | 0,92 mp | **nem** |
| `SporeMushroom_Hit` | `Take Hit` | 4 | `12` | 0,33 mp | **nem** |
| `SporeMushroom_Death` | `Death` | 4 | `8` | 0,5 mp | **nem** |

2. A három nem ismétlődő clipen vedd ki a **Loop Time** pipáját.
3. Az Animator ablakban rendezd el az állapotokat úgy, ahogy a goblinnál: bal oldalt fent az **Any State**; tőle jobbra egymás alatt a `SporeMushroom_Death`, a `SporeMushroom_Hit` és a `SporeMushroom_Idle`; az utóbbi bal oldalán az **Entry**, a jobb oldalán a `SporeMushroom_Attack`.
4. Vegyél fel három **Trigger** paramétert: `Attack`, `Hurt`, `Die`.
5. Húzd meg az öt átmenetet:

| Átmenet | Conditions | Has Exit Time | Egyéb |
|---|---|---|---|
| `SporeMushroom_Idle` → `SporeMushroom_Attack` | `Attack` | üres | Transition Duration `0` |
| `SporeMushroom_Attack` → `SporeMushroom_Idle` | nincs | **bepipálva**, Exit Time `1` | Transition Duration `0` |
| **Any State** → `SporeMushroom_Hit` | `Hurt` | üres | Transition Duration `0`, **Can Transition To Self** üres |
| **Any State** → `SporeMushroom_Death` | `Die` | üres | Transition Duration `0`, **Can Transition To Self** üres |
| `SporeMushroom_Hit` → `SporeMushroom_Idle` | nincs | **bepipálva**, Exit Time `1` | Transition Duration `0` |

<p class="figure"><img class="shot" src="img/ch14-animator.png" alt="A SporeMushroom controller az Animator ablakban: Parameters fül három Trigger paraméterrel (Attack, Hurt, Die); a gráfon Any State, SporeMushroom_Death, SporeMushroom_Hit, SporeMushroom_Idle, SporeMushroom_Attack, a nyilak nem keresztezik egymást" width="560"></p>

① a három paraméter · ② **Any State** → `SporeMushroom_Death`, ha `Die` · ③ **Any State** → `SporeMushroom_Hit`, ha `Hurt` · ④ a sérülés a végén visszalép az álló mozdulatba · ⑤ a lövés az `Attack` jelre indul, és a végén magától visszatér

Hasonlítsd össze a goblin gráfjával (13.4. pont): a felső három doboz ugyanaz, csak az alsó sor más. A goblinnál az állás és a futás között egy *szám* döntött (`Speed`), mert a futás addig tart, amíg a goblin megy. A lövés **egyszeri mozdulat**: elindul, lejátszódik, vége. Az ilyenhez Trigger való, és visszafelé nem feltétel kell, hanem kilépési idő (12.4. pont).

Ez a gráf egyben a gomba állapotgépe is. A 14.1. pontban ezt ígértük: nem lesz hozzá `enum`.

## 14.6 Észlelés és időzítés

Hozd létre a `SporeMushroom` scriptet. Az első változat észrevesz, a hős felé fordul, és két másodpercenként elindítja a lövő mozdulatot. Spóra még nem lesz.

```csharp
using UnityEngine;

public class SporeMushroom : MonoBehaviour
{
    [Header("Észlelés")]
    [SerializeField] private float _detectionRadius = 8f;
    [SerializeField] private LayerMask _playerLayer;

    [Header("Lövés")]
    [SerializeField] private Vector2 _shootOffset = new Vector2(0f, 1.1f);
    [SerializeField] private float _shootInterval = 2f;

    private SpriteRenderer _spriteRenderer;
    private Animator _animator;
    private float _shootTimer;
    private Collider2D _target;

    private void Awake()
    {
        _spriteRenderer = GetComponent<SpriteRenderer>();
        _animator = GetComponent<Animator>();
    }

    private void Update()
    {
        _shootTimer -= Time.deltaTime;

        Collider2D player = FindPlayer();

        if (player == null)
        {
            return;
        }

        _spriteRenderer.flipX = player.bounds.center.x < transform.position.x;

        if (_shootTimer <= 0f)
        {
            _target = player;
            _shootTimer = _shootInterval;
            _animator.SetTrigger("Attack");
        }
    }

    private Collider2D FindPlayer()
    {
        return Physics2D.OverlapCircle(GetShootOrigin(), _detectionRadius, _playerLayer);
    }

    private Vector2 GetShootOrigin()
    {
        return (Vector2)transform.position + _shootOffset;
    }

    private void OnDrawGizmosSelected()
    {
        Vector2 origin = GetShootOrigin();

        Gizmos.color = Color.yellow;
        Gizmos.DrawWireSphere(origin, _detectionRadius);

        Gizmos.color = Color.red;
        Gizmos.DrawWireSphere(origin, 0.1f);
    }
}
```

- **A kilövés pontja (`_shootOffset`).** A gomba pivotja a talpánál van, a spóra viszont a kalapjából jön. A `GetShootOrigin` a talphoz hozzáadja az eltolást: 1,1 unittal följebb, a kalap közepén van az a pont, ahonnan a gomba „néz” és lő. Ugyanaz a gondolat, mint a hős **Cast Offset** mezője (8.8. pont).
- **Az észlelés: `Physics2D.OverlapCircle`.** A goblin téglalappal figyelt (`OverlapBox`), mert csak a saját platformján érdekelte a hős. A gomba minden irányba lő, ehhez kör való: a terv szerint 8 unit sugarú. A hívás visszaadja a körbe lógó első collidert a megadott layerről, vagy `null` értéket, ha nincs ilyen. A layer a `Player`, ezért amit visszakapunk, az csak a hős lehet. Az egyes számú `OverlapCircle` a 12.7. pont `OverlapCircleAll` hívásának testvére: az mindent visszaadott egy tömbben, ennek az első találat is elég.
- **`player.bounds.center`.** A collider `bounds` tulajdonsága a collidert befoglaló téglalap, a `center` ennek a közepe. Azért ezt kérdezzük, és nem a hős `transform.position` értékét, mert a hős pivotja a **talpánál** van: aki oda céloz, az a cipőjére lő. A collider közepe a hős derekánál van.
- **A gomba a hős felé fordul.** A `flipX` igaz, ha a hős a gombától balra van. Itt egyetlen sor az, amihez a goblinnál `_direction` mező kellett: a gomba nem megy sehová, csak néz.
- **Az időzítő (`_shootTimer`).** Minden képkockában csökken, akkor is, ha a hős nincs a közelben. Amikor lejár, és a hős a körben van, a gomba megjegyzi a célpontot (`_target`), újrahúzza az órát, és elindítja a mozdulatot. Mivel az óra a játék indulásakor nullán áll, **az első lövés azonnal jön**, amint a hős belép a körbe; a következő két másodperccel később. A `_target` mezőt a következő pontban használjuk.

1. Tedd a scriptet a `SporeMushroom` objektumra, és a **Player Layer** mezőben pipáld be a **Player** layert.

**Képernyőkép:** a kijelölt gomba a Scene nézetben

<p class="figure"><img class="shot" src="img/ch14-gizmo.jpg" alt="Scene nézet: a kijelölt gomba a Ground_C talajon, körülötte nagy sárga kör, a kalapjánál kis piros kör; a hős a gomba közelében, a levegőben; az Inspectorban a Layer Enemy és a Spore Mushroom script mezői három csoportban; alul az Animator a gomba gráfjával" width="747"></p>

① a sárga kör az észlelés határa: 8 unit · ② a kis piros kör a kilövés helye a kalapnál · ③ **Layer**: Enemy · ④ a script mezői csoportokban (a képen már a kész script látszik; a **Spore Prefab** mező és a harmadik csoport a következő két pontban készül el)

Play. A hős leesik a gomba mellé, a gomba felé fordul, és két másodpercenként lejátssza a lövő mozdulatát. Sétálj át a túloldalára: megfordul utánad. Lőni még nem lő.

## 14.7 A lövés: célzás és Animation Event

Két kérdés maradt: **merre** repüljön a spóra, és **mikor** induljon.

### Merre? Két pontból irány

A gomba ismeri a kilövés pontját és a hős közepét. Az irány a kettő **különbsége**: cél mínusz kiindulópont. Egy példa kerek számokkal:

```
   kilövés (10, 5)
        o
         \
          \     irány = cél - kilövés = (7 - 10, 1 - 5) = (-3, -4)
           \
            v
          cél (7, 1)
```

Olvasd ki a kapott számpárt: a cél 3 unittal balra és 4 unittal lejjebb van. Ez az **irányvektor** (direction vector): megmutatja, merre kell menni, és a hossza megmondja, milyen messze. A hosszát Pitagorasz adja: √(3² + 4²) = 5 unit.

Ha a spóra sebessége maga ez a vektor lenne, másodpercenként 5 unitot tenne meg; ha a hős kétszer ilyen messze állna, 10-et. A sebesség a távolságtól függne, pedig a terv 6-ot ír. Ezért kell a `normalized`: elosztja a vektort a saját hosszával.

| | x | y | hossz |
|---|---|---|---|
| irány | −3 | −4 | 5 |
| `normalized` (irány / hossz) | −0,6 | −0,8 | **1** |
| sebesség (`normalized` × 6) | −3,6 | −4,8 | **6** |

Az irány megmaradt, a hossz 6 lett. Ez a recept minden célzó lövedékhez, követő rakétához, a hős felé forduló ágyúhoz jó: **cél mínusz kiindulópont, normalizálva, szorozva a sebességgel.**

A scriptbe új mező kerül a **Lövés** csoport elejére:

```csharp
    [SerializeField] private Spore _sporePrefab;
```

És egy új metódus:

```csharp
    public void ReleaseSpore()
    {
        if (_target == null)
        {
            return;
        }

        Vector2 origin = GetShootOrigin();
        Vector2 direction = (Vector2)_target.bounds.center - origin;

        Spore spore = Instantiate(_sporePrefab, origin, Quaternion.identity);
        spore.Launch(direction);
    }
```

**`private Spore _sporePrefab`: a mező típusa nem `GameObject`.** A hős tűzgolyójánál a prefabot `GameObject` típusú mezőbe húztuk (8.8. pont). Itt a mező típusa maga a script: `Spore`. Ennek két haszna van.

- **Az Inspector vigyáz rád.** Ebbe a mezőbe csak olyan prefabot lehet behúzni, amelyen van `Spore` component. Ha véletlenül a `Firebolt` prefabot próbálnád, a mező nem fogadja el.
- **Az `Instantiate` azt adja vissza, amit kapott.** `GameObject` mezőből `GameObject` jön vissza, és a scriptet még ki kellene keresni rajta (`GetComponent<Spore>()`). `Spore` mezőből az új példány `Spore` componentje jön vissza, és azonnal hívható rajta a `Launch`. Az egész objektum ugyanúgy létrejön, csak a „fogantyú”, amelynél megkapod, más.

Eddig az `Instantiate` visszatérési értékét eldobtuk: a tűzgolyónak nem kellett mondani semmit. Mostantól tudod: az `Instantiate` nemcsak létrehoz, hanem **odaadja, amit létrehozott**, és azzal rögtön dolgozhatsz.

**A cél a kilövés pillanatában dől el.** A `_target` a hős collidere, nem egy megjegyzett pozíció. A `ReleaseSpore` akkor olvassa ki belőle a helyet (`bounds.center`), amikor a spóra elindul; onnantól a spóra egyenesen megy, és nem törődik azzal, hová lépett közben a hős. Ez a terv mondata: *oda lő, ahol a játékos a kilövés pillanatában állt.*

### Mikor? A nyolcadik képkockán

A `ReleaseSpore` metódust a kódban senki nem hívja. A 12.8. pont óta tudod, ki fogja: a clip.

1. Jelöld ki a `SporeMushroom` objektumot, és az Animation ablakban válaszd a `SporeMushroom_Attack` clipet.
2. Kattints az idővonal számsorán a **7** jelre (a számozás nullától indul, ez tehát a nyolcadik képkocka): a gomba kalapjáról ezen a képen válnak le a spórák.
3. **Add event**, aztán kattints a jelölőre, és az Inspector **Function** listájában válaszd ezt: **SporeMushroom > Methods > ReleaseSpore ( )**.
4. Kapcsold ki az előnézetet (**Preview**).
5. Jelöld ki újra a `SporeMushroom` objektumot, és húzd a `Spore` prefabot a `Prefabs` mappából a **Spore Prefab** mezőbe.

<p class="figure"><img class="shot" src="img/ch14-event.jpg" alt="Az Animation ablakban a SporeMushroom_Attack clip tizenegy képkockával, a 7. képkockánál az esemény jelölője ReleaseSpore felirattal; az Inspectorban Animation Event, Function: SporeMushroom/Methods/ReleaseSpore" width="747"></p>

① a clip · ② az esemény jelölője a 7. képkockán (a kép a 14.9. pont után készült, a gomba már a párkányán ül) · ③ **Function**: a meghívott metódus

A 7. képkocka 12-es **Samples** mellett 7 / 12 ≈ 0,58 másodperc. Ennyi a felvezetés: a gomba az `Attack` jelre összehúzza magát, és bő fél másodperccel később repül a spóra.

Play. Állj meg a gomba előtt: összehúzza magát, kilő egy piros spórát, a spóra eltalál, 2 élet oda, és a hős hátralökődik. (Ha a találatok a talaj széle felé löknek, sétálj vissza a gomba felé, mielőtt a szakadékba esnél.) Most **ne állj meg**: sétálj folyamatosan. A spóra oda repül, ahol a kilövéskor voltál, és a hátad mögött szétpukkan a talajon. A talajon, nem a talaj alatt: ez a 14.3. pont pipája.

<p class="figure"><img class="shot" src="img/ch14-spore.png" alt="A Game nézet: a gomba egy kőpárkányon áll, alatta a varázsló a talajon; a kettő között piros spóra repül a varázsló felé" width="560"></p>

A spóra útban a hős felé (a kép a 14.9. pont párkányával készült).

## 14.8 Sérülés, halál, megszakított lövés

A gomba `Health` componentje számol, de senki nem figyel rá. A minta a goblinnál megismert (13.7. pont): feliratkozás a `Damaged` és a `Died` eseményre.

Új mezők, és az `Awake` két új sora:

```csharp
    [Header("Sérülés és halál")]
    [SerializeField] private float _hurtTime = 0.3f;
    [SerializeField] private Color _hurtColor = new Color(1f, 0.5f, 0.5f);
    [SerializeField] private float _corpseTime = 1.5f;
```

```csharp
    private Collider2D _collider;
    private Health _health;
```

```csharp
        _collider = GetComponent<Collider2D>();
        _health = GetComponent<Health>();
```

Fel- és leiratkozás, és a két eseménykezelő:

```csharp
    private void OnEnable()
    {
        _health.Damaged += Health_Damaged;
        _health.Died += Health_Died;
    }

    private void OnDisable()
    {
        _health.Damaged -= Health_Damaged;
        _health.Died -= Health_Died;
    }

    private void Health_Damaged(Vector2 sourcePosition)
    {
        _spriteRenderer.color = _hurtColor;
        _animator.SetTrigger("Hurt");

        CancelInvoke(nameof(ResetColor));
        Invoke(nameof(ResetColor), _hurtTime);
    }

    private void ResetColor()
    {
        _spriteRenderer.color = Color.white;
    }

    private void Health_Died()
    {
        _collider.enabled = false;

        CancelInvoke(nameof(ResetColor));
        ResetColor();

        _animator.SetTrigger("Die");
        Destroy(gameObject, _corpseTime);
    }
```

A halott gomba ne lőjön, és ne is forgolódjon. Az `Update` elejére és a `ReleaseSpore` feltételébe:

```csharp
        if (_health.IsDead)
        {
            return;
        }
```

```csharp
        if (_health.IsDead || _target == null)
        {
            return;
        }
```

- **A szín visszaállítása: `Invoke` és `CancelInvoke`.** A goblinnál a pirosat a `Hurt` állapot időzítője törölte. A gombának nincs állapotgépe kódban, ezért a 10. fejezet eszközét vesszük elő: az `Invoke` 0,3 másodperc múlva meghívja a `ResetColor` metódust. A `CancelInvoke` az új darab: **visszavonja** a már megrendelt hívást. Azért kell, mert ha a gombát két találat éri gyorsan egymás után, az első találat megrendelése a második piros felvillanást idő előtt kioltaná. Így minden találat újrahúzza az órát.
- **`_collider.enabled = false`.** A goblinnál a testet vettük ki a fizikából (`_body.simulated = false`). A gombának nincs teste, csak collidere; azt kapcsoljuk ki. A tetemet így nem találja el több tűzgolyó: átrepül rajta.
- **Sérüléskor a gomba nem csúszik hátra.** Nincs teste, nincs mit meglökni. A goblin a találattól hátrált; a gomba csak megrándul.

### A megszakított lövés

Nézd meg még egyszer a gráfot: az **Any State** → `SporeMushroom_Hit` átmenet *bárhonnan* indul, a lövő mozdulatból is. Ha a gombát a felvezetés alatt találat éri, az Animator azonnal átvált a sérülésre, a `SporeMushroom_Attack` clip félbeszakad, **és a lejátszás soha nem ér el a 7. képkocka jelölőjéig.** Nincs esemény, nincs spóra.

Ezt egyetlen sor kód nélkül kaptuk: abból következik, hogy a lövés időpontja a clipben van (12.8. pont). A játékos szemszögéből ez egy szabály, amelyet magától felfedez: **aki a felvezetés alatt eltalálja a gombát, az megússza a lövést.** A felvezetés nemcsak figyelmeztetés, hanem alkalom is.

Play. A földön álló gombát a bot is eléri: két ütés (2 + 2) vagy két tűzgolyó (3 + 3) végez vele. Minden találatnál pirosra vált és megrándul; a végén összeesik, és másfél másodperc múlva eltűnik.

A megszakítást négy életponttal nehéz megfigyelni, mert a második találat megöli. Állítsd a gomba **Max Health** mezőjét ideiglenesen `100`-ra, állj tőle néhány unitra, és lőj rá folyamatosan (**K**, újra meg újra). Amíg a tűzgolyók sorban találnak, a gomba egyszer sem tud visszalőni; amint abbahagyod, két másodpercen belül jön a spóra. Utána írd vissza a `4`-et.

## 14.9 Fel a párkányra

A gomba működik, de a földön állva ártalmatlan: odasétálsz, két ütés, vége. A terv nem véletlenül teszi párkányra. Most jön a fejezet pályatervezői része: olyan helyet építünk neki, ahol **a bot nem éri el, a tűzgolyó igen**.

1. A Hierarchyben jelöld ki a `Platform_C` objektumot, és másold le (**Ctrl+D**). A másolat neve legyen `Platform_D`, a **Position** X `51`, Y `0.5`. (A mérete a `Platform_C` mérete marad: 2 × 1.)
2. Jelöld ki a `SporeMushroom` objektumot: **Position** X `50.5`, Y `1`.
3. A `Player` ideiglenes helye legyen X `46`, Y `-2`.

A párkány a pálya jobb szélén, a `Ground_D` talaj fölött lebeg; a teteje 1 magasan van, a talaj füve −2,5 magasan. A különbség **3,5 unit**. Miért éppen ennyi? Három szám dönti el, mind a három korábbi fejezetből:

| Mit tud a hős? | Meddig ér fel a talajról? | Elég a 3,5 unitos párkányhoz? |
|---|---|---|
| ugrik (7. fejezet) | a talpa 3,2 unitig emelkedik | nem: nem tud felugrani rá |
| üt, állva (12. fejezet) | a találati kör teteje 1,7 unit | nem: a bot nem éri el |
| lő, állva (8. fejezet) | a tűzgolyó 1,3 unit magasan repül | nem: elmegy a párkány alatt |
| lő, **ugrás közben** | az ugrás tetején 1,3 + 3,2 = 4,5 unit | **igen**: egy unittal a párkány fölött, a gomba testének magasságában |

A pályatervezés itt számolás. A párkány azért 3,5 unit magas, mert az több, mint amennyit a hős ugrani tud, és éppen annyival kevesebb az ugrásból leadott lövés magasságánál, hogy a tűzgolyó a gomba testét találja el. Fél unittal lejjebb fel lehetne ugrani rá; másfél unittal följebb a tűzgolyó is alatta maradna.

<p class="figure"><img class="shot" src="img/ch14-ledge.jpg" alt="Scene nézet: a kijelölt gomba a Platform_D kőpárkány bal szélén, körülötte a sárga észlelési kör; lent a varázsló" width="560"></p>

① a `Platform_D` párkány, rajta a gomba · ② az észlelés köre: innen a `Ground_D` talaj nagy részét belátja · ③ a hős ideiglenes helye a próbákhoz, lent a talajon

Play. A feladat: **ugorj, és lőj az ugrás tetején.** A gyakorlatban: tartsd lenyomva a **Space** billentyűt (a rövid ugrás nem visz elég magasra, 7. fejezet), és amikor a hős már emelkedik, nyomd meg a **K** billentyűt. A tűzgolyó nem a gombnyomásra indul, hanem a varázsló mozdulatának egy későbbi képkockáján (12.9. pont); addigra a hős az ugrás teteje közelében jár. Ha a golyó a párkány oldalán lobban el, túl korán vagy túl későn lőttél. Két találat kell.

<p class="figure"><img class="shot" src="img/ch14-play.png" alt="A Game nézet: a varázsló ugrás közben varázsol, a tűzgolyó a párkányon álló gomba felé repül; a varázsló alatt egy célt tévesztett piros spóra" width="560"></p>

A hős az ugrás tetején lő, a tűzgolyó a gomba magasságában repül. Alatta a spóra, amely oda érkezett, ahol a hős az előbb még állt.

Amíg próbálgatod, figyeld meg, mit tanít ez az egy gomba:

- **Aki áll, azt eltalálja.** A spóra 2 életet visz, és a találat ellöki a hőst. A `Ground_D` bal szélén ez veszélyes: a lökés a szakadékba vihet.
- **Aki ugrik, azt elvéti.** A spóra oda megy, ahol a kilövéskor voltál; ha éppen ugrottál, alattad húz el. Az ugrásból leadott lövés egyszerre támadás és kitérés.
- **A párkány alatt holttér van.** Állj közvetlenül a párkány alá. A gomba lő, a spóra a saját párkányán pukkan szét: a kő kitakar. Ez a 14.3. pont pipája, most a te oldaladon. Innen viszont te sem tudsz lőni: ki kell lépned.
- **A lövés megszakítható.** Ha a tűzgolyód a felvezetés alatt ér oda, a gomba nem lő.

Egyetlen mozdulatlan ellenség, és a játékos négy dolgot tanul meg róla anélkül, hogy bárki elmagyarázná. Erre való a jól megválasztott hely.

## 14.10 A teljes kép, a prefabok és a commit

A `SporeMushroom` script három pontban (14.6–14.8.) épült fel. A részek sorrendje a kész fájlban: a mezők három csoportban; `Awake`, `OnEnable`, `OnDisable`; `Update`; `ReleaseSpore`; `FindPlayer` és `GetShootOrigin`; a két eseménykezelő közöttük a `ResetColor` metódussal; végül az `OnDrawGizmosSelected`. A teljes fájl megnézhető a mintaprojektben: [`SporeMushroom.cs` a `v0.14` címkén](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.14/Assets/_Project/Scripts/SporeMushroom.cs).

A fejezet scriptjei a mintaprojektben magyarázó megjegyzésekkel és `[Tooltip]` szövegekkel szerepelnek.

**A gomba prefabja.** Húzd a `SporeMushroom` objektumot a Hierarchyből az `Assets/_Project/Prefabs` mappába. A `Spore` prefab a 14.4. pont óta ott van.

**A hős vissza a helyére.** Jelöld ki a `Player` objektumot, és a **Position** legyen újra X `-6`, Y `1`. Ezt ne hagyd ki: aki elfelejti, annak a játéka mostantól a pálya végén kezdődik.

Nézz rá a Console-ra, mentsd a jelenetet, és commitolj:

```
git add .
git commit -m "Chapter 14: ranged enemy (Spore Mushroom, Spore projectile, aiming, ledge)"
git push
```

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti értéket. A próbákhoz a hőst megint odateheted a gomba elé, de a végén tedd vissza.

1. **Gyorstüzelő.** A **Shoot Interval** legyen 0,5, aztán 4. Melyiknél nem jutsz lövéshez? Melyiknél nem kell a gombával törődni? Mit mond a szünet hossza arról, mennyi ideje van a játékosnak?
2. **Lassú és gyors spóra.** A `Spore` prefab **Speed** mezője legyen 3, aztán 14. Melyik elől lehet még kitérni? Miért írt a terv a hős sebességénél (7) kisebb számot?
3. **Rövidlátó és sasszemű.** A **Detection Radius** legyen 4, aztán 16. Figyeld a sárga kört a Scene nézetben. A 4-es értéknél honnan tudod a gombát büntetlenül lelőni? Miért baj, ha az ellenség rövidebbre lát, mint ameddig a játékos lő?
4. **Hová néz a nyíl?** Írj a `ReleaseSpore` metódusba ideiglenesen egy `Debug.Log` sort, amely kiírja a `direction`, a `direction.magnitude` és a `direction.normalized` értékét. Lövesd magad közelről és messziről. Mi változik, és mi nem? A végén töröld a sort.
5. **Második gomba.** Húzz be a prefabból még egy gombát a `Platform_C` párkányra (X `41`, Y `2.5`). Ezt a `Platform_B` kőről kell lelőnöd, és a két kő között csak 2 unit a szintkülönbség. Könnyebb vagy nehezebb eltalálni, mint a másikat? Miért? (Segítség: hol jár a hős az ugrásában, amikor a tűzgolyó éppen a gomba magasságában van, és mennyi ideig van ott?) Töröld a második gombát.
6. **Bot ugrásból.** Vissza a `Platform_D` gombájához. Állj közvetlenül a párkány mellé, ugorj, és üss a levegőben. Eléred? Ha igen: hogyan alakítanád át a párkányt, hogy a terv mondata („a közelharc nem éri el”) ugrásból is igaz legyen, és a tűzgolyó mégis találjon?
7. **Tüskés gomba.** Adj a gombának is `TouchDamage` gyereket, ahogy a goblinnak (13.4. pont), és tedd vissza a földre. Mit változtat ez azon, hogyan közelíted meg? A végén vedd le róla.
8. **Rálátás.** A gomba most akkor is „lát”, ha kőfal van közte és a hős között, csak a spórája akad el. Egészítsd ki az `Update` metódust: a gomba csak akkor indítson lövést, ha a kilövés pontja és a hős közepe között nincs talaj. Ehhez a `Physics2D.Linecast(honnan, hová, layer)` hívás kell, amely megmondja, van-e a két pont közötti szakaszon a megadott layerről collider; a scriptnek kell hozzá egy **Ground Layer** mező is. Mi történik most, ha a párkány alá állsz?
9. **Nehezebb: előre célzó gomba.** A gomba oda lő, ahol vagy. Lőjön oda, ahol *leszel*: a hős sebessége a `_target.attachedRigidbody.linearVelocity`, a spóra repülési ideje nagyjából a távolság osztva a sebességével. Mennyivel nehezebb így az ellenség? Igazságos még?

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | A gomba öt lapja 32-es Pixels Per Unit értékkel van szeletelve: négy lap 150 × 150-es rácsra (75, 49) pivottal, a `Projectile_sprite` 50 × 50-es rácsra, középső pivottal. |
| ☐ | A Layer Collision Matrixban az `EnemyAttack` a `Player` mellett a `Ground` layerrel is ütközik. |
| ☐ | A `Spore` prefab az `EnemyAttack` layeren van; Kinematic teste, trigger collidere, két clipje (`Spore_Fly`, `Spore_Burst`) és `Spore` scriptje van. |
| ☐ | A gomba az `Enemy` layeren van, **nincs** rajta Rigidbody 2D, és a **Destroy On Death** üres. |
| ☐ | A gombának négy clipje és saját Animator Controllere van három Trigger paraméterrel (`Attack`, `Hurt`, `Die`); a gráf nyilai nem keresztezik egymást. |
| ☐ | A `SporeMushroom_Attack` clip 7. képkockáján Animation Event hívja a `ReleaseSpore` metódust. |
| ☐ | A gomba a hős felé fordul, és 8 uniton belül két másodpercenként lő; a spóra oda repül, ahol a hős a kilövéskor állt. |
| ☐ | A spóra találata 2 életet vesz el, és a hős hátralökődik; a talajon és a párkányon a spóra szétpukkan. |
| ☐ | A tűzgolyó és a bot is sebzi a gombát: pirosra vált és megrándul; a második találatra összeesik, és eltűnik. |
| ☐ | A gomba a `Platform_D` párkányon ül (X `50.5`, Y `1`); a talajról állva sem a bot, sem a tűzgolyó nem éri el, ugrásból a tűzgolyó igen. |
| ☐ | A `Prefabs` mappában ott a `Spore` és a `SporeMushroom`. |
| ☐ | A `Player` **Position** értéke újra X `-6`, Y `1`. |
| ☐ | A Console üres: nincs benne se hiba, se figyelmeztetés. |
| ☐ | El tudod mondani, hogyan lesz két pontból irány, és miért kell a `normalized`. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A gomba óriási, vagy alig látszik | a **Pixels Per Unit** 100 maradt | mind az öt lapon 32, **Apply** |
| A spóra helyén nyolc kis folt látszik egyszerre | a `Projectile_sprite` lap nincs 50 × 50-es rácsra szeletelve | Sprite Editor: Grid By Cell Size 50 × 50 |
| A gomba a talaj fölött lebeg, vagy derékig süllyed | a pivot nem a talpnál van | Sprite Editor: Custom Pivot 75, 49 (Pixels) |
| A gomba lejátssza a lövést, de spóra nem jön | hiányzik az Animation Event (a Console üres), vagy a **Spore Prefab** mező üres (a Console-ban hiba áll) | 14.7. pont |
| *AnimationEvent has no receiver* a Console-ban | az eseményben más név áll, mint a metódusé | a jelölőn válaszd újra: SporeMushroom > Methods > ReleaseSpore ( ) |
| `NullReferenceException` a `Spore` `Launch` metódusában | a `_body` mezőt a `Start` tölti ki, nem az `Awake` | 14.4. pont: `Awake` |
| A gomba nem veszi észre a hőst | a **Player Layer** *Nothing* | Player Layer: Player |
| A gomba a hősnek háttal áll, amikor lő | a `flipX` sora fordítva vizsgál | `player.bounds.center.x < transform.position.x` |
| A spóra a hős lába elé megy | a cél a `transform.position`, nem a collider közepe | `_target.bounds.center` |
| A távoli hősre lőtt spóra gyorsabb | kimaradt a `normalized` | `direction.normalized * _speed` |
| A spóra a kilövés pillanatában szétpukkan | a `Spore` prefab nem az `EnemyAttack` layeren van, és a gomba saját testét találja el | Layer: `EnemyAttack` |
| A spóra átmegy a talajon és a párkányon | a mátrixban nincs pipa az EnemyAttack / Ground párnál | 14.3. pont |
| A spóra nem sebzi a hőst | a mátrixban az EnemyAttack / Player pipa hiányzik, vagy a spóra collidere nem trigger | 13.3. és 14.4. pont |
| A szétpukkanás többször lejátszódik egymás után | a `Spore_Burst` clip ismétlődik, és a **Burst Time** hosszabb a clipnél | Loop Time üres; Burst Time 0.33 |
| A gomba a találatra azonnal eltűnik | a **Destroy On Death** bepipálva maradt | Health: Destroy On Death üres |
| A gomba piros marad | a `ResetColor` neve el van írva az `Invoke` hívásában, vagy nem `nameof`-fal kapja | `Invoke(nameof(ResetColor), _hurtTime)` |
| A halott gomba még lő egyet | a `ReleaseSpore` nem vizsgálja az `IsDead` értékét | 14.8. pont |
| A tűzgolyó a párkány oldalán lobban el | túl korán vagy túl későn lőttél, a golyó a párkány magasságában repül | tartsd lenyomva a Space-t, és az ugrás elején nyomd meg a K-t |
| A tűzgolyó a gomba fölött repül el | a párkány alacsonyabban van a kelleténél | `Platform_D` Position Y 0.5; a gomba Y 1 |
| A játék a pálya végén indul | a `Player` ideiglenes helyen maradt | Position X -6, Y 1 |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.14` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.14).

---

# 15. fejezet: A HUD és a szünetpanel

A fejezet végére a képernyő bal felső sarkában életcsík mutatja, hány életed maradt. Ha megsérülsz, a kép egy pillanatra vörösbe borul. A megsebzett ellenség fölött kis csík jelenik meg, és fogy, ahogy ütöd. Az **Esc** pedig már nem csak megállítja az időt: sötét panel úszik a játék elé két gombbal, amelyeket egérrel és billentyűzettel is meg lehet nyomni. Közben megismered a Unity felhasználói felületének alapjait: a Canvast, a horgonyokat, a képet, a szöveget és a gombot.

**Új fogalmak:** HUD, felhasználói felület (UI), Canvas, Render Mode (Screen Space - Overlay, World Space), Canvas Scaler, referenciafelbontás (Reference Resolution), EventSystem, Rect Transform, horgony (anchor), pivot, Anchor Presets, `Image`, Source Image, Image Type: Filled, `fillAmount`, alfa (alpha), TextMeshPro, TMP Essentials, font asset, Raycast Target, rajzolási sorrend a Canvason (sibling order), `struct` és érték szerinti másolat, `[RequireComponent]`, `Mathf.MoveTowards`, `GetComponentInParent`, beágyazott prefab (nested prefab), `Button`, On Click (), kijelölt gomb (selected), `Select()`, Panel.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.14` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.14). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.14 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 15.1 Mit kér a terv?

Eddig mindent a játék **világába** építettünk: a hős, a goblin, a párkány unitban mért helyen áll, és a kamera mutatja meg belőle azt a darabot, amelyik éppen látszik. Most olyasmi következik, ami nem a világban van, hanem **a képernyőn**: akárhová megy a kamera, az életcsík a bal felső sarokban marad. Ez a réteg a **felhasználói felület** (user interface, UI); a játék közben látszó része a **HUD** (head-up display: a név a vadászgépek szélvédőre vetített műszereiből származik, amelyekhez nem kell lenézni).

A Cinderwood terve (GDD) a 9. pontjában lerajzolja a kész HUD-ot. Sok minden van rajta: élet, mana, töltetek, érmék, tárgyhelyek, képességikonok. Ezek közül most az kerül fel, amihez már van mit mutatni:

| A terv mondata | Ebben a fejezetben |
|---|---|
| `[HP ##########----]` a bal felső sarokban | életcsík a hősnek |
| *A red vignette fades in when the player is hit…* | sebzésjelző: vörös villanás, amely elhalványul |
| *Enemy health bars float above enemies and are hidden until the first hit.* | lebegő életcsík a goblin és a gomba fölött, amely az első találatig rejtve marad |
| *Pause: Resume, Restart from checkpoint, Options, Main Menu* | szünetpanel két gombbal: **Resume** és **Restart** |

A mana és a képességsáv a 18. fejezetben érkezik (addig nincs mana), a tárgyhelyek a 19.-ben, a főmenü és a beállítások a 21.-ben. A terv szerint a játék feliratai angolul vannak, ezért a gombokra is angol szó kerül.

Miért most? Két okból. Az egyik gyakorlati: a 13. fejezet óta van, aki bánt, és te **nem látod, hány életed maradt**. Egy játék, amely eltitkolja a játékos elől a legfontosabb számát, igazságtalannak érződik, akkor is, ha a szabályai rendben vannak. A másik ok a 11. fejezet ígérete: a `Health` script eseményekkel szól, ha történik vele valami, és nem tudja, ki figyel rá. Most kiderül, mennyit ér ez: a HUD úgy épül rá a játékra, hogy a hős, a goblin és a gomba scriptjeibe **egyetlen sort sem** kell beírni.

## 15.2 A vászon: Canvas

A Unityben minden, ami a felületen megjelenik, egy **Canvas** (vászon) nevű objektum gyereke. A Canvas az a felület, amelyre a UI elemei kerülnek; ami nincs Canvas alatt, az nem rajzolódik ki.

1. A felső menüben válaszd a **GameObject > UI (Canvas) > Canvas** pontot.

<p class="figure"><img class="shot" src="img/ch15-ui-menu.png" alt="A GameObject menü UI (Canvas) almenüje: Image, Text - TextMeshPro, Raw Image, Panel; Button - TextMeshPro, Dropdown - TextMeshPro, Input Field - TextMeshPro; Toggle, Slider, Scrollbar, Scroll View; Raycast Receiver; Canvas, Event System; Legacy" width="400"></p>

A **UI (Canvas)** almenü: innen kerül a jelenetbe a fejezet minden eleme. (Fölötte a **UI Toolkit** a Unity másik, újabb felületrendszere: ebben a jegyzetben nem használjuk.)

2. A Hierarchyben két új objektum jelent meg a jelenet gyökerében: `Canvas` és `EventSystem`. A `Canvas` neve legyen `HUD`.

Nézz a Scene nézetre, és jelöld ki a `HUD` objektumot. Valószínűleg semmit nem látsz belőle. Kattints duplán a `HUD` nevére a Hierarchyben: a nézet messzire eltávolodik, és megjelenik egy hatalmas fehér keret. A pálya a bal alsó sarkában porszemnyi.

Ez nem hiba. A Canvas **Render Mode** értéke *Screen Space - Overlay*: az ilyen vászon nincs a világban, a kamerához sincs köze, hanem a kész képre kerül rá, legfölülre. A Scene nézetben mégis mutatni kell valahol, ezért a Unity úgy rajzolja ki, hogy **egy képpont egy unit**. A Game nézetem most 945 × 532 képpont, a keret tehát 945 unit széles; a pályánk 9 unit magas. A kettőnek semmi köze egymáshoz, és ezt jó megjegyezni: **a világ unitban, a képernyő képpontban mér.**

A gyakorlati következmény: a HUD-ot nem a Scene nézetben, hanem a **Game nézetben** figyeljük, az elemeit pedig az Inspectorban, számokkal helyezzük el. Kattints duplán a `Player` objektumra, hogy a Scene nézet visszatérjen a pályához.

A `HUD` Inspectorában négy component van:

| Component | Mit csinál? |
|---|---|
| **Rect Transform** | A UI elemek Transformja (15.3. pont). A Canvasé szürke: *Some values driven by Canvas.* A vászon mindig akkora, mint a képernyő. |
| **Canvas** | Maga a vászon. A **Render Mode** dönti el, hol él: a képernyőn vagy a világban. |
| **Canvas Scaler** | Azt szabja meg, mekkorák legyenek az elemek különböző méretű képernyőkön. |
| **Graphic Raycaster** | Megkeresi, melyik UI elem van az egér alatt. Nélküle nem lehetne gombra kattintani. |

A Canvas és minden gyereke a beépített `UI` layerre kerül: ezzel nincs teendő.

### Minden képernyőn ugyanakkora

A **Canvas Scaler** alapbeállítása *Constant Pixel Size*: ami 400 képpont széles, az minden képernyőn 400 képpont. Egy 1280 képpont széles laptopon ez a kép közel harmada, egy 4K-s monitoron alig a tizede. Az életcsík így az egyik gépen otromba, a másikon olvashatatlan.

3. A **Canvas Scaler** componenten állítsd be:

| Mező | Érték |
|---|---|
| **UI Scale Mode** | *Scale With Screen Size* |
| **Reference Resolution** | X `1920`, Y `1080` |
| **Screen Match Mode** | *Match Width Or Height* |
| **Match** | `0.5` |

A **Reference Resolution** a tervezőlapunk: mostantól úgy számolunk, mintha a képernyő mindig 1920 × 1080 képpontos lenne, a Unity pedig az egész vásznat akkorára nagyítja vagy kicsinyíti, amekkora a valódi képernyő. Egy 400 széles csík így mindenhol a kép szélességének nagyjából ötöde. A **Match** arról szól, mi történjen, ha a képarány más, mint a tervezőlapé: `0` esetén a szélesség, `1` esetén a magasság szerint méretez, `0.5` a kettő között félúton áll.

<p class="figure"><img class="shot" src="img/ch15-canvas.jpg" alt="A szerkesztő a kijelölt HUD objektummal: a Hierarchyben a HUD és alatta az EventSystem; az Inspectorban szürke Rect Transform, Canvas (Render Mode: Screen Space - Overlay), Canvas Scaler (Scale With Screen Size, 1920 × 1080, Match Width Or Height, Match 0.5), Graphic Raycaster" width="747"></p>

① a `HUD` a jelenet gyökerében (a kép a fejezet végi állapotot mutatja, a gyerekei ezután készülnek el) · ② **Render Mode:** *Screen Space - Overlay* · ③ **UI Scale Mode:** *Scale With Screen Size* · ④ **Match:** `0.5` · ⑤ az `EventSystem`

A képen a Rect Transform **Scale** értéke 0,49: a Game nézetem 532 képpont magas, a tervezőlap 1080, a Canvas Scaler tehát körülbelül a felére kicsinyít. Ezt a számot nem te írod be: a Canvas Scaler állítja, és ha átméretezed a Game nézetet, vele változik.

### Az EventSystem

Az `EventSystem` objektumot nem kérted, mégis megjelent. Ő közvetít a bemenet és a felület között: számon tartja, melyik elem fölött áll az egér, melyik gomb van kijelölve, és a megfelelő elemnek szól, ha kattintás vagy billentyű érkezik. Két componentje van: az **Event System** és az **Input System UI Input Module**. Az utóbbi azért ez, mert a projekt az Input System csomagot használja; a felülethez saját, beépített akciókészlete van (mutatás, kattintás, navigálás, megerősítés), nem a mi `Player` mapünkből dolgozik.

Jelenetenként egy `EventSystem` kell. Ne töröld: nélküle a HUD megjelenik, de a gombjai nem reagálnak.

<!-- pdf-page-break -->

## 15.3 Rect Transform és horgonyok

Az első elem az életcsík kerete lesz: egy üres objektum, amely megmondja, **hol** van a csík, és **mekkora**.

1. A Hierarchyben kattints jobb gombbal a `HUD` objektumra: **Create Empty**. A neve legyen `HealthBar`.

Az Inspectorban nem Transform áll, hanem **Rect Transform**. Minden objektum ezt kapja, amelyik Canvas alatt jön létre. A különbség: a Transform egy **pontot** ír le a világban, a Rect Transform egy **téglalapot** a szülőjén belül.

| Mező | Mit jelent? |
|---|---|
| **Width, Height** | a téglalap mérete (a tervezőlap képpontjaiban) |
| **Anchors** (horgony) | a **szülő** melyik pontjához igazodik az elem |
| **Pivot** | az elem **saját** viszonyítási pontja: (0, 0) a bal alsó, (1, 1) a jobb felső sarka, (0.5, 0.5) a közepe |
| **Pos X, Pos Y** | a pivot távolsága a horgonytól |

Az új elem horgonya a szülő közepe, a pivotja a saját közepe, a helye (0, 0): pontosan a képernyő közepén áll. Az életcsíknak a bal felső sarokban a helye.

2. A Rect Transform bal felső részén van egy négyzet (fölötte *center*, mellette *middle* felirattal). Kattints rá: megnyílik az **Anchor Presets** tábla.

<p class="figure"><img class="shot" src="img/ch15-anchors.png" alt="Az Anchor Presets tábla a Rect Transform fölött; a fejlécében: Shift: Also set pivot, Alt: Also set position; oszlopok: left, center, right, stretch; sorok: top, middle; a center és a middle metszete van kijelölve" width="400"></p>

Az **Anchor Presets** tábla felső része. Az oszlop a vízszintes, a sor a függőleges igazodást adja meg; a *stretch* azt jelenti: nyúljon együtt a szülővel.

3. Tartsd lenyomva a **Shift** billentyűt (a fejléc szerint: *Also set pivot*, a pivot is álljon át), és kattints a **top** sor **left** oszlopában álló rajzra.
4. Írd be: **Pos X** `40`, **Pos Y** `-40`, **Width** `400`, **Height** `40`.

A horgony most a képernyő bal felső sarka, a pivot a csík bal felső sarka, a kettő távolsága 40 jobbra és 40 lefelé. Az Y azért negatív, mert a felületen is fölfelé nő, mi pedig a felső széltől lefelé mérünk.

**Miért számít, hová horgonyzol?** Amíg a képernyő 16:9 arányú, mindegy: a csík ott van, ahová tetted. A horgony akkor dolgozik, amikor a képernyő **más alakú**: ha a kép szélesebb lesz, a bal felső sarokhoz horgonyzott csík a saroknál marad, a középre horgonyzott viszont a középponttól tartja a távolságát, és beljebb kerül a képen. A szabály egyszerű: **minden elem ahhoz a szélhez vagy sarokhoz legyen horgonyozva, amelyikhez tartozik.** Az életcsík a bal felső sarokhoz, egy érmeszámláló a jobb felsőhöz, a tárgyhelyek az alsó szélhez, egy felugró ablak a középhez.

## 15.4 Az életcsík darabjai

A csík három elemből áll, mind a `HealthBar` gyereke vagy unokája:

```
HUD
└── HealthBar        üres: a csík helye és mérete
    ├── Background   Image: sötét háttér
    │   └── Fill     Image: a piros kitöltés, ez fogy
    └── Label        szöveg: HP
```

### A háttér

1. Jobb gomb a `HealthBar` objektumon: **UI (Canvas) > Image**. A neve legyen `Background`.
2. Nyisd meg az Anchor Presets táblát, tartsd lenyomva az **Alt** billentyűt (*Also set position*), és kattints a jobb alsó rajzra: a **stretch** sor **stretch** oszlopára.

A Rect Transform mezői megváltoztak: a Pos X, Pos Y, Width, Height helyén **Left, Top, Right, Bottom** áll, mindegyik `0`. A *stretch* horgonynál nem méretet adsz meg, hanem azt, hogy az elem széle **mennyivel legyen beljebb** a szülő szélénél. Négy nulla: a háttér pontosan kitölti a `HealthBar` téglalapját, és ha a csíkot egyszer átméretezed, vele nyúlik.

3. A **Left** legyen `70`: a csík bal oldalán ennyi hely marad a feliratnak.
4. Az **Image** componenten kattints a **Color** sávjára. A színválasztó ablak legördülő listájában válaszd az *RGB 0-255* módot, a **Hexadecimal** mezőbe írd: `1B1522`, az **A** mezőbe: `220`.

<p class="figure"><img class="shot" src="img/ch15-color.png" alt="A Background objektum Inspectora (Rect Transform stretch horgonnyal, Left 70; Canvas Renderer; Image) és mellette a Color ablak: színkör, RGB 0-255 mód, R 27, G 21, B 34, A 220, Hexadecimal 1B1522" width="300"></p>

A színnek négy csatornája van: vörös, zöld, kék és **alfa** (A). Az alfa az átlátszatlanság: `255` teljesen takar, `0` teljesen átlátszó. A háttér 220-as alfája éppen csak átengedi a mögötte lévő erdőt, ettől a csík nem tűnik a képre ragasztott matricának.

A **Source Image** mező üresen maradt (*None (Sprite)*). Az ilyen `Image` egyszínű téglalapot rajzol: a háttérnek ez elég.

### A kitöltés

A kitöltéshez kép is kell, mindjárt kiderül, miért. Egy fehér négyzet megteszi:

1. A Project ablakban hozd létre az `Assets/_Project/Sprites` mappát, és benne jobb gomb: **Create > 2D > Sprites > Square**. A neve maradjon `Square`.
2. Jobb gomb a `Background` objektumon: **UI (Canvas) > Image**. A neve legyen `Fill`.
3. Anchor Presets, **Alt** lenyomva, **stretch / stretch**; utána a **Left, Top, Right, Bottom** mind `4`. A kitöltés így körben 4 képponttal kisebb a háttérnél: ez adja a csík keretét.
4. **Color:** `C8323C`, az **A** maradjon `255`.
5. **Source Image:** húzd rá a `Square` képet.

Amint az `Image` képet kapott, új sorok jelentek meg alatta. Az **Image Type** mondja meg, hogyan töltse ki a kép a téglalapot:

| Image Type | Mit csinál? |
|---|---|
| *Simple* | a kép egyszerűen kitölti a téglalapot |
| *Sliced* | a kép sarkai nem nyúlnak, csak a közepe (keretekhez, gombokhoz; a 3. fejezet Draw Mode beállításának rokona) |
| *Tiled* | a kép csempeként ismétlődik |
| *Filled* | a képnek csak egy része rajzolódik ki: annyi, amennyit a **Fill Amount** megad |

6. **Image Type:** *Filled*; **Fill Method:** *Horizontal*; **Fill Origin:** *Left*.
7. Húzd a **Fill Amount** csúszkáját, és nézd a Game nézetet: a piros sáv jobbról fogy. `1` a teli csík, `0` az üres. A végén állítsd vissza `1`-re.

Ezért kellett a kép: az **Image Type** sor csak akkor létezik, ha van Source Image. A fehér négyzetet a **Color** színezi be, ahogy a Sprite Renderernél megszoktad: a fehér képpont a beállított színt veszi fel.

A csíkot úgy is lehetne fogyasztani, hogy a szélességét írjuk át. A *Filled* kép azért jobb, mert egyetlen 0 és 1 közötti számot kér, a méretekhez nem nyúl, és nem csak vízszintesen tud fogyni: a *Radial 360* módja körbe forogva tölt, ebből lesz a 18. fejezetben a képességek visszaszámláló órája.

<p class="figure"><img class="shot" src="img/ch15-fill.jpg" alt="A szerkesztő a kijelölt Fill objektummal: a Hierarchyben HUD, HealthBar, Background, Fill, Label; a Game nézet bal felső sarkában HP felirat és piros csík; az Inspectorban Rect Transform stretch horgonnyal, Image: Source Image Square, Image Type Filled, Fill Method Horizontal, Fill Origin Left, Fill Amount 1" width="747"></p>

① a `Fill` a `Background` gyereke · ② *stretch* horgony mindkét irányban · ③ **Source Image:** `Square` · ④ **Image Type:** *Filled* · ⑤ **Fill Amount:** ezt a számot írja majd a script

### A felirat és a TextMeshPro

1. Jobb gomb a `HealthBar` objektumon: **UI (Canvas) > Text - TextMeshPro**.

Az első alkalommal felugrik a **TMP Importer** ablak:

<p class="figure"><img class="shot" src="img/ch15-tmp-importer.png" alt="A TMP Importer ablak két résszel: TMP Essentials (Import TMP Essentials gomb) és TMP Examples &amp; Extras (szürke gomb)" width="560"></p>

A **TextMeshPro** (röviden TMP) a Unity szövegmegjelenítője. Ahhoz, hogy működjön, néhány fájlnak a projektben kell lennie: egy betűtípusnak, a rajzolóprogramjainak (shader) és a beállításainak. Ezek az *alapvető kellékek*.

2. Kattints az **Import TMP Essentials** gombra, várd meg, amíg a Unity végez, aztán zárd be az ablakot. (Az alsó, *Examples & Extras* rész nem kell.)

A Project ablakban megjelent az `Assets/TextMesh Pro` mappa. Ez mostantól a projekt része: a következő commitba bekerül.

3. Az új objektum neve legyen `Label`. Anchor Presets, **Shift** és **Alt** lenyomva: a **stretch** sor **left** oszlopa (a felirat a csík bal széléhez tapad, és a teljes magasságát kitölti). **Pos X** `0`, **Width** `60`, **Top** `0`, **Bottom** `0`.
4. A **TextMeshPro - Text (UI)** componenten:

| Mező | Érték |
|---|---|
| a szövegdoboz | `HP` |
| **Font Style** | **B** (félkövér) |
| **Font Size** | `28` |
| **Alignment** | vízszintesen balra, függőlegesen középre |

A betűtípus a **Font Asset** mezőben áll: *LiberationSans SDF*. A **font asset** nem maga a betűfájl, hanem egy belőle készített kép (atlasz), amelyről a TMP a betűket kirajzolja; ettől marad éles a szöveg akkor is, ha nagyra nő. Ez az atlasz üresen indul, és akkor kerül rá egy betű, amikor először leírod. Ha tehát új betűt gépelsz be, a `LiberationSans SDF` fájl megváltozik, és ott lesz a commitolandó fájlok között: ez így van rendjén. A magyar ékezetes betűket, az **ő** és az **ű** betűt is ismeri.

A menüben a **Legacy** pont alatt megtalálod a régi *Text* elemet is. Új projektben ne használd: életlenebb, és kevesebbet tud.

## 15.5 A csík követi az életet

A csík megvan, de nem tud semmit a hősről. Honnan tudja meg, hogy fogyott az élet?

Az egyik út: a csík **minden képkockában megkérdezi** a hőst (`Update`). Működne, de másodpercenként hatvanszor kérdezne olyasmit, ami percenként egyszer-kétszer változik. A másik út a 11. fejezeté: a `Health` **szól**, ha változás van, a csík pedig feliratkozik rá. A HUD ebben az esetben csak egy újabb feliratkozó a `PlayerHurt` és a `PlayerDeath` mellett.

A `Health` két eseménye közül azonban egyik sem jó erre. A `Damaged` a halálos találatnál nem szól (olyankor a `Died` jön helyette), és egyik sem szólna, ha az élet egyszer **nőne** (a 19. fejezet gyógyitala ilyen lesz). A csíknak egyetlen dolgot kell tudnia: *megváltozott a szám*. Ennek saját esemény jár.

Nyisd meg a `Health` scriptet. A másik két esemény mellé:

```csharp
    public event Action HealthChanged;
```

A `TakeDamage` metódusban a kivonás után:

```csharp
        _currentHealth = Mathf.Max(_currentHealth - amount, 0);
        OnHealthChanged();
```

A `Kill` metódusban ugyanígy:

```csharp
        _currentHealth = 0;
        OnHealthChanged();
```

És a másik két `On…` metódus mellé:

```csharp
    private void OnHealthChanged()
    {
        HealthChanged?.Invoke();
    }
```

Az esemény a halál kezelése (`Die`) **előtt** szól: a csík előbb kiürül, és csak utána történik minden más. Paramétere nincs: aki kíváncsi az új értékre, kiolvassa a `CurrentHealth` tulajdonságból.

Most a csík scriptje. Hozd létre a `Scripts` mappában a `HealthBar` scriptet:

```csharp
using UnityEngine;
using UnityEngine.UI;

public class HealthBar : MonoBehaviour
{
    [SerializeField] private Health _health;
    [SerializeField] private Image _fill;

    private void OnEnable()
    {
        _health.HealthChanged += Health_HealthChanged;
    }

    private void OnDisable()
    {
        _health.HealthChanged -= Health_HealthChanged;
    }

    private void Start()
    {
        Refresh();
    }

    private void Health_HealthChanged()
    {
        Refresh();
    }

    private void Refresh()
    {
        _fill.fillAmount = (float)_health.CurrentHealth / _health.MaxHealth;
    }
}
```

- **`using UnityEngine.UI;`** Az `Image` típus ebben a névtérben van, ahogy a `Button` is.
- **`_fill.fillAmount`** ugyanaz a szám, amelyet az előbb a csúszkával állítottál.
- **A `(float)` nem dísz.** A `CurrentHealth` és a `MaxHealth` egész szám. Két egész osztása C#-ban egész: `8 / 10` eredménye `0`. A `(float)` az osztás előtt törtszámmá alakítja az elsőt, és így az eredmény `0.8`. Aki kihagyja, annak a csíkja az első sebzésnél teliből azonnal üresre vált.
- **Miért `Start`, és miért nem `Awake`?** A `Health` az `Awake` metódusában állítja be a kezdő életet. Azt, hogy két objektum `Awake` metódusa közül melyik fut előbb, nem tudhatjuk; azt viszont igen, hogy a `Start` minden `Awake` után jön (14.4. pont). A `Start`-ban kiolvasott érték tehát biztosan jó.
- **Fel- és leiratkozás** az `OnEnable` és az `OnDisable` párosában, ahogy a 11. fejezetben.

Kösd be:

1. Jelöld ki a `HealthBar` objektumot: **Add Component > Health Bar**.
2. **Health:** húzd rá a Hierarchyből a `Player` objektumot. **Fill:** húzd rá a `Fill` objektumot.

Play. Sétálj a tüskékre: a csík az ötödével rövidebb lett (kettő a tízből). Még négy találat, és üres; a pálya újraindul, a csík megint teli. Figyeld meg, mi történt: a `Player` objektumhoz és a scriptjeihez **nem nyúltál**, a hős nem tudja, hogy valaki mutatja az életét. Ha most letörölnéd a `HUD` objektumot, a játék ugyanúgy menne tovább, csak csík nélkül.

> **A függés iránya.** A felület ismeri a játékot, a játék nem ismeri a felületet. Ha fordítva lenne (a `Health` szólna név szerint a csíknak), akkor a goblin `Health` scriptje is keresné a HUD-ot, és minden új kijelző miatt a `Health` scriptet kellene bővíteni. Az esemény ezt a kötést vágja el.

## 15.6 Sebzésjelző

Az életcsík a sarokban van, harc közben pedig a szemed a hősön. A terv ezért egy második jelzést is kér, amelyet nem lehet nem észrevenni: találatkor az egész kép vörösbe hajlik, aztán kitisztul.

1. Jobb gomb a `HUD` objektumon: **UI (Canvas) > Image**. A neve legyen `DamageFlash`.
2. Anchor Presets, **Alt** lenyomva, **stretch / stretch**: a négy mező `0`.

A Game nézetet fehér lap takarja el: a kép most a teljes vásznat, vagyis a teljes képernyőt kitölti.

3. **Color:** `B4141E`, az **A** legyen `0`. A lap eltűnt: ott van, csak teljesen átlátszó.
4. Vedd ki a pipát a **Raycast Target** mellől.
5. A Hierarchyben húzd a `DamageFlash` objektumot a `HealthBar` **fölé**, hogy a `HUD` első gyereke legyen.

Két új szabály van ebben a két lépésben.

**Raycast Target.** A bepipált `Image` „felfogja” az egeret: ha rákattintasz, a kattintás nála megáll, és nem jut el a mögötte lévő elemhez. Ez az átlátszó képre is igaz. Egy teljes képernyős, láthatatlan kép, amely elnyeli a kattintásokat, alattomos hiba: a gombok ott vannak, látszanak, és nem működnek. Ami csak dísz, arról vedd le a pipát.

**Rajzolási sorrend.** A Canvason belül nincs Sorting Layer és Order in Layer. A sorrendet **a Hierarchy adja**: a gyerekek fentről lefelé rajzolódnak ki, tehát **ami lejjebb áll a listában, az takar**. A `DamageFlash` azért lett az első, hogy a vörös réteg az életcsík **alá** kerüljön: a csík a villanás alatt is tisztán olvasható.

Hozd létre a `DamageFlash` scriptet. Először az a fele, amelyik felvillantja a képet:

```csharp
using UnityEngine;
using UnityEngine.UI;

[RequireComponent(typeof(Image))]
public class DamageFlash : MonoBehaviour
{
    [SerializeField] private Health _health;
    [SerializeField] private float _maxAlpha = 0.25f;
    [SerializeField] private float _fadeTime = 0.4f;

    private Image _image;
    private float _alpha;

    private void Awake()
    {
        _image = GetComponent<Image>();
        SetAlpha(0f);
    }

    private void OnEnable()
    {
        _health.Damaged += Health_Damaged;
        _health.Died += Health_Died;
    }

    private void OnDisable()
    {
        _health.Damaged -= Health_Damaged;
        _health.Died -= Health_Died;
    }

    private void Health_Damaged(Vector2 sourcePosition)
    {
        SetAlpha(_maxAlpha);
    }

    private void Health_Died()
    {
        SetAlpha(_maxAlpha);
    }

    private void SetAlpha(float alpha)
    {
        _alpha = alpha;

        Color color = _image.color;
        color.a = _alpha;
        _image.color = color;
    }
}
```

Ez a változat a találatkor vörösre váltja a képet, és úgy is hagyja. A halványítás az `Update` dolga; az `OnDisable` után:

```csharp
    private void Update()
    {
        if (_alpha <= 0f)
        {
            return;
        }

        float step = _maxAlpha / _fadeTime * Time.deltaTime;
        SetAlpha(Mathf.MoveTowards(_alpha, 0f, step));
    }
```

- **`[RequireComponent(typeof(Image))]`** A script csak `Image` mellett él meg. Ez a sor az osztály fölött azt kéri a Unitytől: ha valaki olyan objektumra teszi a scriptet, amelyen nincs `Image`, tegyen rá egyet, és ne engedje levenni, amíg a script ott van. A `GetComponent<Image>()` így soha nem ad üreset.
- **Két esemény.** Itt nem a szám érdekel, hanem az, hogy **fájt**. A `Damaged` a túlélt találatnál szól, a `Died` a halálosnál; a kép mindkettőnél felvillan.
- **`Mathf.MoveTowards(honnan, hová, lépés)`** a `honnan` értéket legfeljebb `lépés` nagyságú lépéssel közelíti a `hová` felé, és nem megy túl rajta. A lépés képkockánként `_maxAlpha / _fadeTime * Time.deltaTime`: a teljes út és a rászánt idő hányadosa a sebesség, a `deltaTime` pedig a képkocka hossza. Így az elhalványulás pontosan `_fadeTime` másodpercig tart, akármilyen gyors a gép.
- **Az `Update` elején a korai kilépés** miatt a script a játék nagy részében semmit nem csinál: ha a kép már átlátszó, nincs mit halványítani.
- **Az alfa a kódban 0 és 1 közötti törtszám.** A színválasztóban 0-tól 255-ig írtad; a `Color` típus mind a négy csatornát 0 és 1 között tárolja. A `0.25f` a színválasztó nyelvén körülbelül 64.

### A csapda: a szín másolat

A `SetAlpha` utolsó három sora nehézkesnek tűnik. Miért nem elég ennyi?

```csharp
        _image.color.a = _alpha;
```

Próbáld ki: a Unity le sem fordítja. A hibaüzenet lényege: *Cannot modify the return value of 'Graphic.color' because it is not a variable.*

A `Color` nem osztály, hanem **`struct`**, akárcsak a `Vector2` és a `Vector3`. A különbség a másolásnál látszik. Ha egy osztály példányát adod tovább, a másik fél **ugyanazt** az objektumot kapja meg. Ha egy `struct` értékét, akkor **másolatot** kap róla. Az `_image.color` tehát nem a kép színét adja a kezedbe, hanem egy másolatát; ha annak írnád át az alfáját, a másolat változna, amelyet a következő pillanatban eldob a program. A fordító ezt észreveszi, és nem engedi.

A megoldás mindig ugyanaz a három lépés: **kiveszed** egy változóba, **módosítod**, **visszaírod** az egészet. Ugyanez a helyzet a `transform.position` egyetlen koordinátájával is: `transform.position.x = 3f;` helyett változó, módosítás, visszaírás.

### Bekötés és próba

1. Jelöld ki a `DamageFlash` objektumot: **Add Component > Damage Flash**. **Health:** húzd rá a `Player` objektumot.
2. Play, és sétálj a tüskékre.

<p class="figure"><img class="shot" src="img/ch15-flash.jpg" alt="A Game nézet a találat pillanatában: az egész képet halvány vörös réteg fedi; a bal felső sarokban HP felirat és rövidebb életcsík; a hős a sérülés pózában" width="560"></p>

A találat pillanata: a vörös réteg az egész képen ott van, az életcsík fölötte olvasható marad.

A **Max Alpha** `0.25`: negyedrész. Kevésnek hangzik, de írj a helyére `0.5`-öt, és nézd meg: a vörös jóval erősebb, mint amire a számból számítanál. Az áttetsző rétegek erejét nem lehet a számból megbecsülni, ezért **mindig a Game nézetben, szemre állítsd be**. Egy sebzésjelző akkor jó, ha észreveszed, de nem takarja el, mi bánt éppen.

(A terv *vignette*-et ír: olyan réteget, amely a kép szélein erős, a közepén átlátszó. Ahhoz egy megrajzolt kép kell Source Image-nek; a script ugyanez maradna.)

## 15.7 Életcsík az ellenségek fölött

A terv szerint az ellenség csíkja **a feje fölött lebeg**, és **az első találatig nem látszik**. A második feltétel a fontosabb: ha minden ellenség fölött ott volna a teli csík, a pálya tele lenne fölösleges jelzéssel. A csík akkor jelenik meg, amikor mondanivalója van.

Hol lakjon ez a csík? A `HUD` vászna a képernyőhöz van ragasztva, a goblin viszont a világban sétál. Két megoldás van. Az egyik: a csík a HUD-on marad, és egy script minden képkockában átszámolja a goblin világbeli helyét képernyőpontra. A másik: a csík **a világba költözik**, a goblin gyerekeként, és magától megy vele. Ehhez a Canvasnak van egy harmadik Render Mode értéke: a **World Space**.

### A vászon a világban

1. Jobb gomb a `Goblin` objektumon: **UI (Canvas) > Canvas**. A neve legyen `EnemyHealthBar`. (Új `EventSystem` nem jön létre: egy már van.)
2. A **Canvas** componenten a **Render Mode** legyen *World Space*.

A Rect Transform mezői kivilágosodtak: a világban élő vásznat te helyezed el. Az **Event Camera** mező alatt sárga figyelmeztetés áll (*A World Space Canvas with no specified Event Camera may not register UI events correctly.*). Ez a kattintásokról szól; a csíkra senki nem kattint, a mező maradhat üres.

3. Írd be a Rect Transform mezőit:

| Mező | Érték |
|---|---|
| **Pos X, Pos Y, Pos Z** | `0`, `1.3`, `0` |
| **Width, Height** | `100`, `12` |
| **Scale** | X `0.01`, Y `0.01`, Z `0.01` |

> **Tipikus hiba: a képernyőnyi életcsík.** A World Space vászon mérete **unitban** értendő. A 100 széles vászon 100 unit: hosszabb, mint az egész pálya. Lehetne a szélességet `1`-re, a magasságot `0.12`-re írni, de akkor a gyerekek minden mérete és margója is századokban lenne. A bevett megoldás a fenti: a számok „képpontosak” maradnak, a **Scale** pedig századrészére zsugorítja az egészet. 100 × 0,01 = 1 unit széles, 12 × 0,01 = 0,12 unit magas csík lesz belőle, 1,3 unittal a goblin talppontja fölött.

4. A **Canvas** componenten: **Sorting Layer:** `Foreground`; **Order in Layer:** `10`.

A világban élő vászon ugyanúgy sorba áll a sprite-okkal, mint egy Sprite Renderer (2. fejezet), ezért neki is van Sorting Layere. A `Foreground` layeren semmi nem takarja el.

5. Építsd fel a csíkot, ahogy a 15.4. pontban:
    - `Background`: jobb gomb az `EnemyHealthBar` objektumon, **UI (Canvas) > Image**; *stretch / stretch*, mind a négy mező `0`; Color `1B1522`, A `220`.
    - `Fill`: jobb gomb a `Background` objektumon, **UI (Canvas) > Image**; *stretch / stretch*, mind a négy mező `2`; Color `C8323C`; Source Image `Square`; Image Type *Filled*, *Horizontal*, *Left*.

<p class="figure"><img class="shot" src="img/ch15-world-space.jpg" alt="Scene nézet: a goblin feje fölött piros életcsík, a kijelölés keretével; az Inspectorban EnemyHealthBar: Rect Transform Pos Y 1.3, Width 100, Height 12, Scale 0.01; Canvas: Render Mode World Space, Event Camera None a sárga figyelmeztetéssel, Sorting Layer Foreground, Order in Layer 10; Canvas Scaler szürke World móddal" width="747"></p>

① a csík a goblin fölött a Scene nézetben · ② **Width** `100`, **Height** `12` · ③ **Scale** `0.01` · ④ **Render Mode:** *World Space* · ⑤ **Sorting Layer:** `Foreground`

### A script két új képessége

A `HealthBar` script majdnem jó ide is. Két dolog hiányzik: a csíknak **el kell tudnia rejtőzni**, és jó volna, ha nem kellene minden ellenségnél kézzel megmutatni neki, kinek az életét figyelje.

Két új mező:

```csharp
    [SerializeField] private GameObject _background;
    [SerializeField] private bool _hideWhenFull;
```

Egy új metódus az `OnEnable` elé:

```csharp
    private void Awake()
    {
        if (_health == null)
        {
            _health = GetComponentInParent<Health>();
        }
    }
```

És a `Refresh` vége:

```csharp
    private void Refresh()
    {
        _fill.fillAmount = (float)_health.CurrentHealth / _health.MaxHealth;

        if (_hideWhenFull)
        {
            bool isDamaged = _health.CurrentHealth < _health.MaxHealth;
            _background.SetActive(isDamaged && !_health.IsDead);
        }
    }
```

- **`GetComponentInParent<Health>()`** a keresett componentet először magán az objektumon keresi, aztán a szülőjén, a nagyszülőjén, egészen a gyökérig. Ha a **Health** mező üres, a csík megkeresi a gazdáját. A hős csíkjánál ez nem működne (a `HUD` nem a `Player` gyereke), ott a mezőt továbbra is kézzel töltjük ki; az ellenségeknél viszont így **ugyanaz a csík bármelyik ellenségre rátehető**.
- **`SetActive(false)`** az objektumot a gyerekeivel együtt kikapcsolja: nem rajzolódik ki. A `Background` gyereke a `Fill`, így egyetlen hívás az egész csíkot elrejti. Magát a script objektumát nem kapcsolhatnánk ki: a kikapcsolt objektumon lefut az `OnDisable`, a csík leiratkozna, és soha többé nem tudná meg, hogy megsebezték.
- **A feltétel két fele:** a csík akkor látszik, ha a gazdája megsérült, **és** még él. A halott goblin fölött ne lebegjen üres csík, amíg a teste a földön fekszik.

Kösd be:

1. Jelöld ki az `EnemyHealthBar` objektumot: **Add Component > Health Bar**. A **Health** maradjon üres; **Background:** `Background`; **Fill:** `Fill`; **Hide When Full:** pipa.
2. Jelöld ki a `HUD` alatt a `HealthBar` objektumot is: a **Background** mezőbe húzd be a saját `Background` gyerekét; a **Hide When Full** maradjon üres. (A hős csíkja mindig látszik.)

<p class="figure"><img class="shot" src="img/ch15-healthbar-inspector.png" alt="A HUD HealthBar objektumának Inspectora: Rect Transform top és left horgonnyal, Pos X 40, Pos Y -40, Width 400, Height 40, Pivot 0 és 1; Health Bar script: Health: Player (Health), Background: Background, Fill: Fill (Image)" width="300"></p>

A hős csíkja a HUD-on: a **Health** mezőben a `Player`.

> **Tipikus hiba: a másik `Background`.** A jelenetben most három `Background` nevű objektum van: a háttérrétegek csoportja a 2. fejezetből és a két csík háttere. Ha a mezőt a végén álló körrel (⊙) töltöd ki, a listában nem látszik, melyik melyik. Húzd be a Hierarchyből azt, amelyik az adott csík gyereke.

### Prefabból prefabba

A csíkból prefab lesz, hogy a gombára is rá lehessen tenni.

1. Húzd az `EnemyHealthBar` objektumot a Hierarchyből az `Assets/_Project/Prefabs` mappába.

Az `EnemyHealthBar` most prefab, és egy másik prefab példányának, a `Goblin` objektumnak a gyereke. A prefabok egymásba ágyazhatók: ez a **beágyazott prefab** (nested prefab). A csík ikonján viszont kis **+** jel áll: a jelenetbeli goblin megkapta a csíkot, a `Goblin` **prefab** még nem tud róla. Ha most behúznál egy második goblint, annak nem lenne csíkja.

2. Jelöld ki a `Goblin` objektumot, és az Inspector tetején nyisd le az **Overrides** listát (3. fejezet).

<p class="figure"><img class="shot" src="img/ch15-overrides.png" alt="A Goblin Inspectorának teteje a lenyitott Overrides listával: Review, Revert or Apply Overrides, on Goblin, in Scene; a listában az EnemyHealthBar zöld plusz jellel; alul Revert All és Apply All gomb" width="300"></p>

Az eltérés a mintától: egy hozzáadott gyerek.

3. **Apply All.** A **+** jel eltűnt: a csík a `Goblin` prefab része.
4. Húzd a Project ablakból az `EnemyHealthBar` prefabot a Hierarchyben a `SporeMushroom` objektum **sorára**, hogy a gyereke legyen. Ellenőrizd a Rect Transformját: **Pos X** `0`, **Pos Y** `1.3`.
5. Jelöld ki a `SporeMushroom` objektumot: **Overrides > Apply All**.

A gombánál semmit nem kellett beállítani a scripten: a csík megkereste a szülőjén a `Health` componentet.

Play. A goblin és a gomba fölött nincs csík. Lőj a goblinra egy tűzgolyót: megjelenik a csík, félig tele (a tűzgolyó 3 életet visz a 6-ból). A második találatra a goblin összeesik, és a csík eltűnik. A gomba csíkja egy találat után a negyedénél áll.

<p class="figure"><img class="shot" src="img/ch15-enemy-bar.jpg" alt="A Game nézet: a goblin fölött félig telt kis életcsík; a varázsló előtte áll; a bal felső sarokban a hős életcsíkja" width="560"></p>

Egy találat után: a goblin csíkja a felénél jár. Ugyanaz a `HealthBar` script fut a képernyő sarkában és a goblin feje fölött.

A goblin jobbra-balra fordul, a csík mégsem fordul vele. A 13. fejezetben a goblint a Sprite Renderer **Flip X** mezőjével tükröztük, nem a Scale értékével: a tükrözés így csak a rajzot érinti, a gyerekeket nem. Ha a Scale X lenne −1, a csík is megfordulna, és jobbról balra fogyna.

## 15.8 A szünetpanel

A 13. fejezet végén az **Esc** megállította a játékot, de a képernyőn semmi nem jelezte, hogy szünet van: a játék egyszerűen megdermedt. Most kap egy panelt.

### A panel és a címe

1. Jobb gomb a `HUD` objektumon: **UI (Canvas) > Panel**. A neve legyen `PausePanel`.

A **Panel** nem új fajta elem: egy `Image`, amely eleve *stretch* horgonnyal jön létre, és kitölti a szülőjét. A `HUD` utolsó gyereke, tehát mindent takar, ami fölötte áll a listában.

2. **Color:** `000000`, **A** `180`. A játék elsötétül a panel mögött, de látszik: a játékos tudja, hogy a játéka ott várja.

A panel **Raycast Target** pipája maradjon bent: amíg a panel látszik, fogja fel a kattintásokat.

3. Jobb gomb a `PausePanel` objektumon: **UI (Canvas) > Text - TextMeshPro**. A neve legyen `Title`.

| Mező | Érték |
|---|---|
| **Pos X, Pos Y** | `0`, `160` |
| **Width, Height** | `600`, `100` |
| a szövegdoboz | `Paused` |
| **Font Style** | **B** |
| **Font Size** | `72` |
| **Alignment** | vízszintesen és függőlegesen is középre |

A cím horgonya a közép maradt: a panel elemei a képernyő közepéhez igazodnak.

### A gomb

4. Jobb gomb a `PausePanel` objektumon: **UI (Canvas) > Button - TextMeshPro**. A neve legyen `ResumeButton`; **Pos X** `0`, **Pos Y** `20`; **Width** `320`, **Height** `70`.
5. Nyisd le a gombot a Hierarchyben: a gyereke egy `Text (TMP)` nevű szöveg. A szövege legyen `Resume`, a **Font Size** `36`.

A gomb három részből áll:

| Rész | Mi a dolga? |
|---|---|
| **Image** (a gomb objektumán) | a gomb lapja. A Source Image a beépített `UISprite`, az Image Type *Sliced*: a lekerekített sarkok nem nyúlnak meg, akármekkora a gomb. |
| **Button** (ugyanott) | ettől gomb: figyeli az egeret és a billentyűket, színt vált, és megnyomáskor szól. |
| `Text (TMP)` (gyerek) | a felirat |

A **Button** component **Transition** része azt írja le, hogyan jelzi a gomb az állapotát. Az alapbeállítás *Color Tint*: a gomb lapja más színt kap, ha az egér fölötte áll (**Highlighted Color**), ha lenyomták (**Pressed Color**), ha ki van jelölve (**Selected Color**), és ha le van tiltva (**Disabled Color**).

6. A **Selected Color** legyen `FFC14D`.

Az alapértelmezett *Selected* szín szinte ugyanolyan fehér, mint a *Normal*. Egérrel ez nem tűnik fel. Billentyűzettel viszont a **kijelölt** gomb az, amelyet az Enter megnyom, és ha a kijelölés nem látszik, a játékos vakon nyomkod. A narancssárga gombról ránézésre tudni, hogy ő következik.

### Amit a gomb hív

A gomb megnyomásakor a `PauseController` scriptnek kell tennie valamit. Egészítsd ki (13.8. pont):

A fájl elejére:

```csharp
using UnityEngine.SceneManagement;
using UnityEngine.UI;
```

Két új mező:

```csharp
    [SerializeField] private GameObject _pausePanel;
    [SerializeField] private Button _firstButton;
```

Az `Awake` után:

```csharp
    private void Start()
    {
        _pausePanel.SetActive(false);
    }
```

Az `Update` után két új, `public` metódus:

```csharp
    public void Resume()
    {
        SetPaused(false);
    }

    public void RestartLevel()
    {
        Scene current = SceneManager.GetActiveScene();
        SceneManager.LoadScene(current.buildIndex);
    }
```

A `SetPaused` pedig így néz ki a végén:

```csharp
    public void SetPaused(bool isPaused)
    {
        _isPaused = isPaused;
        _pausePanel.SetActive(_isPaused);

        if (_isPaused)
        {
            Time.timeScale = 0f;
            _playerMap.Disable();
            _pauseAction.Enable();
            _firstButton.Select();
        }
        else
        {
            Time.timeScale = 1f;
            _playerMap.Enable();
        }
    }
```

- **A `Start` elrejti a panelt.** A jelenetben a panel bekapcsolva marad, hogy szerkeszteni lehessen; a játék indulásakor a script kapcsolja ki. Szerkesztés közben így a panel eltakarja a Game nézetet: ha zavar, vedd ki a pipát a neve mellől az Inspector tetején. A script akkor is megtalálja, mert a mezőn keresztül éri el.
- **`_pausePanel.SetActive(_isPaused)`** a panel pontosan akkor látszik, amikor szünet van. Egy sor, elágazás nélkül.
- **`RestartLevel`** ugyanaz a két sor, amellyel a 10. fejezetben a pálya újraindult. De most szünet közben töltjük újra a jelenetet: az idő áll, a `Player` map ki van kapcsolva. Ez az a helyzet, amelyre a 13.8. pont `OnDestroy` metódusa készült: amikor a jelenet lecserélődik, a `GameManager` megszűnik, és az `OnDestroy` visszaállítja az időt és a bemenetet. Az új jelenet rendben indul.
- **`_firstButton.Select()`** kijelöli az első gombot. Az egérnek erre nincs szüksége. Billentyűzettel viszont nincs mutató: a nyilak a **kijelölt** gombról lépnek tovább, az Enter a **kijelölt** gombot nyomja meg. Ha egy sincs kijelölve, nincs honnan elindulni.

### Bekötés

1. Jelöld ki a `GameManager` objektumot. **Pause Panel:** húzd rá a `PausePanel` objektumot; **First Button:** húzd rá a `ResumeButton` objektumot.
2. Jelöld ki a `ResumeButton` objektumot. A **Button** component alján az **On Click ()** lista üres. Kattints az alatta lévő **+** jelre.
3. Az új sor *None (Object)* mezőjébe húzd be a Hierarchyből a `GameManager` objektumot.
4. A sor jobb oldalán a *No Function* listából válaszd: **PauseController > Resume ()**.

<p class="figure"><img class="shot" src="img/ch15-onclick.png" alt="A ResumeButton Button componente: Interactable, Transition: Color Tint, a színek között a narancssárga Selected Color, Navigation: Automatic; alul az On Click lista lenyitott függvénylistája: No Function, GameObject, Transform, PauseController; a PauseController almenüjében többek között RestartLevel (), Resume (), SetPaused (bool)" width="400"></p>

Az **On Click ()** függvénylistája. A behúzott objektum minden componentje külön almenüt kap; a `PauseController` almenüjében ott a három `public` metódusunk a Unity saját metódusai között.

Az **On Click ()** a gomb eseménye, és amit itt csinálsz, az feliratkozás, csak éppen nem kódból, hanem az Inspectorban. A listában a component **`public`** metódusai jelennek meg: ezért lett `public` a `Resume` és a `RestartLevel`. A lista a `SetPaused (bool)` metódust is felkínálja, a gombot arra is rá lehetne kötni. Azért kapott mégis külön metódust, mert a `Resume` név az Inspectorban is megmondja, mit csinál a gomb.

5. Jelöld ki a `ResumeButton` objektumot, és másold le (**Ctrl+D**). A másolat neve legyen `RestartButton`, a **Pos Y** `-70`, a gyerekének szövege `Restart`.
6. A `RestartButton` **On Click ()** sorában a függvény legyen **PauseController > RestartLevel ()**. (A `GameManager` a másolással együtt jött.)

A másolás azért jó itt, mert a méret, a szín és a betűméret is jön vele: a két gomb biztosan egyforma.

### Próba

Play. A panel nem látszik. Nyomd meg az **Esc** billentyűt:

<p class="figure"><img class="shot" src="img/ch15-pause.jpg" alt="A szerkesztő Play módban, szünet alatt: a Game nézetben elsötétített játék, Paused felirat, alatta narancssárga Resume és fehér Restart gomb; a Hierarchyben a HUD alatt PausePanel, Title, ResumeButton, RestartButton; az Inspectorban a GameManager Pause Controller scriptje: Pause Panel: PausePanel, First Button: ResumeButton (Button)" width="747"></p>

① a `PausePanel` és a gyerekei · ② a cím · ③ a kijelölt gomb narancssárga · ④ a `GameManager` két új mezője

Próbáld végig:

| Mit csinálsz? | Mi történik? |
|---|---|
| **Esc** | a panel megjelenik, a *Resume* narancssárga; még egy **Esc**, és eltűnik |
| kattintás a *Resume* gombon | a játék folytatódik |
| **le nyíl**, **fel nyíl** | a kijelölés a két gomb között lép |
| **Enter** | megnyomja a kijelölt gombot |
| **Space** | semmi: a felületen az Enter a megerősítés, a Space a hős ugrása |
| *Restart* (egérrel, vagy le nyíl és Enter) | a pálya elölről indul, a játék megy, a hős mozog |

A nyilakkal azért lehet lépkedni, mert a gomb **Navigation** mezője *Automatic*: a Unity a gombok helyéből kitalálja, melyik van a másik alatt. Az egér pedig azért működik álló idő mellett is, mert a felület nem a játék idejével dolgozik: a `Time.timeScale` a világot állítja meg, a HUD-ot nem.

A kontrolleres menükezelés a 21. fejezet témája lesz.

## 15.9 A teljes kép, a prefabok és a commit

Mi készült el, és ki kinek szól?

| Ki szól? | Mivel? | Ki figyel rá? | Mit csinál? |
|---|---|---|---|
| a hős `Health` scriptje | `HealthChanged` | `HealthBar` (a HUD-on) | átírja a csík hosszát |
| a hős `Health` scriptje | `Damaged`, `Died` | `DamageFlash` | felvillantja a vörös réteget |
| a goblin és a gomba `Health` scriptje | `HealthChanged` | `HealthBar` (a fejük fölött) | megjelenik, fogy, eltűnik |
| a két gomb | **On Click ()** | `PauseController` | folytat, újraindít |
| `PauseController` | `SetActive`, `Select` | `PausePanel`, `ResumeButton` | megmutatja a panelt, kijelöli a gombot |

A nyilak mind a felület felől a játék felé mutatnak, vagy a játék eseményeitől a felület felé. A `Health`, a `Goblin`, a `SporeMushroom` és a hős scriptjei közül egyik sem tudja, hogy van HUD.

A kész scriptek megnézhetők a mintaprojektben: [`HealthBar.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.15/Assets/_Project/Scripts/HealthBar.cs), [`DamageFlash.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.15/Assets/_Project/Scripts/DamageFlash.cs), [`PauseController.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.15/Assets/_Project/Scripts/PauseController.cs) és a kibővített [`Health.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.15/Assets/_Project/Scripts/Health.cs) a `v0.15` címkén.

A fejezet scriptjei a mintaprojektben magyarázó megjegyzésekkel és `[Tooltip]` szövegekkel szerepelnek.

**A HUD prefabja.** Húzd a `HUD` objektumot a Hierarchyből az `Assets/_Project/Prefabs` mappába. Az `EnemyHealthBar` a 15.7. pont óta ott van.

Jelöld ki a `HUD` alatt a `DamageFlash` objektumot, és nézd meg a **Health** mezőt: a neve **félkövér**.

<p class="figure"><img class="shot" src="img/ch15-hud-prefab.jpg" alt="A szerkesztő a kijelölt DamageFlash objektummal: a Hierarchyben a HUD kék, prefabpéldány; az Inspectorban a Damage Flash script Health mezőjének neve félkövér, benne Player (Health); a Project ablak Prefabs mappájában a HUD" width="747"></p>

① a `HUD` prefabpéldány lett (szerkesztés közben a szünetpanel takarja a Game nézetet) · ② a **Health** mező neve félkövér: eltérés a mintától · ③ a `HUD` a `Prefabs` mappában

A félkövér név eltérést (override) jelöl, és itt nem hiba. A prefab egy fájl a Project ablakban; a `Player` és a `GameManager` a **jelenet** objektumai. Egy fájl nem hivatkozhat egy jelenet objektumára, ezért ezt a négy kötést (a két `Health` mezőt és a két gomb `GameManager` hivatkozását) nem a prefab, hanem a jelenet őrzi a példányon. A prefabban ezek a mezők üresek. Amíg egyetlen pályánk van, ezzel nincs dolgunk. Ha majd több pálya lesz, ugyanezt mindegyiken be kell kötni; a 22. fejezetben megoldjuk, hogy a HUD futás közben kapja meg a hőst.

Nézz rá a Console-ra, mentsd a jelenetet, és commitolj:

```
git add .
git commit -m "Chapter 15: HUD (health bar, damage flash, enemy health bars, pause panel)"
git push
```

Ez a commit a szokottnál nagyobb: benne van az `Assets/TextMesh Pro` mappa is (körülbelül 2,5 MB).

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti értéket.

1. **Más alakú képernyő.** A Game nézet képarány-választójában a 16:9 helyett válassz *Free Aspect* módot, és húzd az ablakot nagyon szélesre, aztán nagyon keskenyre. Hol marad az életcsík? Mi történik a szünetpanel gombjaival? Állítsd a Canvas Scaler **Match** értékét `0`-ra, aztán `1`-re, és ismételd meg. Melyiknél mi szabja meg az elemek méretét?
2. **Rossz horgony.** A `HealthBar` horgonyát állítsd középre (*middle / center*), és húzd a csíkot kézzel a bal felső sarokba. 16:9 mellett jó helyen van. Válts *Free Aspect* módra, és szélesítsd az ablakot. Mi történik, és miért? Állítsd vissza: *top / left*, Pos X `40`, Pos Y `-40`.
3. **Másfelé fogy.** A `Fill` **Fill Origin** értéke legyen *Right*, aztán a **Fill Method** *Vertical*, végül *Radial 360*. Mindegyiknél húzd a **Fill Amount** csúszkáját. Melyiket mire használnád egy játékban?
4. **A láthatatlan fal.** Pipáld be a `DamageFlash` **Raycast Target** mezőjét, és húzd a `DamageFlash` objektumot a `HUD` gyerekei között a lista **aljára**. Play, **Esc**, és próbálj a gombokra kattintani. Mi történik? És billentyűzettel? Mi változott a villanáson az életcsík fölött? Állíts vissza mindent.
5. **Kijelölés nélkül.** A `ResumeButton` **Selected Color** értéke legyen újra fehér (`FFFFFF`). Play, **Esc**, és lépkedj a nyilakkal. Melyik gombot nyomja meg az Enter? Honnan tudod?
6. **Csík a ládára.** Nyisd meg a `Crate` prefabot, és húzd rá gyereknek az `EnemyHealthBar` prefabot (Pos Y `0.9`). Lődd meg a ládát. Miért működik úgy, hogy a `HealthBar` scripthez nem kellett nyúlni? A végén vedd le róla.
7. **Számmal is.** Tegyél a `HealthBar` mellé egy TextMeshPro szöveget, amely így mutatja az életet: `8 / 10`. A scriptbe kell hozzá a `using TMPro;` sor és egy `TMP_Text` típusú mező; a szöveg a `text` tulajdonságán keresztül írható. Hol frissíted?
8. **Vészjelzés.** Ha a hős élete a 30%-a alá esik, a csík legyen narancssárga. A `HealthBar` kapjon egy `Color` típusú mezőt az alacsony élet színéhez és egy `float` mezőt a küszöbhöz; a `Refresh` állítsa be a `_fill.color` értékét. Mire kell figyelned, hogy a csík teli állapotban megint piros legyen?
9. **Fogyó csík.** A csík most ugrik az új értékre. Érd el, hogy gyorsan, de láthatóan **csússzon** oda: a `Refresh` csak egy célértéket jegyezzen meg, és az `Update` a `Mathf.MoveTowards` hívással közelítse felé a `fillAmount` értékét, ahogy a `DamageFlash` az alfát.
10. **Nehezebb: tartós vörös.** A terv szerint a vörös réteg 30% élet alatt halványan **ott marad**. Egészítsd ki a `DamageFlash` scriptet: az elhalványulás ne nulláig menjen, hanem egy alsó értékig, amely teli életnél `0`, alacsony életnél például `0.08`. Melyik eseményre kell még feliratkoznia?

<!-- pdf-page-break -->

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | A jelenet gyökerében ott a `HUD` (Canvas, *Screen Space - Overlay*) és az `EventSystem`. |
| ☐ | A Canvas Scaler *Scale With Screen Size* módban van, 1920 × 1080-as referenciafelbontással, a Match `0.5`. |
| ☐ | A `HealthBar` a bal felső sarokhoz van horgonyozva (Pos X `40`, Pos Y `-40`, 400 × 40). |
| ☐ | A `Fill` képe *Filled*, *Horizontal*, *Left*, a Source Image a `Square`. |
| ☐ | Az `Assets/TextMesh Pro` mappa a projektben van; a `Label` szövege `HP`. |
| ☐ | A `Health` scriptben van `HealthChanged` esemény, és a `TakeDamage` meg a `Kill` is kiváltja. |
| ☐ | A hős életcsíkja minden sebzésnél rövidebb lesz, és a pálya újraindulása után megint teli. |
| ☐ | A `DamageFlash` a `HUD` első gyereke, a **Raycast Target** pipa nincs bent; találatkor a kép vörösen felvillan, és elhalványul. |
| ☐ | Az `EnemyHealthBar` prefab vászna *World Space*, a Scale `0.01`, a Sorting Layer `Foreground`; a **Health** mezője üres, a **Hide When Full** bepipálva. |
| ☐ | A `Goblin` és a `SporeMushroom` **prefabjában** is ott az `EnemyHealthBar` (az Overrides lista üres). |
| ☐ | Az ellenség csíkja csak az első találat után látszik, és a halálakor eltűnik. |
| ☐ | Az **Esc** megjeleníti és eltünteti a szünetpanelt; a *Resume* gomb egérrel és Enterrel is folytatja a játékot. |
| ☐ | A *Restart* gomb újraindítja a pályát, és utána a játék megy (az idő nem áll, a hős irányítható). |
| ☐ | A `Prefabs` mappában ott a `HUD` és az `EnemyHealthBar`. |
| ☐ | A Console üres: nincs benne se hiba, se figyelmeztetés. |
| ☐ | El tudod mondani, miért nem kellett a hős és az ellenségek scriptjeihez nyúlni, és mit jelent, hogy a szín `struct`. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A Scene nézetben hatalmas fehér keret van a pálya mellett | ez a `HUD` vászna, nem hiba | a HUD-ot a Game nézetben figyeld; dupla kattintás a `Player` objektumon visszavisz a pályához |
| Az életcsík nem látszik a Game nézetben, pedig a szünetpanel megjelenik | a Game nézet nagyít: az eszköztárán a **Scale** csúszka nem a bal szélén áll, és a kép széle kilóg a nézetből | húzd a **Scale** csúszkát teljesen balra, vagy növeld meg a Game nézet ablakát |
| Az életcsík más méretű képernyőn túl kicsi vagy túl nagy | a Canvas Scaler *Constant Pixel Size* módban maradt | 15.2. pont: *Scale With Screen Size*, 1920 × 1080 |
| Az `Image` componenten nincs **Image Type** sor | üres a **Source Image** | húzd rá a `Square` képet |
| A felirat helyén semmi, vagy a TMP Importer ablak újra felugrik | a TMP Essentials nincs importálva | **Import TMP Essentials** |
| A csík az első sebzésnél teliből üresre vált | egész osztás: kimaradt a `(float)` | `(float)_health.CurrentHealth / _health.MaxHealth` |
| A csík soha nem változik | a `Health` nem váltja ki az eseményt, vagy a **Health** mezőben nem a `Player` áll | 15.5. pont: `OnHealthChanged()` a `TakeDamage` és a `Kill` metódusban |
| `NullReferenceException` a `HealthBar` `OnEnable` metódusában | a **Health** mező üres, és a csík egyik szülőjén sincs `Health` | a HUD csíkjánál húzd be a `Player` objektumot |
| Hiba a `HealthBar` `Refresh` metódusában | a **Fill** vagy a **Background** mező üres | húzd be a csík saját gyerekeit |
| *Cannot modify the return value of 'Graphic.color'…* | a szín alfáját közvetlenül írnád | 15.6. pont: változóba, módosítás, visszaírás |
| A kép végig vörös | a `DamageFlash` színének **A** értéke nem `0`, és az `Awake` nem hívja a `SetAlpha(0f)` sort | az `Awake` végére: `SetAlpha(0f);` |
| A villanás eltakarja az életcsíkot | a `DamageFlash` a `HealthBar` alatt áll a Hierarchyben | húzd a `HUD` első gyerekének |
| Az ellenség csíkja akkora, mint a pálya | a World Space vászon **Scale** értéke `1` maradt | Scale `0.01` mindhárom tengelyen |
| Az ellenség csíkja kezdettől látszik | a **Hide When Full** üres | pipáld be az `EnemyHealthBar` prefabon |
| A halott goblin fölött üres csík marad | a `SetActive` feltételéből hiányzik a `!_health.IsDead` | 15.7. pont |
| Az ellenség csíkja az első találat után sem jelenik meg | a script a saját objektumát kapcsolja ki, nem a `Background` gyereket, vagy a **Background** mezőben másik `Background` áll | a mezőbe a csík saját `Background` gyereke kerüljön |
| A második goblinnak vagy gombának nincs csíkja | a csík csak a jelenetbeli példányon van, a prefabban nem | **Overrides > Apply All** |
| A szünetpanel a játék indulásakor is látszik | hiányzik a `Start` metódus, vagy a **Pause Panel** mező üres (ilyenkor hiba is áll a Console-ban) | 15.8. pont |
| A gombok nem reagálnak az egérre | nincs `EventSystem` a jelenetben, vagy egy átlátszó kép takarja őket bepipált **Raycast Target** mezővel | **GameObject > UI (Canvas) > Event System**; a díszítő képekről vedd le a pipát |
| A gomb megnyomható, de nem történik semmi | az **On Click ()** sorában *No Function* áll | PauseController > Resume (), illetve RestartLevel () |
| A függvénylistában nincs `PauseController` | a mezőbe a script fájlját húztad a Project ablakból, nem a `GameManager` objektumot a Hierarchyből | húzd be a `GameManager` objektumot |
| A listában nincs `Resume ()` | a metódus nem `public` | `public void Resume()` |
| Szünetben a nyilak nem lépnek a gombok között | egyik gomb sincs kijelölve: a **First Button** mező üres, vagy kimaradt a `_firstButton.Select()` | 15.8. pont |
| *Restart* után a játék áll, a hős nem mozdul | a `PauseController` scriptből hiányzik az `OnDestroy` | 13.8. pont |
| A Space nem nyomja meg a gombot | így van rendjén | a felületen az **Enter** a megerősítés |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.15` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.15).

---

# 16. fejezet: Hang

A játék eddig néma volt. A fejezet végére zene szól az erdőben, a hős léptei koppannak, a bot suhog, a tűzgolyó sistereg és lobban, a goblin, a gomba és a láda is megszólal, ha találat éri, a szünetpanel gombjai pedig kattannak. Közben megismered a Unity hangrendszerének három szereplőjét (a hangfájlt, a hangforrást és a hallgatót), a keverőt, amely a zenét és az effekteket külön hangerővel szólaltatja meg, és azt a hibát, amelybe mindenki belefut: a hangot, amely a gazdájával együtt elnémul.

**Új fogalmak:** Audio Clip, Audio Source, Audio Listener, Audio Generator, importbeállítások (Load Type: Decompress On Load, Compressed In Memory, Streaming), Vorbis, Play On Awake, Loop, Spatial Blend (2D és 3D hang), Audio Mixer, csoport (group), Output, decibel (dB), Attenuation, Solo, Mute, `Play` és `PlayOneShot`, tömb (array) az Inspectorban, `Random.Range` egész számokkal, hangmagasság (pitch), `clip.length`, `AudioSource.PlayClipAtPoint`, Gizmos menü.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.15` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.15). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.15 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 16.1 Mit kér a terv?

Játssz egy percet a mostani állapottal, aztán némítsd le a gépedet, és játssz egy percet a kedvenc játékoddal. A másodikból hiányzik valami, amit az elsőből eddig észre sem vettél. A hang a játék **visszajelzésének** fele: a találatot előbb hallod, mint ahogy látod, a lépés hangjából érzed, hogy a hős súlya a földön van, a zene pedig megmondja, hol vagy, mielőtt körülnéznél.

A Cinderwood terve (GDD) a 11. pontjában sorolja fel, mi szóljon:

| A terv sora | Ebben a fejezetben |
|---|---|
| *Music: one loop per level…* | egy zene az erdei pályához, ismétlődve |
| *Hero: footsteps, jump, land, staff swing, firebolt cast, burst, hit, death* | mind a nyolc |
| *Enemies: goblin alert and death, spore shot…* | a goblin és a gomba sérülése és halála, a spóra kilövése; a goblin riadója feladat lesz |
| *World: pickup, potion, key, door, chest, checkpoint…* | a láda sérülése és törése; a többi a 19. fejezetben, a tárgyakkal érkezik |
| *UI: hover, click, denied, pause* | kattintás, szünet, folytatás |
| *Music and sound effects have separate volume controls.* | Audio Mixer két csoporttal; a csúszkák a 23. fejezet beállítóképernyőjére kerülnek |
| *Sound effects vary slightly in pitch so repeated sounds do not become tiring.* | a sérülés és a halál hangjainál; a lépéseknél feladat lesz |

A Unity hangrendszerének három szereplője van, és érdemes a legelején megjegyezni őket:

| Szereplő | Mi ez? | Hasonlat |
|---|---|---|
| **Audio Clip** | egy hangfájl a Project ablakban | a lemez |
| **Audio Source** | component, amely egy clipet megszólaltat | a hangszóró |
| **Audio Listener** | component, amely „hall”: amit ő hall, az megy a géped hangszórójára | a fül |

Az Audio Listener már ott van a jelenetben: a `MainCamera` objektumon ül az 1. fejezet óta (minden új kamera kap egyet). Egy jelenetben **pontosan egy** lehet belőle. A negyedik szereplő, az **Audio Mixer**, a 16.4. pontban lép be: ő a keverőpult a hangszórók és a fül között.

## 16.2 A hangok: honnan, milyen licenccel, hogyan kerülnek a projektbe?

A képekhez hasonlóan a hangokat sem mi készítjük: szabadon felhasználható (CC0) csomagokból válogatunk. Három csomag Kenney oldaláról való, a zene az OpenGameArtról:

| Csomag | Szerző | Honnan? | Mire használjuk? |
|---|---|---|---|
| RPG Audio | Kenney | kenney.nl/assets/rpg-audio | lépés, földet érés, suhintás, láda |
| Digital Audio | Kenney | kenney.nl/assets/digital-audio | ugrás, varázslat, lobbanás, sérülés, halál, spóra |
| Interface Sounds | Kenney | kenney.nl/assets/interface-sounds | a felület hangjai |
| Calm Track | pmiller | opengameart.org/content/calm-track | az erdő zenéje |

Mind a négy CC0: bármire használható, a szerző megnevezése nélkül is. Mi mégis megnevezzük őket. A Kenney-csomagok zipjében `License.txt` áll: ez a csomag „papírja”, ezt is a projektbe másoljuk. Vedd fel a négy sort a `CREDITS.md` fájlba (2.1. pont):

```
| RPG Audio | Kenney | https://kenney.nl/assets/rpg-audio | CC0 |
| Digital Audio | Kenney | https://kenney.nl/assets/digital-audio | CC0 |
| Interface Sounds | Kenney | https://kenney.nl/assets/interface-sounds | CC0 |
| Calm Track | pmiller | https://opengameart.org/content/calm-track | CC0 |
```

> **A hangnak is van szerzője.** Az interneten talált hangeffekt és zene ugyanúgy valakié, mint a kép. Ha egy oldalon nincs kiírva a licenc, az nem azt jelenti, hogy szabad, hanem azt, hogy **nem tudod**, szabad-e: az ilyet hagyd ott. A versenyre és a portfóliódba csak olyan hang kerüljön, amelynek a forrását és a licencét le tudod írni a `CREDITS.md` fájlba.

### Nem az egész csomag kell

A három Kenney-csomagban összesen több mint kétszáz hang van. A játék ebből huszonegyet használ. Ha mindet behúzod, a projekted és a repód fölöslegesen nő, és a Project ablakban soha nem találod meg, amit keresel. Bontsd ki a zipeket egy **projekten kívüli** mappába, hallgass bele a hangokba, és csak a kiválasztottakat vidd át.

A Project ablakban hozd létre a négy mappát az `Assets/ThirdParty` alatt, és húzd beléjük ezeket a fájlokat (a Kenney-csomagoknál az `Audio` mappából, a `License.txt` a zip gyökeréből jön):

| Mappa | Fájlok |
|---|---|
| `KenneyRpgAudio` | `footstep00`, `footstep01`, `footstep02`, `footstep03`, `dropLeather`, `knifeSlice2`, `chop`, `doorClose_1`, `License.txt` |
| `KenneyDigitalAudio` | `phaseJump2`, `laser6`, `lowRandom`, `pepSound1`, `pepSound2`, `zapThreeToneDown`, `phaserDown3`, `phaserUp5`, `highUp`, `License.txt` |
| `KenneyInterfaceSounds` | `select_001`, `maximize_001`, `minimize_001`, `tick_002`, `License.txt` |
| `PmillerCalmTrack` | `calm_track-loop` |

A fájlok neve marad az eredeti. A 2. fejezet szabálya itt is áll: ami a `ThirdParty` mappában van, azt **nem nevezzük át és nem vágjuk meg**, hogy bármikor vissza lehessen keresni, honnan való. Hogy a `knifeSlice2` nálunk a bot suhintása, azt nem a fájl neve mondja meg, hanem az a mező, amelybe behúzzuk.

<p class="figure"><img class="shot" src="img/ch16-project-audio.png" alt="A Project ablak: az Assets/ThirdParty mappában KarsioriWoods, KenneyDigitalAudio, KenneyInterfaceSounds, KenneyRpgAudio, LuizMeloMonsters, LuizMeloWizard, PmillerCalmTrack; a PmillerCalmTrack mappában a calm_track-loop hangfájl" width="560"></p>

A négy új mappa a `ThirdParty` alatt. A hangfájl ikonja a Project ablakban egy kis kotta.

Minden fájl `.ogg` kiterjesztésű: ez az **Ogg Vorbis** formátum, tömörített hang, mint az MP3, csak szabad. A Unity a `.wav` (tömörítetlen), az `.mp3` és az `.ogg` fájlt is beolvassa; a játékba úgyis a saját, újratömörített változatát teszi, ahogy a képeknél.

### Importbeállítások: a Load Type

Jelöld ki a `calm_track-loop` fájlt. Az Inspectorban az importbeállításai jelennek meg:

<p class="figure"><img class="shot" src="img/ch16-import.png" alt="A calm_track-loop Audio Clip importbeállításai: Force To Mono, Normalize, Load In Background, Ambisonic; a Default lapon Load Type: Compressed In Memory, Preload Audio Data, Compression Format: Vorbis, Quality 100, Sample Rate Setting: Preserve Sample Rate; alul Original Size 3.3 MB, Imported Size 1.9 MB, Ratio 58.15%" width="400"></p>

A zene importbeállításai, már az átállított **Load Type** értékkel.

A legfontosabb sor a **Load Type**: azt mondja meg, hogyan kerül a hang a memóriába.

| Load Type | Mit csinál? | Mire jó? |
|---|---|---|
| **Decompress On Load** | betöltéskor kicsomagolja az egészet | rövid effektek: azonnal szólnak, a kicsomagolt méretük is kicsi |
| **Compressed In Memory** | tömörítve tartja, lejátszás közben csomagolja ki | hosszabb hangok, zene: kevés memória, egy kevés processzoridő |
| **Streaming** | a lemezről olvassa, ahogy szól | nagyon hosszú zene, sok zeneszám |

Az alapérték a *Decompress On Load*. Számoljunk: a zenénk 249 másodperc, sztereó, másodpercenként 44 100 mintával, mintánként 2 bájttal. Kicsomagolva ez 249 × 44 100 × 2 × 2 bájt, vagyis nagyjából **44 MB** a memóriában, egyetlen zeneszámért. Tömörítve 1,9 MB.

1. A `calm_track-loop` **Load Type** értéke legyen *Compressed In Memory*.
2. Kattints az **Apply** gombra az Inspector alján.

A rövid effekteknél az alapérték jó: a leghosszabb is alig több mint egy másodperc. Az Inspector legalján előnézet van, lejátszás gombbal: a projektben is bele tudsz hallgatni bármelyik hangba.

## 16.3 Az első hang: zene az erdőben

1. **GameObject > Create Empty**. A neve legyen `Music`, a Position `(0, 0, 0)`.
2. **Add Component > Audio Source**.
3. Az **Audio Generator** mezőbe húzd be a Project ablakból a `calm_track-loop` fájlt.
4. A **Play On Awake** pipa maradjon bent, a **Loop** mezőt pipáld be.

<p class="figure"><img class="shot" src="img/ch16-music.jpg" alt="A szerkesztő felső fele a kijelölt Music objektummal: a Hierarchyben a Music sora hangszóró ikonnal, a Scene nézetben nagy hangszóró ikon az objektum helyén, az Inspectorban az Audio Source component: Audio Generator: calm_track-loop, Output: Music (MainMixer), Mute, Bypass Effects, Bypass Listener Effects, Bypass Reverb Zones, Play On Awake és Loop bepipálva, Priority 128" width="747"></p>

① a `Music` objektum · ② a hangforrás ikonja a Scene nézetben · ③ **Audio Generator**: itt a clip · ④ **Output** (a 16.4. pontban töltjük ki) · ⑤ **Play On Awake** · ⑥ **Loop**

5. Play. Szól a zene.

Ha nem hallasz semmit, nézd meg a Game nézet eszköztárának jobb oldalán a kis hangszórót: ha át van húzva, a szerkesztő némítja a játékot (**Mute Audio**). Utána jöhet a géped hangereje.

> **Audio Generator?** A Unity korábbi változataiban ezt a mezőt **AudioClip**, majd **Audio Resource** néven találod, és a legtöbb oktatóvideó is így hívja. A 6.7-es szerkesztőben a neve **Audio Generator**, mert nem csak hangfájl kerülhet bele (a „Próbáld ki” 7. feladatában látsz rá példát). Ha egy leírás azt mondja, „húzd a clipet az AudioClip mezőbe”, ez az a mező.

A component fontosabb mezői:

| Mező | Mit jelent? |
|---|---|
| **Audio Generator** | amit a forrás megszólaltat |
| **Output** | hová megy a hang: üresen egyenesen a hallgatóhoz, kitöltve egy keverőcsoportba |
| **Mute** | némítás: a forrás „játszik”, csak nem hallatszik |
| **Play On Awake** | az objektum létrejöttekor magától megszólal |
| **Loop** | ha a végére ér, elölről kezdi |
| **Volume** | hangerő 0 és 1 között |
| **Pitch** | hangmagasság és sebesség egyben: `1` az eredeti, `2` kétszer olyan gyors és egy oktávval magasabb |
| **Stereo Pan** | balra (`-1`) vagy jobbra (`1`) tolja a hangot |
| **Spatial Blend** | `0`: **2D** hang, mindenhonnan egyformán szól; `1`: **3D** hang, a hallgatótól távolodva halkul |

A **Spatial Blend** nálunk végig `0` marad. A 3D hang a forrás és az Audio Listener távolságából számol, a hallgató pedig a kamerán ül, amely a 2D-s játékban is tíz unittal a pálya **előtt** áll (Z = -10). Egy 3D-re állított forrás ezért már attól halkabb lenne, hogy a kamera „messze” van tőle. Egy oldalnézetes platformjátékban a 2D hang a jó alapértelmezés; a „Próbáld ki” 3. feladatában meghallgathatod a különbséget.

A zene helye a pályán tehát mindegy: a `(0, 0, 0)` csak a rend kedvéért van.

### A hangszóró ikon

A Scene nézetben a `Music` helyén nagy hangszóró ikon jelent meg. Hasznos, ha keresed a forrást, de a pálya közepén útban van. A 3. fejezetben a kamerát és a fényt ugyanezért rejtettük el: a Hierarchyben vidd az egeret a `Music` sora fölé, és kattints a sor elején megjelenő **szem** ikonra. Az objektum a Scene nézetből eltűnik, a játékban ugyanúgy szól tovább.

## 16.4 Az Audio Mixer: zene és effektek külön

A terv azt kéri, hogy a zene és az effektek hangereje külön állítható legyen. Ha minden forrás egyenesen a hallgatóhoz megy, ehhez minden egyes forrás **Volume** értékéhez hozzá kellene nyúlni. A megoldás egy közbülső állomás: a forrásokat **csoportokba** kötjük, és a csoport hangerejét állítjuk. Ez az **Audio Mixer**, a keverőpult.

1. A Project ablakban hozd létre az `Assets/_Project/Audio` mappát. A hangfájlok másoké, de a keverő a mi munkánk, ezért a `_Project` alá kerül.
2. A mappában jobb gomb: **Create > Audio > Audio Mixer**. A neve legyen `MainMixer`.
3. Kattints duplán a `MainMixer` fájlra. Megnyílik az **Audio Mixer** ablak (nálam a Console mellé került fülként).

A keverőben már van egy csoport: a **Master**. Minden hang ezen megy át utoljára. Két gyereket kap:

4. A **Groups** listában jelöld ki a `Master` sort, és kattints a **Groups** felirat melletti **+** jelre. Az új csoport neve legyen `Music`.
5. Jelöld ki **újra** a `Master` sort, megint **+**: a második csoport neve `Sfx` (sound effects, hangeffektek).

Ha a második csoport a `Music` alá került, a `Music` volt kijelölve a `Master` helyett: húzd át az egérrel a `Master` sorára.

<p class="figure"><img class="shot" src="img/ch16-mixer.png" alt="Bal oldalon az Audio Mixer ablak: Mixers: MainMixer; Snapshots: Snapshot; Groups: Master, alatta Music és Sfx; Views: View; mellette három sáv (Master, Music, Sfx) szintmérővel, húzható hangerővel, S, M és B gombbal, alattuk Attenuation. Jobb oldalon a kijelölt Sfx csoport Inspectora: Pitch 100.00 %, Attenuation, Volume 0.00 dB, Add Effect gomb" width="747"></p>

Balra az Audio Mixer ablak a három csoport sávjával, jobbra a kijelölt csoport Inspectora.

Minden csoportnak egy **sáv** jut az ablakban:

- A sötét oszlop a **szintmérő**: Play közben mutatja, milyen hangos, ami átmegy rajta.
- A mellette lévő kis jelölő a **hangerő**, egérrel húzható. Alatta a pontos érték **dB**-ben.
- **S** (Solo): csak ez a csoport szól. **M** (Mute): ez a csoport néma. **B** (Bypass): a csoport effektjei kikapcsolnak. Hibakereséshez aranyat érnek: ha nem tudod, melyik hang zavar, némítsd el a felét.

### A decibel

A keverő a hangerőt nem 0 és 1 között méri, hanem **decibelben** (dB). A `0 dB` azt jelenti: *nem nyúlok hozzá*. A negatív szám halkít, a pozitív erősít; a `-80 dB` a csend.

A skála nem egyenletes, mert a fülünk sem az. Két érték, amelyet érdemes megjegyezni: **-6 dB nagyjából feleakkora jel**, **-12 dB nagyjából a negyede**. Húsz decibel már tízszeres különbség. Ezért van az, hogy a sáv felső harmadában egy apró mozdulat is sokat számít, az alján pedig alig hallani a változást.

6. Kattints a `Music` sáv nevére. Az Inspectorban az **Attenuation** rész **Volume** mezőjébe írd: `-12`.

A háttérzene legyen **háttér**: ha ugyanolyan hangos, mint az effektek, egy idő után fáraszt, és elnyomja azt, ami a játékhoz kell. A -12 dB kiindulópont; a 16.10. pontban a füleddel döntöd el, jó-e.

### A forrás kimenete: Output

A csoportok megvannak, de még semmi nem megy át rajtuk.

7. Jelöld ki a `Music` objektumot. Az Audio Source **Output** mezője mellett kattints a kis körre.

<p class="figure"><img class="shot" src="img/ch16-output-picker.png" alt="A Select Audio Mixer Group választóablak az Audio Source Output mezője mellett: None; MainMixer alatt Master, benne Music és Sfx" width="400"></p>

A választóablak a keverő csoportjait kínálja fel.

8. Válaszd a `Music` csoportot (dupla kattintás). A mezőben ez áll: *Music (MainMixer)*.

Play. Az Audio Mixer ablakban a `Music` és a `Master` szintmérője mozog, az `Sfx` áll: a zene a saját csoportján megy át, onnan a Masterre, onnan a hallgatóhoz.

**Jegyezd meg a szabályt:** mostantól **minden** új Audio Source kap Outputot. A zene a `Music`, minden más az `Sfx` csoportba megy. Az a forrás, amelynek az Output mezője üres, megkerüli a keverőt: a 23. fejezet hangerőcsúszkája nem fog hatni rá.

## 16.5 A hős megszólal: `PlayOneShot`

A zenének elég volt egy pipa (Play On Awake). Az effektek mások: a megfelelő **pillanatban** kell megszólalniuk, és ezt a pillanatot a kód tudja.

### Hangforrás a hősre

1. Nyisd meg a `Player` prefabot (dupla kattintás a `Prefabs` mappában).
2. **Add Component > Audio Source**. Az **Audio Generator** maradjon üres; az **Output** legyen `Sfx`; a **Play On Awake** pipát **vedd ki**.

A pipa azért kerül ki, mert ez a forrás csak akkor szóljon, amikor a script kéri. Az Audio Generator azért marad üres, mert ezen az egy „hangszórón” sokféle hang fog megszólalni, nem egy.

A Scene nézetben a hősön is megjelent a hangszóró ikon, és őt nem rejthetjük el a szemmel, mert akkor a hős is eltűnne. Az ikont magát kapcsoljuk ki:

3. A Scene nézet eszköztárának jobb szélén kattints a **Gizmos** gomb melletti kis nyílra.
4. A lenyíló lista keresőjébe írd: `AudioSource`. A találat sorában az **icon** oszlopban kattints a kis hangszóróra: elszürkül.

<p class="figure"><img class="shot" src="img/ch16-gizmos.png" alt="A Gizmos menü: felül a General rész (3D Icons, Fade Gizmos, Selection Outline…), alatta kereső az AudioSource szóval; a találatok között a Built-in Components alatt az AudioSource sor, az icon oszlopban sárga hangszóró, a gizmo oszlopban pipa" width="300"></p>

A **Gizmos** menü: minden componenttípus ikonja külön kapcsolható.

Ettől kezdve egyetlen Audio Source ikonja sem látszik a Scene nézetben, a később érkezőké sem. (Ez a szerkesztő beállítása a te gépeden, nem a projekt része: a repóba nem kerül be, és a játékra nincs hatása.)

### A `PlayerMovement` szól, ha ugrott és ha leért

Honnan tudja a hang, hogy a hős most rugaszkodott el? A 11. és a 15. fejezet válasza: **esemény**. A `PlayerMovement` pontosan tudja, mikor ugrik és mikor ér földet; szóljon róla, a hang pedig feliratkozik. Így a mozgás scriptjébe egyetlen hanggal kapcsolatos sor sem kerül.

Nyisd meg a `PlayerMovement` scriptet. A fájl legelejére:

```csharp
using System;
```

A mezők után két esemény:

```csharp
    public event Action Jumped;
    public event Action Landed;
```

A `FixedUpdate` elején eddig ez az egy sor állt:

```csharp
        _isGrounded = Physics2D.OverlapBox(transform.position, _groundCheckSize, 0f, _groundLayer) != null;
```

Írd át így:

```csharp
        bool wasGrounded = _isGrounded;
        _isGrounded = Physics2D.OverlapBox(transform.position, _groundCheckSize, 0f, _groundLayer) != null;

        if (_isGrounded && !wasGrounded)
        {
            OnLanded();
        }
```

Lejjebb, az ugrás ágának a végére (a két számláló nullázása után) egy sor:

```csharp
            _jumpBufferTimer = 0f;
            _coyoteTimer = 0f;

            OnJumped();
```

Végül a `FixedUpdate` után a két kiváltó metódus:

```csharp
    private void OnJumped()
    {
        Jumped?.Invoke();
    }

    private void OnLanded()
    {
        Landed?.Invoke();
    }
```

- **`wasGrounded`** az új gondolat. A földet érés nem állapot, hanem **változás**: az előző fizikai lépésben a hős még a levegőben volt, most a talajon áll. Egy változást úgy veszel észre, hogy a régi értéket félreteszed, mielőtt felülírod, és utána összehasonlítod az újjal. Ugyanezzel a mintával figyelhető bármi, ami „éppen most” történt.
- **Az `OnJumped` ott áll, ahol az ugrás tényleg megtörténik.** Nem a gomb lenyomásánál: a 7. fejezet óta a lenyomás és az elrugaszkodás között idő telhet el (jump buffer), és a lenyomásból nem mindig lesz ugrás (a levegőben nem).
- A minta a `Health` scriptből ismerős: `event Action`, `On…` metódus, `?.Invoke()`.

### A `PlayerSounds` script

Hozd létre a `Scripts` mappában a `PlayerSounds` scriptet. Első változat, két hanggal:

```csharp
using UnityEngine;

[RequireComponent(typeof(AudioSource))]
[RequireComponent(typeof(PlayerMovement))]
public class PlayerSounds : MonoBehaviour
{
    [SerializeField] private AudioClip _jump;
    [SerializeField] private AudioClip _land;

    private AudioSource _source;
    private PlayerMovement _movement;

    private void Awake()
    {
        _source = GetComponent<AudioSource>();
        _movement = GetComponent<PlayerMovement>();
    }

    private void OnEnable()
    {
        _movement.Jumped += PlayerMovement_Jumped;
        _movement.Landed += PlayerMovement_Landed;
    }

    private void OnDisable()
    {
        _movement.Jumped -= PlayerMovement_Jumped;
        _movement.Landed -= PlayerMovement_Landed;
    }

    private void PlayerMovement_Jumped()
    {
        Play(_jump);
    }

    private void PlayerMovement_Landed()
    {
        Play(_land);
    }

    private void Play(AudioClip clip)
    {
        if (clip == null)
        {
            return;
        }

        _source.PlayOneShot(clip);
    }
}
```

- **`AudioClip`** típusú mező: ebbe húzható be a Project ablakból egy hangfájl, ahogy a `Sprite` mezőbe egy kép.
- **`PlayOneShot(clip)`** megszólaltatja a kapott clipet a forráson. Az alábbi dobozban látod, miért ezt használjuk, és nem a `Play` metódust.
- **A `null` vizsgálat.** Ha az Inspectorban egy hang üresen marad, a játék szóljon nélküle, és ne álljon meg hibával. Egy hiányzó hang nem ok arra, hogy a hős ne tudjon ugrani.
- **Nincs `using System;`** a fájl elején, szándékosan: a következő pontban a `Random` osztályt használjuk, amelyből a `System` és a `UnityEngine` névtérben is van egy. Ha mindkét `using` ott áll, a fordító nem tudja, melyikre gondolsz (*'Random' is an ambiguous reference*).

> **`Play` vagy `PlayOneShot`?** Egy Audio Source egyszerre **egy** clipet tud „játszani” a `Play()` metódussal: azt, amelyik az Audio Generator mezőjében (kódból: a `clip` tulajdonságában) áll. Ha szól, és újra meghívod a `Play()` metódust, a hang **elölről kezdődik**, az előző félbeszakad. Zenéhez ez kell. A `PlayOneShot(clip)` ezzel szemben „rádob” egy hangot a forrásra: nem szakít meg semmit, több is szólhat egymásra, és mindegyik végigmegy. Effektekhez ez kell: a lépés ne vágja el az ugrás hangját. Az ára: az így elindított hangot utólag nem lehet megállítani, és a forrás **Loop** pipája sem hat rá.

Kösd be:

1. A `Player` prefabon: **Add Component > Player Sounds**.
2. **Jump:** `phaseJump2`. **Land:** `dropLeather`. (A mező melletti kis körre kattintva kereshetsz név szerint.)

Play. Az első hang a földet érés: a hős a jelenet elején a levegőből érkezik, és ez most hallatszik is. Ugorj: elrugaszkodáskor az egyik, érkezéskor a másik hang szól. Sétálj le egy párkányról: ugrás hangja nincs, érkezésé van. Pontosan ezt kértük.

## 16.6 Hang az animációból: lépés, suhintás, varázslat

A lépés hangját is kérhetnénk kódból: például 0,4 másodpercenként egyet, amíg a hős a talajon mozog. Csakhogy a láb a **rajzon** ér földet, és ha az időzítés csak egy kicsit is elcsúszik a képtől, a fül azonnal észreveszi. A 12. fejezetben ugyanez volt a helyzet az ütéssel, és a megoldás is ugyanaz: **Animation Event**. A clip tudja, melyik képkockán koppan a láb.

Egészítsd ki a `PlayerSounds` scriptet. Három új mező a meglévő kettő elé:

```csharp
    [SerializeField] private AudioClip[] _footsteps;
    [SerializeField] private AudioClip _swing;
    [SerializeField] private AudioClip _cast;
```

És három `public` metódus az `OnDisable` után:

```csharp
    public void PlayFootstep()
    {
        if (_footsteps.Length == 0)
        {
            return;
        }

        int index = Random.Range(0, _footsteps.Length);
        Play(_footsteps[index]);
    }

    public void PlaySwing()
    {
        Play(_swing);
    }

    public void PlayCast()
    {
        Play(_cast);
    }
```

- **`AudioClip[]`** tömb: nem egy hang, hanem több. Az Inspectorban listaként jelenik meg, a jobb oldalán a mérettel.
- **Miért négy lépéshang?** Ha minden lépés ugyanaz a felvétel, a fül fél másodperc alatt kiszúrja, és a séta géppuskaként szól. Négy felvétel közül véletlenül választva az ismétlődés eltűnik.
- **`Random.Range(0, _footsteps.Length)`** egész számokkal a felső határt **már nem** adja vissza: négy elemnél `0`, `1`, `2` vagy `3` jöhet ki. Éppen egy tömb indexei. (Törtszámokkal a felső határ is kijöhet: a 16.8. pontban azt a változatot használjuk.)
- **A három metódus `public`**, mert kívülről, az animációból hívják (12.8. pont), és a nevük a hős scriptjei között egyedi.

Kösd be a `Player` prefabon:

1. A **Footsteps** sor jobb végén a `0` helyére írj `4`-et. Négy üres elem jelenik meg: `footstep00`, `footstep01`, `footstep02`, `footstep03`.
2. **Swing:** `knifeSlice2`. **Cast:** `laser6`.

<p class="figure"><img class="shot" src="img/ch16-player-sounds.png" alt="A Player prefab Inspectorának alja: Player Sounds (Script): Footsteps 4 elemmel (footstep00, footstep01, footstep02, footstep03), Jump: phaseJump2, Land: dropLeather, Swing: knifeSlice2, Cast: laser6; alatta Health Sounds (Script): Hurt: pepSound1, Death: zapThreeToneDown, Sound Prefab: OneShotSound (One Shot Sound)" width="400"></p>

A kész **Player Sounds** component. (Alatta a 16.8. pont **Health Sounds** componente.)

### A jelölők a clipeken

Most a clipek. Lépj ki a prefabból, jelöld ki a jelenetben a `Player` objektumot, és nyisd meg az Animation ablakot.

1. Válaszd a `Player_Run` clipet. Kattints a számsoron az **1** jelre, és nézd meg a Scene nézetben a hőst: az elöl lévő lába most ér a földre. Az **5**. képkockán a másik.
2. Az **1**. képkockán állva kattints az **Add event** gombra (12.8. pont). A jelölőre kattintva az Inspectorban a **Function**: **PlayerSounds > Methods > PlayFootstep ( )**.
3. Ugyanez az **5**. képkockán.

<p class="figure"><img class="shot" src="img/ch16-run-events.png" alt="Az Animation ablak a Player_Run clippel: Samples 10, a számsor 0-tól 8-ig; a számsor alatti sávban két eseményjelölő, az 1. és az 5. képkockán; az első fölé vitt egérnél a PlayFootstep ( ) felirat; alatta a Sprite kulcsok sora" width="747"></p>

① a `Player_Run` clip · ② jelölő az 1. képkockán · ③ jelölő az 5. képkockán · ④ ha az egeret a jelölő fölé viszed, kiírja a metódus nevét

<p class="figure"><img class="shot" src="img/ch16-event-inspector.png" alt="Az Animation Event Inspectora: Function: PlayerSounds/Methods/PlayFootstep ( ), Require Receiver bepipálva; sárga figyelmeztetés az azonos nevű metódusokról, a Show Details alatt a lista: PlayerCaster.OnDrawGizmosSelected, PlayerDeath.OnEnable, PlayerDeath.OnDisable, PlayerMelee.OnDrawGizmosSelected, PlayerSounds.OnEnable, PlayerSounds.OnDisable, HealthSounds.OnEnable, HealthSounds.OnDisable, HealthSounds.Health_Died, HealthSounds.Play" width="400"></p>

A jelölő Inspectora. A sárga figyelmeztetés a 12.8. pontból ismerős: a lista hosszabb lett, de a `PlayFootstep` nincs rajta, tehát nincs teendő.

4. `Player_Attack` clip, **1**. képkocka: **PlayerSounds > Methods > PlaySwing ( )**. A suhintás a mozdulat **elején** szól, két képkockával a lecsapás (`Strike`, 3. képkocka) előtt: a hang felvezeti az ütést, ahogy a valóságban is előbb hallod a bot suhogását, mint a koppanást.
5. `Player_Cast` clip, **3**. képkocka: **PlayerSounds > Methods > PlayCast ( )**. Ezen a képkockán már van egy jelölő (`ReleaseFirebolt`): a kettő egymásra kerül, és ez nem baj, mindkettő lefut.
6. Kapcsold ki az előnézetet (**Preview**), és Play.

Sétálj: a lépések a lábbal együtt koppannak. Üss (**J**) és lőj (**K**). Figyeld meg, hogy a levegőben nincs lépéshang: a `Player_Run` ott nem fut, a jelölőkig tehát nem jut el a lejátszás. Ezt egyetlen `if` nélkül kaptuk meg.

> **Mikor esemény, mikor Animation Event?** Ha a pillanatot a **játék logikája** tudja (elrugaszkodott, megsérült, meghalt), a script szóljon eseménnyel. Ha a pillanat a **rajzon** van (a láb földet ér, a bot lecsap), a clip szóljon Animation Eventtel. A hangot megszólaltató scriptnek mindegy, ki hívja.

## 16.7 A prefab, amely megszólal, amikor megszületik

A tűzgolyó lobbanása (8.7. pont) és a gomba spórája (14.4. pont) közös tulajdonsága: mindkettő **prefab, amely a megfelelő pillanatban jön létre**. A lobbanás a találat helyén és idejében, a spóra a kilövéskor. Ha a prefabon olyan Audio Source van, amely létrejöttekor megszólal, egy sor kód sem kell.

1. Nyisd meg a `FireboltExplosion` prefabot. **Add Component > Audio Source**.
2. **Audio Generator:** `lowRandom`. **Output:** `Sfx`. **Play On Awake:** bepipálva. **Volume:** `0.6`.

<p class="figure"><img class="shot" src="img/ch16-explosion-source.png" alt="A FireboltExplosion prefab Inspectora: Transform, Particle System (összecsukva), Audio Source: Audio Generator: lowRandom, Output: Sfx (MainMixer), Play On Awake bepipálva, Loop üres, Priority 128, Volume 0.6" width="400"></p>

A lobbanás hangforrása: itt a **Play On Awake** a lényeg.

3. Nyisd meg a `Spore` prefabot. Ugyanígy: **Audio Generator:** `phaserUp5`, **Output:** `Sfx`, **Play On Awake** bepipálva.

Play. Lőj a ládára: a varázslat hangja a hősnél, a lobbanásé a találatnál szól. Menj a gomba közelébe: minden lövését hallod.

**Meddig él a hang?** Addig, amíg az objektum, amelyiken a forrás van. A lobbanás fél másodperc múlva megszünteti magát (a Particle System **Stop Action** értéke *Destroy*), a hangja ennél egy kicsit rövidebb: belefér. A spóra a találat után még harmad másodpercig a pukkanás animációját játssza, a kilövés hangja ennyi idő alatt lecseng.

És itt a csapda. A **varázslat hangja** miért a hősön szól, miért nem a `Firebolt` prefabon, ugyanezzel a pipával? Mert a tűzgolyó a találat pillanatában megszűnik. Ha a láda mellől lősz, a tűzgolyó egy tizedmásodpercet él, a majdnem egy másodperces hangjából pedig csak egy kattanás maradna. A hang, amelynek a gazdája megszűnik, **azonnal elnémul**.

## 16.8 A hang, amely túléli a gazdáját

A lobbanásnál szerencsénk volt: az objektum tovább él, mint a hangja. A ládánál nincs: a `Health` a halál pillanatában megszünteti a ládát (11.3. pont), a törés hangjának pedig éppen ekkor kellene megszólalnia. Ugyanez a helyzet a goblinnal és a gombával.

A megoldás: a hangot ne a haldokló objektum szólaltassa meg, hanem egy **külön, erre a célra létrehozott objektum**, amely pontosan addig él, amíg a hang tart. A lobbanás is így működik, csak ott a részecskék miatt jött létre az objektum; most a hang kedvéért hozunk létre egyet.

> **A beépített rövidítés és ami hiányzik belőle.** A Unity ismer erre egy kész hívást: `AudioSource.PlayClipAtPoint(clip, position)`. Létrehoz egy ideiglenes objektumot, megszólaltatja rajta a clipet, és a végén eltünteti. Két baja van a mi szempontunkból: az ideiglenes forrásnak **nincs Outputja** (megkerüli a keverőt), és 3D hangként szól a megadott pontból, a kamera tíz unitos távolságából. Egy gyors próbához jó; nekünk saját változat kell. A „Próbáld ki” 8. feladatában összehasonlíthatod a kettőt.

### A `OneShotSound` script és prefab

Hozd létre a `OneShotSound` scriptet:

```csharp
using UnityEngine;

[RequireComponent(typeof(AudioSource))]
public class OneShotSound : MonoBehaviour
{
    [SerializeField] private float _pitchVariation = 0.1f;

    public void Play(AudioClip clip)
    {
        AudioSource source = GetComponent<AudioSource>();

        source.pitch = Random.Range(1f - _pitchVariation, 1f + _pitchVariation);
        source.clip = clip;
        source.Play();

        Destroy(gameObject, clip.length / source.pitch);
    }
}
```

- **`source.clip = clip; source.Play();`** Itt a `Play` a jó választás: ezen a forráson egyetlen hang szól, egyszer. A `clip` tulajdonság az, amit az Inspector Audio Generator mezőként mutat.
- **`source.pitch`** a hangmagasság. A `Random.Range` törtszámos változata `0.9` és `1.1` közötti értéket ad: a hang egy árnyalattal magasabban vagy mélyebben szól, minden alkalommal másképp. Ez a terv mondata: az ismétlődő hang így nem lesz fárasztó.
- **`clip.length`** a clip hossza másodpercben. A `Destroy` második paramétere a késleltetés (8.4. pont): az objektum akkor szűnik meg, amikor a hang véget ér.
- **Miért osztunk a pitch értékével?** Mert a pitch a sebességet is jelenti. Magasabb hangon a lejátszás gyorsabb, a hang hamarabb ér véget; mélyebben lassabb, tovább tart. Egy fél másodperces clip `0.9`-es pitch mellett 0,5 / 0,9 = 0,56 másodpercig szól: ha pontosan fél másodperc után szüntetnénk meg, a vége lemaradna.

Most a prefab:

1. **GameObject > Create Empty**, a neve `OneShotSound`.
2. **Add Component > Audio Source**: az **Audio Generator** üres, az **Output** `Sfx`, a **Play On Awake** pipa **nincs** bent, a **Volume** `0.6`.
3. **Add Component > One Shot Sound**.
4. Húzd az objektumot a `Prefabs` mappába, aztán töröld a jelenetből.

<p class="figure"><img class="shot" src="img/ch16-oneshot.png" alt="A OneShotSound prefab Inspectora: Transform; Audio Source: Audio Generator: None (I Audio Generator), Output: Sfx (MainMixer), Play On Awake üres, Loop üres, Priority 128, Volume 0.6, Pitch 1, Stereo Pan 0, Spatial Blend 0 (2D), Reverb Zone Mix 1; One Shot Sound (Script): Pitch Variation 0.1" width="400"></p>

A `OneShotSound` prefab: üres hangforrás, amely arra vár, hogy valaki clipet adjon neki.

A **Play On Awake** itt azért nem jó, mert a prefabnak létrejöttekor még nincs clipje: azt a `Play` metódus paramétereként kapja meg.

### A `HealthSounds` script

A hős, a goblin, a gomba és a láda közös pontja a `Health` script, amely eseménnyel jelzi a sérülést és a halált. Egyetlen kis script mindegyikre jó:

```csharp
using UnityEngine;

[RequireComponent(typeof(Health))]
public class HealthSounds : MonoBehaviour
{
    [SerializeField] private AudioClip _hurt;
    [SerializeField] private AudioClip _death;
    [SerializeField] private OneShotSound _soundPrefab;

    private Health _health;

    private void Awake()
    {
        _health = GetComponent<Health>();
    }

    private void OnEnable()
    {
        _health.Damaged += Health_Damaged;
        _health.Died += Health_Died;
    }

    private void OnDisable()
    {
        _health.Damaged -= Health_Damaged;
        _health.Died -= Health_Died;
    }

    private void Health_Damaged(Vector2 sourcePosition)
    {
        Play(_hurt);
    }

    private void Health_Died()
    {
        Play(_death);
    }

    private void Play(AudioClip clip)
    {
        if (clip == null)
        {
            return;
        }

        OneShotSound sound = Instantiate(_soundPrefab, transform.position, Quaternion.identity);
        sound.Play(clip);
    }
}
```

- **`OneShotSound _soundPrefab`**: típusos prefabhivatkozás, ahogy a gomba `Spore` mezője (14.7. pont). Az `Instantiate` így rögtön `OneShotSound` típust ad vissza, és a következő sorban hívható a `Play` metódusa; a mezőbe pedig csak olyan prefab húzható, amelyen van ilyen script.
- **A halálos találatnál csak a halál hangja szól.** A `Health` ilyenkor a `Damaged` eseményt nem váltja ki, csak a `Died` eseményt (15.5. pont). Ami a HUD-nál kényelmetlenség volt, az itt jól jön: nem szól egymásra a két hang.
- **A hang objektuma a jelenet gyökerébe kerül**, nem a haldokló gyerekeként: éppen ez a lényeg. Ha a láda gyereke lenne, vele együtt szűnne meg.
- Ez megint egy **feliratkozó** a `Health` eseményeire, a `PlayerHurt`, a `Goblin` és a `HealthBar` mellett. A `Health` scripthez megint nem kellett nyúlni.

Tedd rá négy prefabra (**Add Component > Health Sounds**), a **Sound Prefab** mindenhol a `OneShotSound`:

| Prefab | Hurt | Death |
|---|---|---|
| `Player` | `pepSound1` | `zapThreeToneDown` |
| `Goblin` | `pepSound2` | `phaserDown3` |
| `SporeMushroom` | `pepSound2` | `phaserDown3` |
| `Crate` | `chop` | `doorClose_1` |

<p class="figure"><img class="shot" src="img/ch16-goblin-sounds.png" alt="A Goblin prefab Inspectora összecsukott componentekkel: Transform, Sprite Renderer, Animator, Rigidbody 2D, Capsule Collider 2D, Health (Script), Goblin (Script); alul nyitva a Health Sounds (Script): Hurt: pepSound2, Death: phaserDown3, Sound Prefab: OneShotSound (One Shot Sound)" width="400"></p>

A goblin új componente. A **Goblin** scripthez nem nyúltunk.

A láda hangjai megint azt mutatják, miért nem nevezzük át a fájlokat: a `doorClose_1` eredetileg egy becsapódó ajtó, nálunk széttörő láda. Egy hang arra jó, aminek **hallatszik**, nem arra, aminek elnevezték.

**Még egy igazítás.** A hős halálának hangja bő egy másodperc, a `PlayerDeath` viszont egy másodperc múlva újratölti a jelenetet (11.7. pont), és a jelenettel együtt a hang objektuma is megszűnik: a vége lemaradna. A `Player` prefabon a **Player Death** component **Restart Delay** értéke legyen `1.5`.

Play. Üsd a ládát, és figyeld közben a Hierarchy alját:

<p class="figure"><img class="shot" src="img/ch16-clones.png" alt="A Hierarchy Play módban: a jelenet objektumai alatt a lista végén OneShotSound(Clone) és FireboltExplosion(Clone)" width="300"></p>

Egy találat pillanata: a lista alján a lobbanás és a sérülés hangjának objektuma. Fél másodperc múlva mindkettő eltűnik.

A `OneShotSound(Clone)` minden sérülésnél megjelenik, és a hang végén eltűnik. Ha a lista alján gyűlnének, a `Destroy` sor hiányzik.

## 16.9 A felület hangjai és a szünet

### A gombok kattanása

A gomb **On Click ()** listája a 15.8. pontban a `PauseController` egy metódusát hívta. A lista azonban nem csak a saját scriptjeinket ismeri: **bármelyik component bármelyik `public` metódusát** meg tudja hívni, az Audio Source `PlayOneShot` metódusát is. A kattanáshoz így nem kell kód.

1. Nyisd meg a `HUD` prefabot. A gyökerén (`HUD`): **Add Component > Audio Source**. **Output:** `Sfx`, **Play On Awake** nincs bepipálva, **Volume** `0.7`.
2. Jelöld ki a `ResumeButton` objektumot. Az **On Click ()** lista első sorában *None (Object)* és *No Function* áll. **Ne nyúlj hozzá:** ez az a kötés, amelyet nem a prefab, hanem a jelenet őriz (15.9. pont), a prefabban ezért látszik üresnek.
3. Kattints a lista alatti **+** jelre. Az új sor mezőjébe húzd be a prefab Hierarchyjéből a `HUD` objektumot.
4. A függvénylistából: **AudioSource > PlayOneShot (AudioClip)**. A sorban megjelent egy clipmező: legyen benne a `select_001`.

<p class="figure"><img class="shot" src="img/ch16-onclick.png" alt="A ResumeButton On Click listája a HUD prefabban: az első sor Runtime Only, No Function, None (Object); a második sor Runtime Only, AudioSource.PlayOneShot, HUD (Audio Source), select_001" width="400"></p>

Az **On Click ()** két sora a prefabban: az első a jelenetben van kitöltve, a második a kattanás.

5. Ugyanez a `RestartButton` objektumon.

Az esemény feliratkozóit a Unity sorban hívja meg: a gomb előbb folytatja a játékot, aztán kattan.

### A szünet hangja

A szünetet nem gomb, hanem az **Esc** kapcsolja be, annak a hangját a `PauseController` adja. Három új mező:

```csharp
    [SerializeField] private AudioSource _uiSource;
    [SerializeField] private AudioClip _pauseSound;
    [SerializeField] private AudioClip _resumeSound;
```

A `SetPaused` két ágának a végére egy-egy sor:

```csharp
        if (_isPaused)
        {
            Time.timeScale = 0f;
            _playerMap.Disable();
            _pauseAction.Enable();
            _firstButton.Select();
            PlaySound(_pauseSound);
        }
        else
        {
            Time.timeScale = 1f;
            _playerMap.Enable();
            PlaySound(_resumeSound);
        }
```

És az új metódus a `SetPaused` után:

```csharp
    private void PlaySound(AudioClip clip)
    {
        if (_uiSource == null || clip == null)
        {
            return;
        }

        _uiSource.PlayOneShot(clip);
    }
```

Kösd be a jelenetben a `GameManager` objektumon:

1. **Ui Source:** húzd rá a Hierarchyből a `HUD` objektumot. A mező típusa `AudioSource`, ezért a Unity a behúzott objektum Audio Source componentjét teszi bele: *HUD (Audio Source)*.
2. **Pause Sound:** `maximize_001`. **Resume Sound:** `minimize_001`.

<p class="figure"><img class="shot" src="img/ch16-gamemanager.png" alt="A GameManager Inspectora: Pause Controller (Script): Pause Panel: PausePanel, First Button: ResumeButton (Button), Ui Source: HUD (Audio Source), Pause Sound: maximize_001, Resume Sound: minimize_001" width="400"></p>

A **Pause Controller** három új mezője.

Play, **Esc**. A szünet hangja megszólal, pedig a `Time.timeScale` éppen nulla. **A hang nem a játék idejével megy:** az időskála a fizikát, az animációt és a `Time.deltaTime` értékét állítja meg, a hanglejátszást nem. Ezért szól tovább a zene is a szünet alatt, és ez így jó: a megállított játék nem némul el, csak megáll.

Két dolog, amit most még nem oldunk meg, de jó, ha észreveszed:

- A **Restart** gomb kattanása elvész: a gomb újratölti a jelenetet, és a jelenettel együtt megszűnik a forrás is, amelyiken a kattanás éppen megszólalna. Ugyanaz a csapda, mint a 16.7. pontban, csak nagyobb méretben.
- A **zene elölről kezdődik**, valahányszor a pálya újraindul, mert a `Music` objektum is a jelenet része.

Mindkettőre a 20. fejezet ad választ, ahol megtanuljuk, hogyan élhet túl egy objektum egy jelenetváltást.

## 16.10 Keverés: a füleddel dönts

Minden hang a helyén van. Most először hallgasd **egyben**: indítsd el a játékot úgy, hogy az Audio Mixer ablak is látszik, és játssz végig egy harcot.

<p class="figure"><img class="shot" src="img/ch16-mixer-play.png" alt="Az Audio Mixer ablak Play módban: felül az Edit in Play Mode gomb; a Master, a Music és az Sfx sáv szintmérője zölden kitér, a Music hangereje -12 dB-nél áll" width="560"></p>

Play közben: a zene halkan megy a saját sávján, az effektek csúcsai jóval fölötte járnak, a `Master` a kettő összege.

A hangerők, amelyeket eddig beállítottunk:

| Mi? | Hol? | Érték |
|---|---|---|
| a zene csoportja | `MainMixer` > `Music` > Volume | -12 dB |
| a lobbanás | `FireboltExplosion` > Audio Source > Volume | 0,6 |
| sérülés, halál, törés | `OneShotSound` > Audio Source > Volume | 0,6 |
| a felület | `HUD` > Audio Source > Volume | 0,7 |
| a hős (lépés, ugrás, suhintás, varázslat) | `Player` > Audio Source > Volume | 1 |

Ezek **kiindulóértékek**, nem igazságok. A hangerőt nem lehet számból megítélni, ahogy az áttetsző réteg erejét sem lehetett (15.6. pont): hallgatni kell. Kérdezd meg magadtól játék közben:

- Hallod a lépéseket a zene mellett? Ha nem, a zene túl hangos.
- Van olyan hang, amelyik „kiugrik”, és a harmadik alkalommal már zavar? Az túl hangos, vagy túl éles.
- Ha becsukod a szemed, tudod, mi történik? Meg tudod különböztetni a saját sérülésedet az ellenségétől?

Az **S** és az **M** gomb segít: némítsd el a zenét, és hallgasd csak az effekteket, aztán fordítva.

A keverő értékei Play közben alapesetben nem állíthatók. Az ablak tetején Play alatt megjelenik az **Edit in Play Mode** gomb: ha bekapcsolod, játék közben húzhatod a hangerőket, és azonnal hallod az eredményt. A keverés így megy: szól a játék, és közben tekered.

> **Két szint, két feladat.** A forrás **Volume** értéke arra való, hogy az egyes hangokat **egymáshoz** igazítsd (a lobbanás ne nyomja el a lépést). A keverő csoportja arra, hogy egy egész **fajtát** állíts egyszerre (minden effekt halkabb, a zene hangosabb). Ha minden forrást egyenként kell átírnod, mert „túl hangosak az effektek”, akkor a rossz szinten dolgozol.

## 16.11 A teljes kép, a prefabok és a commit

Ki szól, mikor, és ki szólaltatja meg?

| Hang | Ki tudja a pillanatot? | Hogyan jut el a hanghoz? | Hol szól? |
|---|---|---|---|
| zene | senki: a jelenettel indul | **Play On Awake**, **Loop** | `Music` |
| ugrás, földet érés | `PlayerMovement` | `Jumped`, `Landed` esemény | a hős forrásán (`PlayOneShot`) |
| lépés, suhintás, varázslat | a clip | Animation Event | a hős forrásán (`PlayOneShot`) |
| lobbanás, spóra | az, aki a prefabot létrehozza | **Play On Awake** a prefabon | a prefab saját forrásán |
| sérülés, halál, törés | `Health` | `Damaged`, `Died` esemény | külön `OneShotSound` objektumon |
| kattanás | a gomb | **On Click ()** | a `HUD` forrásán |
| szünet, folytatás | `PauseController` | közvetlen hívás | a `HUD` forrásán |

Öt út, és mindegyik mögött ugyanaz a kérdés áll: **ki tudja, mikor kell szólnia?** A hangot mindig annak a közelébe tesszük, aki a pillanatot ismeri, és mindig úgy, hogy a hang túlélje, ami a gazdájával történik.

A `Health`, a `Goblin`, a `SporeMushroom`, a `Firebolt` és a `Spore` scripthez ebben a fejezetben **nem nyúltunk**. Ha a `PlayerSounds` és a `HealthSounds` componentet leveszed a prefabokról, a játék ugyanúgy megy tovább, csak némán.

A kész scriptek megnézhetők a mintaprojektben: [`PlayerSounds.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.16/Assets/_Project/Scripts/PlayerSounds.cs), [`HealthSounds.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.16/Assets/_Project/Scripts/HealthSounds.cs), [`OneShotSound.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.16/Assets/_Project/Scripts/OneShotSound.cs), valamint a kibővített [`PlayerMovement.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.16/Assets/_Project/Scripts/PlayerMovement.cs) és [`PauseController.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.16/Assets/_Project/Scripts/PauseController.cs) a `v0.16` címkén.

A fejezet scriptjei a mintaprojektben magyarázó megjegyzésekkel és `[Tooltip]` szövegekkel szerepelnek.

**A prefabok.** Egy új prefab készült (`OneShotSound`), hét pedig módosult: `Player`, `Goblin`, `SporeMushroom`, `Crate`, `FireboltExplosion`, `Spore`, `HUD`. Ha valamelyiket nem prefab módban, hanem a jelenetbeli példányon szerkesztetted, az **Overrides** listából alkalmazd a prefabra (**Apply All**), különben a pálya második goblinja néma marad.

Nézz rá a Console-ra, mentsd a jelenetet, és commitolj:

```
git add .
git commit -m "Chapter 16: audio (music, mixer, hero, enemy and UI sounds)"
git push
```

A commitban a hangfájlok is benne vannak: a zene 3,3 MB, a huszonegy effekt együtt kevesebb mint 200 kB.

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti értéket.

1. **Mennyit ér a tömörítés?** Jelöld ki a `calm_track-loop` fájlt, és a **Quality** csúszkát állítsd `100`-ról `50`-re, aztán `1`-re (mindig **Apply**). Figyeld az Inspector alján az **Imported Size** és a **Ratio** értékét, és hallgass bele a játékba. Hol kezd hallhatóan romlani? Állítsd a **Compression Format** értékét *PCM*-re: mekkora lett? Melyik beállítást választanád egy telefonos játékhoz?
2. **Solo és Mute.** Play közben kapcsold be a `Music` sáv **M** gombját, aztán az `Sfx` sáv **S** gombját. Mit hallasz? Kapcsold be az **Edit in Play Mode** gombot, és húzd a `Music` hangerejét `0` dB-re. Állítsd meg a játékot: megmaradt az érték? Miben más ez, mint amikor Play közben egy jelenetbeli objektum mezőjét írod át?
3. **3D hang egy 2D-s játékban.** A `Music` objektum **Spatial Blend** értéke legyen `1`, és indulj el jobbra a pályán. Mi történik a zenével, és miért? Mit hallasz fülhallgatóval a bal és a jobb oldalon? Hol lenne ennek értelme egy platformjátékban? (Gondolj egy vízesésre vagy egy tábortűzre.)
4. **A goblin riadója.** A terv szerint a goblin hangot ad, amikor észreveszi a hőst. A `Goblin` script kapjon egy `AudioClip` mezőt (`highUp`) és egy `OneShotSound` mezőt, és szólaljon meg ott, ahol a goblin a felvezetés (`WindUp`) állapotába lép. Miért elég egyetlen helyre beírni?
5. **A gomb, amelyik fölé ért az egér.** A terv *hover* hangot is kér. Tegyél a `ResumeButton` objektumra **Event Trigger** componentet, adj hozzá **Pointer Enter** eseményt, és kösd rá a `HUD` forrásának `PlayOneShot` metódusát a `tick_002` hanggal. Billentyűzettel lépkedve nem szól: melyik eseménytípus kell ahhoz? (Nézd végig a listát.)
6. **Lépések más-más hangmagasságon.** A `PlayFootstep` metódusban a `Play` hívás elé írd be: `_source.pitch = Random.Range(0.9f, 1.1f);`. Hallgasd meg a sétát. Most ugorj futás közben, és lőj: mi történik a többi hanggal? Miért? Hogyan oldanád meg, hogy csak a lépések hangmagassága változzon? (Egy objektumon két Audio Source is lehet; a `GetComponent` az elsőt adja vissza, ezért a scriptnek mezőben kell megkapnia őket.)
7. **Audio Random Container.** A `Scripts` mappán kívül, az `Audio` mappában: **Create > Audio > Audio Random Container**. Nyisd meg, és húzd bele a négy lépéshangot. Mit tud állítani a hangerőn és a hangmagasságon? Egy próbaobjektum Audio Source componentjének **Audio Generator** mezőjébe a konténer is behúzható: ezért nem *AudioClip* a mező neve. Mit old meg helyettünk, amit a `PlayFootstep` most kódból csinál?
8. **A beépített rövidítés.** A `HealthSounds` `Play` metódusában az `Instantiate` és a `sound.Play` sor helyére írd ideiglenesen: `AudioSource.PlayClipAtPoint(clip, transform.position);`. Üsd a ládát, és nézd közben az Audio Mixer ablakot: melyik sáv mozdul, és melyik nem? Halkabb vagy hangosabb lett? Mindkettőre megvan a magyarázat a 16.8. pontban.
9. **Némuljon el a szünetben.** A `SetPaused` metódus elejére írd be: `AudioListener.pause = isPaused;`. Mi történik a zenével a szünet alatt? És a szünet hangjával meg a gombok kattanásával? Keresd meg az Audio Source dokumentációjában az `ignoreListenerPause` tulajdonságot: melyik forráson kellene bekapcsolni, hogy a felület mégis szóljon?
10. **Nehezebb: beúszó zene.** Írj `MusicFade` scriptet a `Music` objektumra: a `Start` állítsa a forrás `volume` értékét nullára, az `Update` pedig két másodperc alatt vigye fel `1`-re a `Mathf.MoveTowards` hívással, ahogy a `DamageFlash` az alfát. A `Time.deltaTime` helyett használd a `Time.unscaledDeltaTime` értéket. Mi a különbség, és mikor derülne ki, ha a rosszat választod?

<!-- pdf-page-break -->

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | A négy hangmappa az `Assets/ThirdParty` alatt van, a Kenney-mappákban ott a `License.txt`, a fájlok neve az eredeti. |
| ☐ | A `CREDITS.md` fájlban szerepel a három Kenney-csomag és a zene. |
| ☐ | A `calm_track-loop` **Load Type** értéke *Compressed In Memory*. |
| ☐ | A jelenetben van `Music` objektum: Audio Source, **Play On Awake** és **Loop** bepipálva, az Output `Music`. |
| ☐ | Az `Assets/_Project/Audio` mappában ott a `MainMixer`, benne a `Master` alatt a `Music` (-12 dB) és az `Sfx` csoport. |
| ☐ | Minden Audio Source **Output** mezője ki van töltve: a zenéé `Music`, a többié `Sfx`. |
| ☐ | A `PlayerMovement` scriptben van `Jumped` és `Landed` esemény; a földet érést a `wasGrounded` változó veszi észre. |
| ☐ | A `Player` prefabon van Audio Source (Play On Awake nélkül), **Player Sounds** (négy lépéshang, Jump, Land, Swing, Cast) és **Health Sounds**. |
| ☐ | A `Player_Run` clipen két `PlayFootstep` jelölő van (1. és 5. képkocka), a `Player_Attack` clipen `PlaySwing` (1.), a `Player_Cast` clipen `PlayCast` (3.). |
| ☐ | A lépések a lábbal együtt szólnak, a levegőben nincs lépéshang; az ugrás és a földet érés hangja külön szól. |
| ☐ | A `FireboltExplosion` és a `Spore` prefabon **Play On Awake** hangforrás van. |
| ☐ | A `OneShotSound` prefab a `Prefabs` mappában van; Play közben a `OneShotSound(Clone)` megjelenik, és a hang végén eltűnik. |
| ☐ | A goblin, a gomba és a láda sérülése és halála is hallatszik; a láda törésének hangja végigszól. |
| ☐ | A hős **Restart Delay** értéke `1.5`, a halál hangja végigszól az újraindulás előtt. |
| ☐ | A szünetpanel két gombja kattan; az **Esc** hangot ad a szünet be- és kikapcsolásakor is, álló idő mellett. |
| ☐ | A Scene nézetben nem látszik hangszóró ikon. |
| ☐ | A Console üres: nincs benne se hiba, se figyelmeztetés. |
| ☐ | El tudod mondani, mi a különbség a `Play` és a `PlayOneShot` között, és miért némul el a hang, ha a gazdája megszűnik. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| Semmi nem szól, a szintmérők mozognak | a Game nézet **Mute Audio** gombja be van kapcsolva, vagy a gép néma | kattints a Game nézet eszköztárán az áthúzott hangszóróra |
| Semmi nem szól, a szintmérők sem mozognak | egy sáv **M** vagy egy másik sáv **S** gombja bekapcsolva maradt | kapcsold ki az Audio Mixer ablakban |
| *There are no audio listeners in the scene* | a `MainCamera` objektumról lekerült az Audio Listener | **Add Component > Audio Listener** a kamerára |
| *There are 2 audio listeners in the scene* | egy második kamerán is van Audio Listener | csak egyen maradjon |
| A zene egyszer lemegy, és csend lesz | a **Loop** nincs bepipálva | pipáld be a `Music` objektumon |
| A zene nem indul el | a **Play On Awake** nincs bepipálva, vagy az Audio Generator üres | 16.3. pont |
| A zene túl hangos, hiába állítod a `Music` csoportot | a `Music` objektum **Output** mezője üres, vagy `Sfx` | 16.4. pont: Output: `Music` |
| Az új csoport a `Music` alá került | a **+** megnyomásakor nem a `Master` volt kijelölve | húzd a csoportot a `Master` sorára |
| *'Random' is an ambiguous reference between 'UnityEngine.Random' and 'System.Random'* | a fájl elején `using System;` is áll | vedd ki, vagy írd ki: `UnityEngine.Random.Range(…)` |
| Ugráskor nincs hang | a `PlayerMovement` nem hívja az `OnJumped()` metódust, vagy a **Jump** mező üres | 16.5. pont |
| A földet érés hangja folyamatosan szól | a `wasGrounded` sor a talajvizsgálat **után** áll | előbb mentsd el a régi értéket, utána írd felül |
| A jelenet indulásakor megszólal a földet érés hangja | a hős a levegőből érkezik | így van rendjén |
| *AnimationEvent 'PlayFootstep' on animation 'Player_Run' has no receiver* | a metódus neve más, vagy a **Player Sounds** nincs azon az objektumon, amelyiken az Animator | 12.8. pont; a név betűre egyezzen |
| A lépéshang nem a lépéssel együtt szól | a jelölők nem az 1. és az 5. képkockán állnak | húzd őket a helyükre az Animation ablakban |
| `IndexOutOfRangeException` a `PlayFootstep` metódusban | a `Random.Range` felső határa nem a tömb hossza | `Random.Range(0, _footsteps.Length)` |
| Minden lépés ugyanúgy szól | a **Footsteps** lista egy elemű, vagy mind a négy helyen ugyanaz a clip áll | négy különböző lépéshang |
| A hős a jelenet indulásakor megszólal | a hős Audio Source componentjén bent maradt a **Play On Awake** pipa, és van clip a mezőben | vedd ki a pipát, az Audio Generator legyen üres |
| A láda törése, az ellenség halála néma vagy csak kattan | a hang a megszűnő objektum saját forrásán szól | 16.8. pont: `OneShotSound` |
| `NullReferenceException` a `HealthSounds` `Play` metódusában | a **Sound Prefab** mező üres | húzd be a `OneShotSound` prefabot |
| A `OneShotSound(Clone)` objektumok gyűlnek a Hierarchyben | hiányzik a `Destroy` sor | `Destroy(gameObject, clip.length / source.pitch);` |
| A sérülés hangjának a vége lemarad | a `Destroy` nem oszt a pitch értékével | 16.8. pont |
| A gomb kattanása nem szól | az **On Click ()** második sorában a clipmező üres, vagy a sorba nem a `HUD` objektum került | 16.9. pont |
| A függvénylistában nincs `AudioSource` | a mezőbe húzott objektumon nincs Audio Source | a `HUD` gyökerét húzd be |
| A szünetnek nincs hangja | a `GameManager` **Ui Source** mezője üres | húzd rá a `HUD` objektumot |
| A hangerőcsúszka (majd a 23. fejezetben) egy hangra nem hat | annak a forrásnak üres az **Output** mezője | minden forrás kapjon csoportot |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.16` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.16).

---

# 17. fejezet: Tilemap

A próbapálya eddig hat nyújtott téglalapból állt: arra volt jó, hogy legyen min futni, amíg a hős, a goblin és a gomba elkészül. Ebben a fejezetben megépül az első **igazi** pálya, a terv szerinti Whispering Woods: 140 mező hosszú, gödörrel, goblintáborral, tüskés árokkal, fennsíkkal és egy híddal, amely alatt rejtett szurdok húzódik. A talajt nem objektumokból rakjuk ki, hanem **csempékből** festjük, a Unity erre való eszközével, a Tilemappel. A pálya fákat, bokrokat, kunyhót kap, a láda végre ládának látszik, és össze is törik. A fejezet második fele arról szól, ami minden új pálya után következik: a kész pálya előhoz három hibát, amely a próbapályán nem látszott, és a hátteret is újra be kell állítani.

**Új fogalmak:** csempe (tile), Tilemap, Grid, Tile asset, Tile Palette, Tilemap Renderer, ecset (brush), Box Fill, szeletelés rácsra (Grid By Cell Size), a szeletelés módszerei (Delete Existing, Smart, Safe), Rule Tile, 2D Tilemap Extras csomag, Tilemap Collider 2D, Composite Collider 2D, Composite Operation, Geometry Type (Outlines, Polygons), CC BY licenc, megnevezés (attribution), „minden jog fenntartva”, számolás az Inspector mezőjében (`-=`), `Rigidbody2D.simulated`, `IsTouchingLayers`, `Rigidbody2D.position`, Interpolate.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.16` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.16). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.16 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 17.1 Mit kér a terv?

Pályát nem a szerkesztőben kezdünk el építeni, hanem papíron. A Cinderwood terve (GDD) a 6. pontjában két dolgot ad ehhez: **szabályokat** (6.1), amelyek a hős mozgásából következnek, és egy **vázlatot** (6.2) arról, mit tanuljon meg a játékos az első pályán.

A szabályok:

| A terv sora (6.1) | Érték | Mit jelent a pályán? |
|---|---|---|
| *Highest step the player can jump onto* | 3 mező | ennél magasabb lépcső fal: a hős nem jut fel rá |
| *Widest gap on the same height* | 5 mező | ennél szélesebb szakadékot nem lehet átugrani (a 6 mezős a titkos helyeké) |
| *Minimum ceiling height above a walkable floor* | 3 mező | ahol járni lehet, ott a hős fölött legalább ennyi hely van |
| *Minimum platform length where an enemy patrols* | 6 mező | rövidebb darabon a goblin csak forgolódna |
| *Distance between checkpoints* | 40–60 mező | ennyit kell legfeljebb újra megtenni egy halál után |
| *Screen size in tiles* | 16 × 9 | ennyit lát egyszerre a játékos |

A vázlat hét **ütemre** (beat) osztja a pályát. Minden ütem egyetlen dolgot tanít, és mindegyik az előzőre épül:

| Ütem | Mit tanul a játékos? (6.2) | A mi pályánkon |
|---|---|---|
| 1 | futás, ugrás egy ártalmatlan gödör fölött | sekély gödör: aki beleesik, kiugrik belőle |
| 2 | az első goblin sík terepen | láda, aztán egy goblin; utána a goblinok tábora |
| 3 | tüskék kis platformok alatt: pontos ugrások | tüskés árok három kis platformmal |
| 4 | checkpoint | a fennsík: pihenő a nehéz rész után (a checkpoint a 20. fejezetben érkezik) |
| 5 | spóragomba egy párkányon, amelyet bottal nem lehet elérni | a 14. fejezet párkánya, új helyen |
| 6 | híd, alatta rejtett szilánk | híd, alatta szurdok, ahová le lehet ereszkedni |
| 7 | portál | domb a pálya végén (a portál a 20. fejezetben érkezik) |

Ebből készült a pályarajz. Egy mező egy unit; a vízszintes tengelyen a mezők sorszáma áll 0-tól 139-ig, a függőlegesen a magasság, a fő talajszint a 0.

<p class="figure"><img class="shot" src="img/ch17-level-plan.jpg" alt="A pálya rajza három sorban, a mezők sorszámával és a magassággal: indulás a teleportkőnél, gödör, első goblin, goblintábor, szakadék, tüskés árok platformokkal, fennsík, spóragomba a párkányon, híd a szurdok fölött, portáldomb" width="747"></p>

A pálya rajza. A sárga címkék az ütemek, a fehér keret az a 16 × 9 mező, amelyet a kamera egyszerre mutat. A rózsaszín négyzetek későbbi fejezetek helyei (szilánkok, checkpoint, pattogó gomba, portál): most üresen maradnak, de a pálya már számol velük.

Ugyanez számokkal. A *felszín* az a magasság, amelyen a hős áll:

| Mezők | Felszín | Mi van ott? |
|---|---|---|
| 0–1 | 6 | bal oldali fal: a pálya széle |
| 2–13 | 0 | indulás, teleportkő |
| 14–16 | -2 | ártalmatlan gödör (1. ütem) |
| 17–31 | 0 | láda, első goblin (2. ütem) |
| 32–44 | 1 | goblintábor: kunyhó, két goblin, két láda egymáson |
| 45–47 | nincs | szakadék: aki beleesik, meghal |
| 48–50 | 1 | pihenő az árok előtt |
| 51–64 | -1 | tüskés árok, fölötte három kis platform (3. ütem) |
| 65–79 | 5 | fennsík (4. ütem) |
| 80–82, 83–85 | 3, 1 | lépcső lefelé |
| 86–105 | 0 | spóragomba a párkányon (5. ütem) |
| 106–113 | -4, -5 | szurdok, fölötte híd (6. ütem) |
| 114–115, 116–117 | -3, -1 | lépcső a szurdokból kifelé |
| 118–129 | 0 | az utolsó egyenes |
| 130–137 | 2 | portáldomb (7. ütem) |
| 138–139 | 8 | záró fal |

**Ellenőrizzük a szabályokkal.** A legmagasabb lépcső, amelyre fel kell jutni, 2 mező (a szurdok lépcsői és a portáldomb); a két fal 6 és 8 magas, tehát tényleg fal. A szakadék 3, a híd utáni rés 4 mező széles. A híd alatt 4 mező a belmagasság. A goblinok 15 és 13 mező hosszú szakaszon járőröznek. Egy helyen engedtünk: az indulástól a checkpoint helyéig 63, onnan a portálig 65 mező az út, a terv pedig legfeljebb 60-at kér. A fennsík a pálya természetes pihenője, a checkpoint ezért marad ott. Az ilyen eltérést nem titokban követjük el: a terv változásnaplójába való, hogy a következő pályánál tudjuk, miért engedtünk, vagy hogy a szabályon kell-e igazítani.

> **A szintén két út vezet át.** A híd után 4 mező széles rés következik. Aki átugorja, megy tovább a portál felé. Aki leesik, a szurdok lépcsőjén találja magát, és besétálhat a híd alá: ott lesz majd a harmadik szilánk. Jó pályán a „hiba” gyakran a titkos út kezdete.

## 17.2 Mi az a Tilemap?

A 3.1. pontban megkérdeztük: miért nem csempénként rakjuk ki a pályát? Akkor az volt a válasz, hogy a nagy, nyújtható darab **egyetlen GameObject**, amelyet könnyű odébb tenni. Egy 140 mezős pálya talaja viszont 1452 csempe. Ennyi GameObjectet senki nem akar egyenként elhelyezni, és a Unity sem szívesen rajzol ki.

A **Tilemap** erre való: egyetlen GameObject, amely egy rács celláiban tárolja, melyik cellában melyik csempe áll. Négy szereplője van:

| Szereplő | Mi ez? | Hasonlat |
|---|---|---|
| **Grid** | component, amely megadja a rácsot: mekkora egy cella, és milyen alakú | a kockás füzet |
| **Tilemap** | component a Grid egy gyerekén: ez tárolja, melyik cellában mi van | a rajz a füzet egy lapján |
| **Tile** | asset: egy sprite-ra mutat, és megmondja, hogyan ütközzön | a matrica |
| **Tile Palette** | ablak: innen választod ki a csempét, és itt vannak a festőeszközök | a matricás lap és a tolltartó |

A Tilemap mellett mindig ott ül egy **Tilemap Renderer** is: az rajzolja ki a csempéket, és ugyanúgy van **Sorting Layer** és **Order in Layer** mezője, mint a Sprite Renderernek (2.4. pont).

Egy Grid alatt több Tilemap is lehet, mint több átlátszó lap egymáson: az egyiken a talaj, a másikon például a háttér díszei. Mi egyetlen lappal dolgozunk, a neve `Ground` lesz.

**Mi marad GameObject?** Minden, ami több egy képnél:

| Csempe lesz | GameObject marad | Miért? |
|---|---|---|
| a talaj, a lebegő füves platformok, a híd | | állnak, nincs rajtuk script, a rácsra illenek |
| | a láda, a tüskék, a goblinok, a gomba | scriptjük, életerejük, saját colliderük van |
| | a gomba párkánya | fél mezővel a rács fölött áll (a 14.9. pontban így mértük ki) |
| | a fák, a bokrok, a kunyhó | nem a rácsra illenek, és takarási sorrendjük van |

A szabály: **ami a rácsra illik és csak áll, az csempe; ami csinál valamit, az GameObject.**

A Tilemap két csomagból áll, és a 2D sablon mindkettőt telepítette (**Window > Package Management > Package Manager**, 9.3. pont): a **2D Tilemap Editor** adja a Tile Palette ablakot, a **2D Tilemap Extras** pedig a 17.6. pont okos csempéjét.

## 17.3 A csempelap újraszeletelése

A 3.2. pontban a csempelapból három nagy téglalapot vágtunk ki kézzel: `Woods_Ground`, `Woods_Platform`, `Woods_PlatformStone`. A Tilemaphez a lap **minden** 32 × 32 képpontos mezője külön sprite kell legyen.

1. A Project ablakban jelöld ki a `ThirdParty/KarsioriWoods/Tiles/Tilesheet - WOODS` képet, és az Inspectorban kattints az **Open Sprite Editor** gombra.
2. Kattints a `Woods_Ground` téglalapra (a lap jobb alsó sarkában a 3 × 3 mezős tömb), és nyomd meg a **Delete** billentyűt. Ugyanígy töröld a `Woods_Platform` téglalapot is. A `Woods_PlatformStone` **maradjon**.
3. A Sprite Editor tetején nyisd le a **Slice** menüt, és állítsd be:

| Mező | Érték |
|---|---|
| **Type** | Grid By Cell Size |
| **Pixel Size** | 32 × 32 |
| **Offset**, **Padding** | 0 |
| **Keep Empty Rects** | üres |
| **Pivot** | Center |
| **Method** | Safe |

4. Kattints a **Slice**, majd a Sprite Editor tetején az **Apply** gombra, és zárd be az ablakot.

<p class="figure"><img class="shot" src="img/ch17-slice.png" alt="A Sprite Editor Slice ablaka: Type Grid By Cell Size, Pixel Size 32 és 32, Pivot Center, Method Safe" width="400"></p>

A **Slice** ablak. ① rácsra szeletelünk, a cella méretét adjuk meg ② egy csempe 32 × 32 képpont ③ az üres mezőkből nem lesz sprite ④ a **Safe** módszer nem nyúl ahhoz, ami már megvan

A lapon 84 új sprite keletkezett `Tilesheet - WOODS_0` … `Tilesheet - WOODS_83` néven: a számozás a bal felső sarokból indul, soronként halad, és az üres mezőket kihagyja. A nyolcvanötödik a megmaradt `Woods_PlatformStone`.

**Mit jelent a Method?** Azt, hogy mi történjen a lapon már meglévő sprite-okkal:

| Method | Mit csinál? | Mikor jó? |
|---|---|---|
| **Delete Existing** | mindent töröl, és elölről szeletel | új lapnál, amelyet még senki nem használ |
| **Smart** | megpróbálja megtartani és az új rácshoz igazítani a meglévőket | ha a lap átrendeződött |
| **Safe** | csak hozzáad: ahol már van sprite, azt a mezőt békén hagyja | ha a lap sprite-jait a projekt már használja |

A `Woods_PlatformStone` sprite-ra a `PlatformStone` prefab hivatkozik. A *Delete Existing* ezt is törölte volna, a gomba párkánya pedig kép nélkül marad. A **Safe** megőrzi. Éppen ezért kellett viszont a másik két téglalapot **kézzel** törölni: a Safe az általuk lefedett tizenkét mezőt is békén hagyta volna, pedig pont azok a talaj és a füves platform csempéi.

Jegyezd fel azt a kilenc csempét, amelyre szükségünk lesz:

| Sprite | Mi van rajta? |
|---|---|
| `Tilesheet - WOODS_61`, `_62`, `_63` | a talaj felső sora: bal sarok, füves tető, jobb sarok |
| `Tilesheet - WOODS_74`, `_75`, `_76` | a talaj oldala és belseje: bal szél, föld, jobb szél |
| `Tilesheet - WOODS_52`, `_53`, `_54` | lebegő füves platform: bal vég, közép, jobb vég |

Ha nálad más számok állnak a nevek végén, a képük alapján keresd meg őket: a lap jobb szélén vannak egymás alatt.

**Ami most elromlott.** Nézz a Scene nézetre: a talaj és a füves platform eltűnt. A `Ground_A` … `Ground_D` és a `Platform_A` objektum Sprite Rendererében a **Sprite** mező értéke *Missing (Sprite)*: a két törölt sprite-ra hivatkoztak. A jelenetbeli objektumokra már nincs szükség: a régi pálya megy. A `Platform` prefabot viszont rendbe kell tenni: a pályán nem lesz belőle példány, de a `PlatformStone` belőle származik (3.6. pont), ezért nem törölhető, és hibás hivatkozás sem maradhat benne.

5. Nyisd meg a `Platform` prefabot (dupla kattintás), és a Sprite Renderer **Sprite** mezőjébe húzd be a `Tilesheet - WOODS_53` sprite-ot.
6. A sprite cseréjekor a **Size** visszaugrott 1 × 1-re: írd vissza 4 × 1-re. Lépj ki a prefabból.
7. A Hierarchyben a `Level` alatt jelöld ki a `Ground_A`, `Ground_B`, `Ground_C`, `Ground_D`, `Platform_A`, `Platform_B` és `Platform_C` objektumot (**Ctrl** + kattintás), és töröld őket (**Delete**). A hős, a láda és a tüskék most a semmiben lógnak: szerkesztés közben nem esnek le.

> **A törlés ára.** Egy sprite, egy script vagy egy prefab törlésekor a szerkesztő nem szól, hogy valaki még használja: a hivatkozás helyén egyszerűen *Missing* marad. Mielőtt törölsz, kérdezd meg a **Find References In Scene** paranccsal (10.6. pont), és törlés után nézz végig a prefabokon is.

## 17.4 A paletta

A sprite-ból még nem lehet festeni: előbb **Tile** asset kell belőle, a Tile assetek pedig egy **palettára** kerülnek.

1. A Project ablakban az `Assets/_Project` mappában hozz létre egy `Tiles` mappát.
2. **Window > 2D > Tile Palette.** Az ablakot húzd a fülénél fogva az Inspector mellé, ugyanabba a fülsorba: festés közben a Scene nézetet és a palettát egyszerre kell látnod.
3. Az ablak tetején nyisd le a paletták listáját, és válaszd a **Create New Tile Palette** sort. A megjelenő **Create New Palette** panelen a **Name** legyen `Woods`, a többi mező maradjon (**Grid:** Rectangle, **Cell Size:** Automatic). A **Create** gomb után megjelenő mappaválasztóban add meg az `Assets/_Project/Tiles` mappát.
4. A Project ablakban nyisd ki a `Tilesheet - WOODS` kép melletti kis nyilat: megjelennek a sprite-jai. Kattints a `Tilesheet - WOODS_0` sprite-ra, aztán a **Shift** nyomva tartásával a `Tilesheet - WOODS_83` sprite-ra: mind a 84 ki van jelölve.
5. Húzd őket a Tile Palette ablak üres közepére. A Unity megkérdezi, hová mentse az új Tile asseteket: megint az `Assets/_Project/Tiles` mappát add meg.

A `Tiles` mappában most 85 új fájl van: a `Woods` paletta (ez valójában egy prefab, benne egy kis Tilemappel) és 84 Tile asset, a sprite-ok nevével. A palettán a csempék ugyanúgy állnak, mint a csempelapon.

<p class="figure"><img class="shot" src="img/ch17-palette.png" alt="A Tile Palette ablak az Inspector mellett: felül az eszközsor, alatta az Active Tilemap és a paletta neve, középen a Woods paletta csempéi" width="400"></p>

A Tile Palette ablak. ① a festőeszközök ② **Active Tilemap**: melyik Tilemapre festesz ③ a paletta neve ④ a csempék: amelyikre kattintasz, azzal festesz. A bal alsó, különálló csempe a 17.6. pontban kerül majd a palettára, és a képen a **Box Fill** eszköz van kiválasztva.

Kattints a Project ablakban az egyik Tile assetre, és nézd meg az Inspectorban. Három mezője számít:

| Mező | Jelentése |
|---|---|
| **Sprite** | a csempe képe |
| **Color** | színezés, mint a Sprite Rendereren |
| **Collider Type** | *None*: nem ütközik; *Sprite*: a kép alakja szerint ütközik; *Grid*: a teljes cella ütközik |

A **Collider Type** alapértéke *Sprite*. A talaj csempéi a teljes mezőt kitöltik, náluk ez ugyanaz, mint a *Grid*.

## 17.5 Grid, Tilemap, és az első ecsetvonás

1. **GameObject > 2D Object > Tilemap > Rectangular.** A Hierarchyben megjelent egy `Grid` objektum, alatta egy `Tilemap` nevű gyerek. A gyereket nevezd át `Ground`-ra.

<p class="figure"><img class="shot" src="img/ch17-tilemap-menu.png" alt="A GameObject menü 2D Object, Tilemap almenüje: Rectangular, Hexagonal Flat Top, Hexagonal Point Top, Isometric, Isometric Z as Y" width="400"></p>

A **Tilemap** almenü. A rács nem csak négyzetes lehet: hatszögrács a stratégiai játékokhoz, izometrikus a ferde nézetű pályákhoz. Nekünk a **Rectangular** kell.

2. Jelöld ki a `Grid` objektumot. A **Grid** component **Cell Size** mezője (1, 1, 0): egy cella 1 × 1 unit. Ez azért jó így, mert a csempék 32 képpontosak, a csempelap **Pixels Per Unit** értéke pedig 32 (2.2. pont): egy csempe pontosan egy cella.
3. Jelöld ki a `Ground` objektumot, és az Inspector tetején a **Layer** legyen `Ground`. A hős és a goblin ezen a layeren keresi a talajt (7. és 13. fejezet): e nélkül a hős állna a csempéken, de ugrani nem tudna róluk.
4. A **Tilemap Renderer** componentben a **Sorting Layer** legyen `World`, az **Order in Layer** maradjon `0`.

Most fessünk. A Tile Palette **Active Tilemap** mezőjében a `Ground` áll (ha nem, válaszd ki). Az eszközsor ikonjai balról jobbra:

| Eszköz | Billentyű | Mire való? |
|---|---|---|
| **Select** | S | cellák kijelölése a Scene nézetben |
| **Move** | M | a kijelölt cellák áthelyezése |
| **Paint** | B | festés a kiválasztott csempével: kattintás vagy húzás |
| **Box Fill** | U | téglalap kitöltése: húzd sarkától sarkáig |
| **Pick** | I | „pipetta”: a Scene nézetben egy már lefestett csempére kattintva azt veszi az ecsetre |
| **Erase** | D | törlés |
| **Fill** | G | zárt terület kitöltése, mint a rajzprogramok festékesvödre |

5. Kattints a palettán a füves tetejű csempére (`Tilesheet - WOODS_62`), válaszd a **Paint** eszközt, és húzz egy vízszintes csíkot a Scene nézetben, valahol a hős alatt. Válaszd a föld csempéjét (`_75`) és a **Box Fill** eszközt, és húzz alá egy téglalapot.

A csempék ott vannak a Scene nézetben, pontosan a rács celláiban. A széle viszont csupasz: a föld oldalán nincs kő, a sarkán nincs lekerekítés. Ezt a következő pont oldja meg.

## 17.6 Rule Tile: a csempe, amelyik körülnéz

Próbáld meg kézzel megfesteni egy domb sarkát: bal felső sarok, mellé füves tető, alá bal szél, mellé föld. Hat különböző csempe, és ha a dombot egy mezővel szélesebbre veszed, a szélét újra kell festeni. Egy 140 mezős pályán ez napokig tartana.

A **Rule Tile** olyan csempe, amelyik megnézi a szomszédjait, és azok alapján választ képet. Te csak annyit festesz: „itt talaj van”. A sarkot, a tetőt és a szélt ő rakja a helyére, és ha később belenyúlsz a pályába, a szomszédos csempék maguktól átrajzolódnak.

1. A Project ablakban állj az `Assets/_Project/Tiles` mappára: **Create > 2D > Tiles > Rule Tile.** A neve legyen `WoodsGround`.
2. Az Inspectorban a **Default Sprite** mezőbe húzd be a `Tilesheet - WOODS_75` sprite-ot (föld). Ezt a képet kapja az a csempe, amelyre egyik szabály sem illik. A **Default Collider** maradjon *Sprite*.
3. A **Tiling Rules** lista alatt kattints ötször a **+** gombra.

Minden szabály egy 3 × 3-as kis rács és egy kép. A rács közepe maga a csempe, a nyolc mező körülötte a nyolc szomszéd. Egy szomszédmezőre kattintva három állapot között váltasz:

| A mezőben | Jelentése |
|---|---|
| zöld nyíl (első kattintás) | ott **ugyanilyen** csempének kell állnia |
| piros X (második kattintás) | ott **nem** állhat ugyanilyen csempe |
| üres (harmadik kattintás) | mindegy |

4. Állítsd be az öt szabályt **ebben a sorrendben**, és húzd be mindegyikhez a képet:

| Szabály | Piros X | Sprite | Mit jelent? |
|---|---|---|---|
| 1. | fölötte és balra | `Tilesheet - WOODS_61` | bal felső sarok |
| 2. | fölötte és jobbra | `Tilesheet - WOODS_63` | jobb felső sarok |
| 3. | fölötte | `Tilesheet - WOODS_62` | füves tető |
| 4. | balra | `Tilesheet - WOODS_74` | bal szél |
| 5. | jobbra | `Tilesheet - WOODS_76` | jobb szél |

<p class="figure"><img class="shot" src="img/ch17-ruletile.png" alt="A WoodsGround Rule Tile Inspectora: Default Sprite, alatta öt szabály, mindegyikben egy három-szor-hármas rács piros X jelekkel és a hozzá tartozó csempe képe" width="400"></p>

A `WoodsGround` Rule Tile. ① a kép, ha egyik szabály sem illik ② a szomszédok rácsa: a piros X azt jelenti, hogy ott nincs talaj ③ a szabály képe

**Miért számít a sorrend?** A Rule Tile felülről lefelé halad a listán, és az **első** illő szabálynál megáll. A bal felső sarokra a 3. szabály is illik (fölötte nincs talaj), ezért a sarkok szabályának előbb kell állnia, mint a tetőének. Ugyanaz a helyzet, mint egy `if` – `else if` láncban: a szűkebb feltétel megy előre.

**Miért nincs szabály a talaj aljára?** Mert soha nem látjuk: a talajt mindenhol a -10-es sorig töltjük ki, a kamera pedig nem megy olyan mélyre (17.8. pont). Amit a játékos nem lát, arra ne írj szabályt.

5. Húzd a `WoodsGround` assetet a Project ablakból a Tile Palette egy üres cellájára. Mostantól lehet vele festeni.
6. Az **Erase** eszközzel töröld le a 17.5. pont próbafestését, aztán a `WoodsGround` csempével és a **Box Fill** eszközzel húzz egy téglalapot, majd mellé egy magasabbat. A sarkok, a fű és a szélek a helyükre kerültek. Fess hozzá még egy oszlopot: a régi szél földdé változik, az új oszlop lesz a szél.

<p class="figure"><img class="shot" src="img/ch17-boxfill.jpg" alt="A Scene nézetben a rácsra festett talajdarab füves tetővel, sarkokkal és köves szélekkel, jobbra a Tile Palette a Box Fill eszközzel és a Woods palettával" width="747"></p>

Egyetlen csempével festett talajdarab. ① a `Grid` és a `Ground` a Hierarchyben ② a sarkokat, a füvet és a széleket a Rule Tile választotta ③ a **Box Fill** eszköz ④ a `WoodsGround` a palettán

## 17.7 Collider a csempéknek

Indítsd el a játékot. A hős **átesik** a csempéken, és a pálya újraindul: a Tilemap egyelőre csak kép.

1. Jelöld ki a `Ground` objektumot: **Add Component > Tilemap Collider 2D.**

A Scene nézetben a lefestett csempék között vékony vonalak jelentek meg: minden csempe külön collider. Play: a hős megáll a talajon. Működik, de két baj van vele:

- **Sok.** A kész pályán 1452 csempe lesz, mindegyik külön ütközőalak, pedig a hős a legtöbbjéhez soha nem ér hozzá: a talaj belsejében vannak.
- **Varratok.** Két szomszédos csempe között a talaj teteje nem egyetlen él, hanem két él, amely egy pontban találkozik. A fizika időnként „megbotlik” az ilyen pontban: a futó hős megakad vagy megugrik a sík talajon. A hiba ritka és véletlenszerű, ezért különösen bosszantó megkeresni.

A megoldás, hogy a csempék collidereit egyetlen alakká olvasztjuk össze:

2. **Add Component > Composite Collider 2D.** A Unity egy **Rigidbody 2D** componentet is feltett: a Composite Collider e nélkül nem működik.
3. A **Rigidbody 2D** componentben a **Body Type** legyen **Static**. (Dynamic maradva a talaj az első képkockában lezuhanna a hős alól.)
4. A **Tilemap Collider 2D** componentben a **Composite Operation** legyen **Merge**.
5. A **Composite Collider 2D** componentben a **Geometry Type** legyen **Polygons**.

<p class="figure"><img class="shot" src="img/ch17-collider-compare.jpg" alt="Két kép a Scene nézetből ugyanarról a talajdarabról: balra a csempék között rácsvonalak, jobbra csak a külső körvonal" width="747"></p>

Balra a **Tilemap Collider 2D** egyedül: csempénként egy négyzet. Jobbra a **Composite Collider 2D**-vel: egyetlen alak, belső vonalak nélkül.

<p class="figure"><img class="shot" src="img/ch17-composite-inspector.png" alt="A Ground Inspectora: Tilemap Collider 2D Composite Operation Merge értékkel, Rigidbody 2D Static, Composite Collider 2D Geometry Type Polygons" width="400"></p>

A `Ground` három fizikai componentje. ① **Composite Operation:** Merge ② **Body Type:** Static ③ **Geometry Type:** Polygons

| Mező | Érték | Miért? |
|---|---|---|
| **Composite Operation** | Merge | a csempék alakjait össze kell adni (a többi érték metszetet, különbséget képez) |
| **Body Type** | Static | a talaj nem mozog |
| **Geometry Type** | Polygons | az alak **tömör** |

A **Geometry Type** másik értéke, az *Outlines*, csak a körvonalat tartja meg: az alak belül üres, mint egy drótkeret. Ez gyorsabb, de ha egy gyors test egyszer átjut a vonalon, belül semmi nem löki ki. A *Polygons* tömör alakot ad, amelyből a fizika kitolja, ami belekerült.

Play: a hős ugyanúgy áll a talajon, mint eddig, csak most egyetlen alakon.

## 17.8 Megépül a pálya

**Nevek és csoportok.**

1. A régi talajt a 17.3. pontban töröltük. A `Level` alatt a `Platform_D` megmaradt: ez a gomba párkánya. Nevezd át `MushroomLedge`-re. A `Crate` neve legyen `Crate_A`, a `Spikes` neve `Spikes_A`.
2. **GameObject > Create Empty**, a neve legyen `Enemies`, a helye (0, 0, 0). Húzd bele a `Goblin` és a `SporeMushroom` objektumot, a goblint nevezd át `Goblin_A`-ra.
3. Az **Erase** eszközzel töröld le a próbafestést a `Ground` Tilemapről.

**A talaj.** A `WoodsGround` csempével és a **Box Fill** eszközzel fesd meg a 17.1. pont táblázatát. Minden szakasz egy téglalap: a legfelső sorától a -10-es sorig tart. A legfelső sor mindig eggyel **kisebb**, mint a felszín, mert a cella neve az alsó sarkának a helye: a 0 magas felszín a -1-es sor csempéinek a teteje.

> **Melyik cellában járok?** Egy cella neve a bal alsó sarkának a helye: a (6, -1) cella X irányban 6-tól 7-ig, Y irányban -1-től 0-ig tart. Ha a Tile Palette **Select** eszközével a Scene nézetben egy cellára kattintasz, az Inspector kiírja a helyét (**Grid Selection**, **Position**), alatta azt is, melyik csempe áll benne. A `Player` objektum X = 5.5-nél áll: ő az 5-ös oszlop közepe.

<p class="figure"><img class="shot" src="img/ch17-grid-selection.jpg" alt="A Scene nézetben egy kijelölt cella a talaj felső sorában, az Inspectorban Grid Selection, Position 6 és -1, Tile WoodsGround, Sprite Tilesheet - WOODS_62" width="747"></p>

① a kijelölt cella a talaj felső sorában ② a helye: (6, -1) ③ a csempéje a `WoodsGround`, és a szabályok a füves tető képét választották (a kép a kész pályán készült)

| Oszlopok | Legfelső sor | Felszín | &nbsp; | Oszlopok | Legfelső sor | Felszín |
|---|---|---|---|---|---|---|
| 0–1 | 5 | 6 | | 83–85 | 0 | 1 |
| 2–13 | -1 | 0 | | 86–105 | -1 | 0 |
| 14–16 | -3 | -2 | | 106–108 | -5 | -4 |
| 17–31 | -1 | 0 | | 109–113 | -6 | -5 |
| 32–44 | 0 | 1 | | 114–115 | -4 | -3 |
| 48–50 | 0 | 1 | | 116–117 | -2 | -1 |
| 51–64 | -2 | -1 | | 118–129 | -1 | 0 |
| 65–79 | 4 | 5 | | 130–137 | 1 | 2 |
| 80–82 | 2 | 3 | | 138–139 | 7 | 8 |

A 45–47. oszlop üresen marad: ez a szakadék. Nem kell elsőre pontosnak lennie. Fess nagy téglalapokat, aztán igazíts: ahol sok lett, ott az **Erase** eszközzel törölsz, ahol kevés, ott hozzáfestesz, és a Rule Tile mindkét esetben rendbe teszi a széleket. A végén 1452 csempe áll a pályán, és te egyetlen sarkot sem festettél kézzel.

**A lebegő platformok és a híd.** Ezek nem a `WoodsGround` csempéből készülnek, hanem a három platformcsempéből: bal vég (`Tilesheet - WOODS_52`), közép (`_53`), jobb vég (`_54`). A **Paint** eszközzel, csempénként:

| Mi ez? | Oszlopok | Sor | Csempék |
|---|---|---|---|
| 1. platform az árok fölött | 53–55 | 1 | bal vég, közép, jobb vég |
| 2. platform | 58–59 | 2 | bal vég, jobb vég |
| 3. platform | 62–63 | 3 | bal vég, jobb vég |
| híd a szurdok fölött | 106–113 | -1 | bal vég, hat közép, jobb vég |

A három platform lépcsőt ad az árok fölött: a felszínük 2, 3 és 4 magasan van, a fennsíké 5. Köztük mindenhol 2 mező a rés, alattuk tüskék. A híd felszíne 0, egy szintben a két partjával.

A platformcsempék ugyanarra a `Ground` Tilemapre kerülnek, így a collider és a `Ground` layer nekik is megvan.

**Ami GameObject maradt.** Állítsd be a meglévő objektumok helyét, a többit húzd be a `Prefabs` mappából (a goblinokat az `Enemies`, a ládákat és a tüskéket a `Level` objektumra):

| Objektum | Position | Megjegyzés |
|---|---|---|
| `Player` | (5.5, 0) | |
| `Goblin_A` | (26, 0) | az első goblin, egyedül |
| `Goblin_B`, `Goblin_C` | (36, 1), (41.5, 1) | a tábor két őre |
| `SporeMushroom` | (96, 3.5) | a párkány tetején |
| `MushroomLedge` | (96, 3) | a **Size** 2 × 1 marad |
| `Crate_A` | (21.5, 0.5) | az első goblin előtt: itt lehet a tűzgolyót gyakorolni |
| `Crate_B`, `Crate_C` | (43.5, 1.5), (43.5, 2.5) | egymáson, a tábor végén |
| `Crate_D`, `Crate_E`, `Crate_F` | (76.5, 5.5), (90.5, 0.5), (124.5, 0.5) | |
| `Spikes_A` … `Spikes_H` | X: 53.75, 55.25, 56.75 … 64.25; Y: -1 | nyolc darab egymás mellett, 1.5 unitonként |

**A kamera határa és a pálya alja.** A 9.7. pont megígérte: ha átalakítod a pályát, a `CameraBounds` is változik.

4. `CameraBounds`: **Position** (70, 2), a Box Collider 2D **Size** értéke 140 × 22. A keret így X irányban 0-tól 140-ig, Y irányban -9-től 13-ig tart.
5. Jelöld ki a `FollowCamera` objektumot, és a **Cinemachine Confiner 2D** componentben kattints az **Invalidate Bounding Shape Cache** gombra, hogy a kamera az új keretet használja.
6. `KillZone`: **Position** (70, -11), **Size** 160 × 2.

| Érték | Miért? |
|---|---|
| a keret alja -9 | a legmélyebb járható hely a szurdok alja (-5): ott állva a kamera közepe -2.5-nél van, a kép alja -7-nél. A szakadékba zuhanó hőst a kamera még két mezőn át követi, aztán megáll. |
| a keret teteje 13 | a fennsíkon (5) állva a kép teteje 12-nél van; ugrás közben a kamera még emelkedik egy keveset |
| a talaj alja -10 | a kép alja soha nem megy -9 alá, tehát a talaj alját soha nem látjuk |
| a `KillZone` teteje -10 | a talaj aljánál kezdődik: a szurdok aljánál (-5) jóval lejjebb van, a szakadékba esőt viszont elkapja |

<p class="figure"><img class="shot" src="img/ch17-outline.jpg" alt="A teljes pálya a Scene nézetben, a talaj körül egyetlen narancssárga körvonal" width="747"></p>

A kész pálya a Scene nézetben, a `Ground` kijelölve: 1467 csempe, öt összefüggő alak. A vékony átlós vonalak a tömör alakok (*Polygons*) háromszögei.

Mentsd a jelenetet, és játszd végig a pályát. Fura lesz: a láda barna négyzet, a pálya kopár, és néhány dolog nem úgy működik, ahogy a próbapályán. Mindet sorra vesszük. Előbb azonban képek kellenek.

## 17.9 Új képek: kié, és mit szabad vele?

A pálya díszeihez és a ládához új képeket keresünk. A 2. fejezet óta mindig ugyanazt a két kérdést tesszük fel: **kié** a kép, és **mit enged** vele a szerzője? Eddig csak CC0 licencű csomagot használtunk. Most olyan fákat választunk, amelyek licence más, mert a saját játékodnál is találkozni fogsz vele.

| Licenc | Mit jelent? | Mi a dolgod? |
|---|---|---|
| **CC0** | a szerző lemondott a jogairól: bármire használható, megnevezés nélkül is | semmi sem kötelező; mi mégis felírjuk a forrást |
| **CC BY** | szabadon használható és módosítható, üzleti célra is, **ha megnevezed a szerzőt** | a szerző neve, a forrás, a licenc neve, és ha változtattál a képen, az is |
| nincs kiírva semmi | **minden jog fenntartva**: a kép a szerzőé, és semmit nem engedett meg | engedélyt kell kérni, vagy más képet keresni |

A **CC BY** (Creative Commons Attribution, magyarul: Nevezd meg!) feltétele a **megnevezés** (attribution). Ennek ott kell állnia, ahol a művet a közönség látja: a `CREDITS.md` a repóban kevés, mert a kész játékkal az nem megy együtt. A Cinderwood ezért a 21. fejezetben, a főmenüvel együtt **Credits** képernyőt kap. Addig a `CREDITS.md` vezeti a listát.

Vannak licencek, amelyeket a jegyzet kerül, és a saját játékodban is gondold meg őket: a **CC BY-SA** azt kéri, hogy amit belőle készítesz, azt ugyanilyen licenccel add tovább; a **CC BY-NC** nem engedi az üzleti felhasználást (egy pénzdíjas verseny vagy egy áruházba feltöltött játék már annak számíthat). A Unity Asset Store képei saját szerződés alá esnek: a játékodba beépítheted őket, de nyilvános repóba nem teheted fel.

> **Ha nincs kiírva licenc.** Az alapeset nem az, hogy „szabad”, hanem az, hogy **nem tudod**, és amíg nem tudod, addig nem szabad. Három dolgot tehetsz. Megnézed, nem tette-e közzé a szerző ugyanazt a művet máshol, licenccel. Keresel helyette másikat. Vagy **megkérdezed a szerzőt:** írsz neki egy rövid, udvarias levelet arról, ki vagy, mit készítesz, és mire használnád a művét. Ha engedélyt ad, a levelet **megőrzöd**, és a `CREDITS.md` fájlban (szakdolgozatnál, vizsgaremeknél a dokumentációban) hivatkozol rá. Ez a portfóliónál és a versenymunkánál különösen fontos: ott mások is megkérdezhetik, honnan van, ami a játékodban látszik. Volt már vizsgaprojekt, amely egy ismert társasjáték számítógépes változata volt: a készítője megírta a jogtulajdonosnak, mire készül, és megkapta az engedélyt.

<!-- pdf-page-break -->

A fejezet négy forrásból dolgozik:

| Mi ez? | Szerző | Honnan? | Licenc | Fájl |
|---|---|---|---|---|
| Wooded Crate (ép és törött láda) | GrumpyDiamond | opengameart.org/content/wooded-crate | CC0 | `WoodCrate.png` |
| Enviroment decorations (bokrok, fák, kövek, tábori holmi) | CDmir | opengameart.org/content/enviroment-decorations | CC0 | `tree1.png` |
| Sideview Trees Platformer, Tree Set #1 (négy lombos fa) | hernandack | opengameart.org/content/sideview-trees-platformer | **CC BY 3.0** | `tree-set.png`, `README.txt` |
| teleportkő, goblinkunyhó | saját rajz | a mintaprojekt `Assets/_Project/Sprites` mappája | saját munka | `TeleportStone.png`, `GoblinHut.png` |

A fák csomagjában `README.txt` áll: a szerző ebben írja le, mit enged. Ez a csomag „papírja”, a képpel együtt a projektbe másoljuk. A `CREDITS.md` új sorai:

```
| Wooded Crate | GrumpyDiamond | https://opengameart.org/content/wooded-crate | CC0 |
| Enviroment decorations | CDmir | https://opengameart.org/content/enviroment-decorations | CC0 |
| Sideview Trees Platformer (Tree Set #1), unmodified | hernandack | https://opengameart.org/content/sideview-trees-platformer | CC BY 3.0 |
| Teleport stone, goblin hut | own work | – | – |
```

A CC BY sorában ott áll, hogy a képet nem módosítottuk (*unmodified*). Ha átszínezted vagy átrajzoltad volna, azt kellene odaírnod. A saját rajzot is felírjuk: így a listából az is kiderül, amihez nem kellett engedély.

## 17.10 Díszítés

**Importálás.**

1. A Project ablakban az `Assets/ThirdParty` alatt hozz létre három mappát: `GrumpyDiamondWoodedCrate`, `CDmirEnvironmentDecorations`, `HernandackTreeSet`. Állj az elsőre, és **Assets > Import New Asset…**: tallózd ki a `WoodCrate.png` fájlt. Ugyanígy a másik kettőbe a `tree1.png`, illetve a `tree-set.png` és a `README.txt`. A két saját rajz az `Assets/_Project/Sprites` mappába kerül.
2. Mind az öt kép importbeállítása: **Filter Mode** Point (no filter), **Compression** None (2.2. pont). A többi:

| Kép | Pixels Per Unit | Sprite Mode | Szeletelés | Pivot |
|---|---|---|---|---|
| `WoodCrate` | 24 | Multiple | Grid By Cell Size, 24 × 24 | Center |
| `tree1` | 32 | Multiple | Automatic | Bottom |
| `tree-set` | 32 | Multiple | Automatic | Bottom |
| `TeleportStone`, `GoblinHut` | 32 | Single | – | Bottom |

A láda képe 24 képpont széles, és egy mezőt kell kitöltenie: ezért 24 a **Pixels Per Unit** értéke. A díszek **Pivot** értéke *Bottom*: így az objektum helye a kép **talpa**, és a fa magasságától függetlenül oda áll, ahová a Position Y mutat.

3. A `tree1` és a `tree-set` képnél a Sprite Editor **Slice** ablakában a **Type** *Automatic*, a **Pivot** *Bottom*, a **Method** *Delete Existing* (új lapok, senki nem használja még őket). Az *Automatic* az átlátszó részek mentén maga keresi meg a különálló rajzokat: ott jó, ahol a lap elemei nem egyforma méretűek.

<p class="figure"><img class="shot" src="img/ch17-deco-sheet.jpg" alt="A Sprite Editor a tree1 díszítőlappal: minden fa, bokor, kő és tábori tárgy körül külön téglalap" width="747"></p>

A `tree1` lap automatikus szeletelés után: harminc sprite, mindegyik a saját méretében.

**Ki van ki előtt?** A Sorting Layerek sorrendje a 2.4. pont óta: `Background`, `Midground`, `World`, `Characters`, `Effects`, `Foreground`. A talaj csempéi a `World` layeren vannak, a hős és az ellenségek a `Characters` layeren. A díszek két helyre kerülnek:

| Sorting Layer | Order in Layer | Mi kerül ide? |
|---|---|---|
| `Midground` | 0 | a hős **mögötti** fák és facsemeték |
| `Midground` | 1 | teleportkő, kunyhó |
| `Midground` | 2 | fű, gomba, virág, kisebb kövek |
| `Midground` | 3 | a tábor holmija: koponyás karó, cserzőkeret, tűzrakó hely, szárítóállvány, csontok |
| `Foreground` | 0 | a hős **előtti** fák |
| `Foreground` | 1 | bokrok |

Az előtér adja a mélységet: a hős befut egy fa mögé, a goblin eltűnik egy bokorban. Bánj vele takarékosan, mert az előtér el is takarja, amit látni kellene: a táborban, ahol két goblinnal kell egyszerre megküzdeni, és a tüskés árok fölött, ahol pontosan kell ugrani, nincs előtéri fa.

4. **GameObject > Create Empty**, a neve `Decor`, a helye (0, 0, 0). Minden dísz az ő gyereke lesz.
<!-- pdf-page-break -->

5. Húzd a sprite-okat a Project ablakból a `Decor` objektumra, és állítsd be a helyüket, a Sorting Layert és az Order in Layer értékét. A nagyobb elemek helye (X; az Y egyelőre a felszín magassága):

| Objektum | Sprite | X | Felszín | Réteg |
|---|---|---|---|---|
| `TeleportStone` | `TeleportStone` | 4 | 0 | Midground 1 |
| `GoblinHut` | `GoblinHut` | 38.6 | 1 | Midground 1 |
| `Tree_A`, `Tree_C`, `Tree_F`, `Tree_H` | `tree-set_1`, `_0`, `_0`, `_2` | 10.5, 30, 71.5, 88 | 0, 0, 5, 0 | Foreground 0 |
| `Tree_K` | `tree1_0` | 121 | 0 | Foreground 0 |
| `Tree_D`, `Tree_J` | `tree-set_2`, `_3` | 34.5, 107.5 | 1, -4 | Midground 0 |
| `Tree_E` | `tree1_0` | 49.5 | 1 | Midground 0 |
| `Tree_B`, `Tree_G`, `Tree_I`, `Tree_L` (fenyők) | `tree1_2` | 19, 77, 103.5, 135.5 | 0, 5, 0, 2 | Midground 0 |
| `Sapling_A`, `Sapling_B` | `tree1_1` | 20.4, 79.2 | 0, 5 | Midground 0 |
| `Bush_A` … `Bush_L` | a `tree1` lap bokrai | 12, 23.6, 29, 48.8, 66.3, 73.5, 87, 99, 110.9, 119.5, 127, 131.5 | a hely szerint | Foreground 1 |
| `SkullPole_A`, `SkullPole_B` | `tree1_14` | 32.5, 44.5 | 1 | Midground 3 |

A fű, a gombák, a virágok és a kövek helye nincs megkötve: szórd el őket a pályán ízlés szerint (`Midground`, 2). A mintaprojektben a `Decor` alatt 105 objektum van.

**A karó nézzen a játékos felé.** A koponyás karó a tábor két szélén áll, és figyelmeztet: innen a goblinok földje következik. A képen a koponya jobbra néz, a játékos viszont balról érkezik. A Sprite Renderer **Flip** sorában pipáld be az **X** négyzetet mindkét karón: a kép tükröződik, a hely és a méret nem változik. (Ugyanez a pipa, amelyet a 6. fejezet óta a hős scriptje állít kódból, `flipX` néven, valahányszor a hős megfordul.)

**Lebegő fák, kilógó csizmák.** Indítsd el a játékot, és állj a hőssel egy bokor mögé. A csizmája kilátszik a bokor alól. Nézd meg a fenyők tövét: mintha a fű fölött lebegnének.

<p class="figure"><img class="shot" src="img/ch17-bush.jpg" alt="A hős egy előtéri bokor mögött áll a játékban, a csizmáját a bokor alja eltakarja" width="560"></p>

Így kell kinéznie: a bokor a hős előtt van, és a talpáig takarja.

Az ok két régi döntés találkozása. A 4.6. pontban a hőst 2 képponttal (0,0625 unittal) a talaj teteje **alá** állítottuk, hogy a lába a fűszálak közé lépjen. A díszek talpa viszont pontosan a talaj tetején áll, és a rajzok legalsó képpontsora keskeny: egy bokor alul csak néhány képpont széles. Ami a hős lábából a bokor alja alá és mellé esik, az kilátszik.

A megoldás: a díszeket is a fűbe ültetjük, 4 képponttal (0,125 unittal) a felszín alá. A talaj felső sora eltakarja a `Midground` díszek alját, az előtérben álló fák és bokrok pedig a fű **előtt** érnek le a földig.

6. A Hierarchy keresőmezőjébe írd be: `Bush_`. Kattints az első találatra, aztán **Shift** + kattintás az utolsóra: mind a tizenkettő ki van jelölve.
7. Az Inspectorban a **Position** **Y** mezőjébe írd be: `-=0.125`, és nyomj **Enter**t. Töröld a keresést a mező végén lévő **×** gombbal.

**Mi volt ez?** Az Inspector számmezői számolni is tudnak. A `-=0.125` azt jelenti: vonj le ennyit **mindegyik** kijelölt objektum saját értékéből. A 0 magasan álló bokor -0.125-re kerül, a fennsíkon álló 5-ről 4.875-re. Ugyanígy működik a `+=`, a `*=` és a `/=`, és egy sima mezőbe műveletet is írhatsz (`5.5+0.75`).

8. Ugyanígy süllyeszd le a lombos fákat és a csemetéket (`Tree_A`, `C`, `D`, `E`, `F`, `H`, `J`, `K`, `Sapling_A`, `Sapling_B`): `-=0.125`.

**A fenyők.** A `tree1` lap fenyője alig négy unit magas, és az alsó ágai a hős térdénél kezdődnek: inkább karácsonyfa, mint erdei fenyő.

9. Jelöld ki a négy fenyőt (`Tree_B`, `Tree_G`, `Tree_I`, `Tree_L`), és a **Scale** legyen (4, 4, 1). A **Position** **Y** mezőbe: `-=0.25`.

A négyszeres fenyő alsó ágai a hős feje fölött kezdődnek, a törzse mögött el lehet futni. A süllyesztés itt kétszer akkora, mert a nagyítás a rajz képpontjait is megnégyszerezte: a keskeny alsó sorok így vastagabbak.

> **A nagyítás ára.** A négyszeresre nagyított fenyő egy képpontja négyszer akkora, mint a hősé vagy a talajé. Pixel art játékban ez **stílushiba**: a szem észreveszi, ha a képen kétféle méretű képpont van. Itt azért fér bele, mert a fenyők a háttérben állnak, a hős mögött. A tiszta megoldás az, ha a fát eleve ekkorának rajzolják. Ha a saját játékodban egy kép túl kicsi, előbb keress vagy rajzolj nagyobbat, és csak utána nyúlj a Scale-hez.

<p class="figure"><img class="shot" src="img/ch17-start.jpg" alt="A pálya eleje a játékban: teleportkő, a hős, lombos fa az előtérben, bokor" width="747"></p>

A pálya eleje: a hős a teleportkő mellett jelenik meg.

## 17.11 A láda képe, és a láda, amelyik összetörik

A `Crate` a 8. fejezet óta barna négyzet, és amikor az életereje elfogy, nyom nélkül eltűnik. Most képet kap, és törés után a roncsai a földön maradnak.

**A kép.**

1. Nyisd meg a `Crate` prefabot. A Sprite Renderer **Sprite** mezőjébe húzd be a `WoodCrate_0` sprite-ot, a **Color** legyen fehér (a barna szín a négyzetet színezte, a képet elsötétítené).

Ennyi: a pálya mind a hat ládája megváltozott. Ezért volt érdemes a 8. fejezetben prefabot készíteni belőle.

**A terv.** Amikor a láda életereje elfogy:

- a képe a törött ládára vált (`WoodCrate_1`);
- nem állja többé az utat: át lehet sétálni rajta;
- ha egy másik láda állt rajta, az leesik a földre;
- ha ő maga nem a földön áll (hanem egy másik ládán), akkor nem marad utána roncs: egyszerűen eltűnik. A levegőben lógó roncs rosszabb, mint a semmi.

Ehhez a láda eddigi viselkedésén két dolgot kell változtatni. A `Health` ne törölje a ládát, amikor meghal: ezt mostantól egy saját script dönti el. És a láda kapjon **Rigidbody 2D** componentet: aminek le kell tudnia esni, annak teste kell legyen.

2. A `Health` componentben vedd ki a **Destroy On Death** pipát.
3. **Add Component > Rigidbody 2D**, és állítsd be:

| Mező | Érték | Miért? |
|---|---|---|
| **Body Type** | Dynamic | hat rá a gravitáció |
| **Mass** | 10 | nehéz: a goblin ne tologassa |
| **Gravity Scale** | 3 | ugyanannyi, mint a hősé: ugyanúgy essen |
| **Constraints > Freeze Position** | X | oldalra senki ne tudja eltolni |
| **Constraints > Freeze Rotation** | Z | ne boruljon fel |

4. Hozz létre a `Scripts` mappában egy `BreakOnDeath` nevű scriptet:

```csharp
using UnityEngine;

[RequireComponent(typeof(Health))]
[RequireComponent(typeof(Rigidbody2D))]
public class BreakOnDeath : MonoBehaviour
{
    [SerializeField] private Sprite _brokenSprite;
    [SerializeField] private LayerMask _groundLayer;

    private Health _health;
    private SpriteRenderer _spriteRenderer;
    private Rigidbody2D _body;

    private void Awake()
    {
        _health = GetComponent<Health>();
        _spriteRenderer = GetComponent<SpriteRenderer>();
        _body = GetComponent<Rigidbody2D>();
    }

    private void OnEnable()
    {
        _health.Died += Health_Died;
    }

    private void OnDisable()
    {
        _health.Died -= Health_Died;
    }

    private void Health_Died()
    {
        if (!_body.IsTouchingLayers(_groundLayer))
        {
            Destroy(gameObject);
            return;
        }

        _spriteRenderer.sprite = _brokenSprite;
        _body.simulated = false;
    }
}
```

5. Tedd a scriptet a `Crate` prefabra. A **Broken Sprite** mezőbe húzd a `WoodCrate_1` sprite-ot, a **Ground Layer** listában pipáld be a `Ground` sort.

<!-- pdf-page-break -->

**Mit csinál?** A szerkezet ismerős: a `HealthSounds` (16.8. pont) ugyanígy iratkozik fel a `Health` **`Died`** eseményére. A `Health` most sem tud arról, hogy a láda összetörik: annyit mond, „meghaltam”, és aki kíváncsi rá, az teszi a dolgát. A hang ezért magától megmaradt: a `HealthSounds` ugyanarra az eseményre figyel.

| Sor | Jelentése |
|---|---|
| `_body.IsTouchingLayers(_groundLayer)` | a test valamelyik collidere éppen hozzáér-e egy olyan colliderhez, amely a megadott layerek egyikén van |
| `Destroy(gameObject); return;` | ha nem ér a talajhoz, eltűnik, és a metódus itt véget ér (korai kilépés, 10.3. pont) |
| `_spriteRenderer.sprite = _brokenSprite;` | képcsere: a Sprite Renderer bármikor kaphat másik sprite-ot |
| `_body.simulated = false;` | a test kiszáll a fizikából: megáll, és a colliderei sem érnek többé semmihez |

A **`simulated`** az Inspectorban a Rigidbody 2D **Simulated** pipája. Ha kiveszed, a Unity ki is írja, mi történt: *The body has now been taken out of the simulation along with any attached colliders, joints or effectors.*

> **A hiba, amelyet érdemes elkövetni.** Az első változatban nem a testet, hanem a collidert kapcsoltuk ki: `GetComponent<Collider2D>().enabled = false;`. Logikusnak tűnik: ne lehessen nekimenni. A törött láda azonban abban a pillanatban **átzuhant a talajon**, és eltűnt a pálya alatt. A test ugyanis dinamikus maradt, a gravitáció húzta, a collider nélkül pedig semmi nem tartotta meg. Ha egy tárgynak teste van, a fizikából a **testet** kell kivenni, nem a collidert.

**A láda a fűben.** A díszeket 0,125 unittal a felszín alá ültettük. A láda mellettük most magasabban áll, mintha a fű tetejére tették volna. Őt viszont nem lehet egyszerűen lejjebb húzni: teste van, a collidere megáll a talajon, és visszatolja. A collidert kell kisebbre venni, hogy a kép alja túllógjon rajta.

6. A `Crate` prefab **Box Collider 2D** componentjében az **Offset** legyen (0, 0.0625), a **Size** (1, 0.875).

A collider teteje a helyén maradt, az alja 0,125-tel feljebb került: a láda ennyivel mélyebbre ül. A kép alsó négy képpontsora most a talaj csempéi **mögé** kerülne, mert a láda és a talaj is a `World` layeren van, 0-s sorszámmal, és egyforma érték mellett a sorrend nincs eldöntve (2.4. pont).

7. A Sprite Renderer **Order in Layer** értéke legyen `1`. Lépj ki a prefabból.
8. A jelenetben jelöld ki a hat ládát (a Hierarchy keresőjébe: `Crate_`), és a **Position** **Y** mezőbe: `-=0.125`. A `Crate_C` a másik láda tetején áll, a láda pedig most 0,875 magas: az ő Y értéke legyen `2.25`.

<p class="figure"><img class="shot" src="img/ch17-crate-inspector.png" alt="A Crate Inspectora két részletben: balra a Sprite Renderer WoodCrate_0 képpel és Order in Layer 1 értékkel, alatta a Box Collider 2D Offset és Size mezője, jobbra a Health Sounds, a Break On Death és a Rigidbody 2D" width="747"></p>

A `Crate` prefab. ① az új kép ② a talaj előtt rajzolódik ki ③ a kisebb collider ④ **Break On Death** a törött képpel és a `Ground` layerrel ⑤ a test: nehéz, és csak függőlegesen mozdul

Play. Két tűzgolyó, és a láda összetörik: a roncsain át lehet sétálni, a következő tűzgolyó pedig átrepül rajtuk.

<p class="figure"><img class="shot" src="img/ch17-crate-pair.jpg" alt="Két kép a játékból ugyanarról a helyről: balra az ép láda a fenyő mellett, jobbra ugyanott a láda roncsai" width="747"></p>

Az első láda épen és törötten.

A táborban a két egymáson álló ládán mindkét eset kipróbálható. Ha az **alsót** töröd össze, roncs lesz belőle, a felső pedig leesik a földre: az alsó teste kiszállt a fizikából, nincs, ami megtartsa. Ha a **felsőt** töröd össze előbb, nyom nélkül eltűnik: ládán állt, nem a talajon.

<p class="figure"><img class="shot" src="img/ch17-stack-pair.jpg" alt="Két kép a goblintáborból: balra két láda egymáson a koponyás karó mellett, jobbra az alsó láda roncsai, mellettük a földre esett felső láda" width="747"></p>

A tábor ládái. Az alsó összetört, a felső leesett a helyére.

## 17.12 Három hiba, amelyet a pálya hozott elő

Az új pályán kiderül, ami a próbapályán nem látszott. Ez nem balszerencse, hanem a munka rendes része: minden új pálya **teszt** is. A három hiba közül kettő régi, a harmadikat a második javítása okozta.

### A tűzgolyó elrepül a láda fölött

Állj az első láda elé, és lőj. A tűzgolyó átsuhan a láda fölött.

A 12.9. pontban a tűzgolyó indulási helyét a varázslás mozdulatához igazítottuk: a **Cast Offset** Y értéke 1.3 lett. A láda teteje 1 unit magasan volt. A golyó alja azóta 0,04 unittal a láda teteje **fölött** repül el. A 12. fejezet óta így van, csak nem vettük észre: azóta mindig a goblinra lőttünk, a ládára soha.

1. Nyisd meg a `Player` prefabot, és a **Player Caster** component **Cast Offset** értékében az Y legyen `1.1`.

<p class="figure"><img class="shot" src="img/ch17-bolt-pair.jpg" alt="Két kép a játékból: balra a tűzgolyó a láda fölött repül, jobbra a láda felső sarkánál lobban el" width="747"></p>

Balra a régi érték: a golyó a láda fölött. Jobbra az új: találat.

> **Amit megváltoztatsz, azt próbáld is ki.** A 12. fejezetben egy szám változott, és vele együtt minden, ami a tűzgolyó magasságától függ. A változtatás után csak azt próbáltuk ki, amiért változtattunk (a mozdulatot), azt nem, amit elronthatott (a ládát). Ha egy értékhez nyúlsz, kérdezd meg: ki használja még? A mintaprojekt `v0.12` – `v0.16` címkéiben a hiba benne maradt: a kiadott állapotot utólag nem írjuk át.

### A goblinok egymásnak feszülnek

Menj be a táborba, és figyeld a két goblint. Amikor találkoznak, nem fordulnak meg: egymásnak feszülnek, és tolják egymást. A ládának ugyanígy nekimennek, és helyben járnak előtte.

A 13.5. pontban a goblin három érzékelője (`IsBlocked`) a **Ground Layer** mezőben megadott layereken keres: talajt a lába alatt, talajt maga előtt, falat maga előtt. A mezőben eddig csak a `Ground` állt. A másik goblin az `Enemy`, a láda a `Default` layeren van: a goblin „nem látja” őket. A próbapályán egy goblin volt, és a láda nem állt az útjában.

2. Nyisd meg a `Goblin` prefabot. A **Goblin** component **Ground Layer** listájában a `Ground` mellé pipáld be a `Default` és az `Enemy` sort is. A lista minden kattintás után bezárul: kétszer kell újra kinyitnod. A mezőben a végén ez áll: *Default, Ground, Enemy*.

<p class="figure"><img class="shot" src="img/ch17-goblin-mask.png" alt="A Goblin prefab Inspectora: a Ground Layer mezőben Default, Ground, Enemy áll" width="400"></p>

① a mező neve már nem egészen pontos: mostantól ez az, amit a goblin **akadálynak** tekint

Play: a két goblin egymáshoz érve megfordul, és a láda előtt is.

### A goblin, amelyik már nem támad

Állj a goblin elé. Észrevesz, megtorpan, lendületet vesz, és aztán … sétál tovább. A javítás előtt még rohamozott.

Ez a hibakeresés legfontosabb kérdése: **mi változott?** Egyetlen dolog: a maszkba bekerült az `Enemy` layer. Ki van az `Enemy` layeren? A másik goblin, a gomba, és **maga a goblin is**.

A falat figyelő kis kör a goblin közepétől 0,5 unittal előrébb van, a sugara 0,1: a széle tehát 0,4-nél kezdődik. A goblin kapszulája a közepétől 0,35-ig ér. A kettő között 0,05 a hely: kevés, de elég. Akkor mi ér bele a körbe?

A válasz az **Interpolate** (4.5. pont). A goblin Rigidbody 2D-je a fizikai lépések között simítja a mozgást: a `transform.position`, vagyis a kép helye, egy fizikai lépésnyit **késik** a test valódi helyéhez képest. Járőrözve a goblin sebessége 2: egy lépés (0,02 másodperc) alatt 0,04 unitot tesz meg. Rohamozva a sebessége 5: ez 0,1 unit.

| Mozgás | A test előrébb jár | A kapszula széle a `transform.position` előtt | A kör széle | Beleér? |
|---|---|---|---|---|
| járőr (2 unit/s) | 0,04 | 0,35 + 0,04 = 0,39 | 0,40 | nem, egy századon múlik |
| roham (5 unit/s) | 0,10 | 0,35 + 0,10 = 0,45 | 0,40 | **igen** |

A roham első képkockájában a goblin a saját testét látja falnak, és a `UpdateCharge` visszaküldi járőrözni. Járőrözés közben a hiba egy századnyi unittal éppen nem jön elő: ezért működött a megfordulás, amikor az előző javítást kipróbáltuk.

A javítás egyetlen sor az `IsBlocked` metódus elején. A kiindulópont ne a kép helye legyen, hanem a testé:

```csharp
    private bool IsBlocked(float direction)
    {
        // A test valódi helyéből számolunk, nem a transform.position értékéből. Az Interpolate miatt
        // a kirajzolt hely gyors mozgásnál lemarad a collider mögött, és a falat figyelő pont
        // a goblin saját colliderébe lógna (a maszkban az Enemy layer is benne van).
        Vector2 position = _body.position;
```

A metódus többi sora nem változik. Play: a goblin megint rohamoz, és a társánál meg a ládánál továbbra is megfordul.

| Érték | Mit ad meg? | Mikor használd? |
|---|---|---|
| `transform.position` | ahol az objektum a képen **látszik** | rajzoláshoz, kamerához, effektek helyéhez |
| `_body.position` | ahol a test a fizikában **van** | minden fizikai kérdéshez: `OverlapCircle`, `Raycast`, távolság két test között |

> **A tanulság kettős.** Egy: a javítás is változtatás, azt is végig kell próbálni. Az előző pont után megnéztük, megfordulnak-e a goblinok, de azt nem, hogy támadnak-e még. Kettő: a hiba nem ott volt, ahol kerestük volna. A maszk bővítése helyes volt; egy régi, eddig ártalmatlan pontatlanságot hozott felszínre. Az ilyen hibát az találja meg, aki nem azt kérdezi, „mi a rossz?”, hanem azt, hogy „mi változott, és kire hat még?”.

## 17.13 A háttér a kész pályán

A 9.6. pontban a háttérrétegek függőlegesen **teljesen** a kamerával mentek, mert a képek egyetlen képernyőnyi magasak, és nem akartuk, hogy kilátsszon fölöttük a semmi. A próbapályán ez elég volt. A kész pálya 10 mezőnyi szintkülönbséget jár be, és itt már látszik az ára: akár a szurdok alján állsz, akár a fennsíkon, a távoli fák ugyanott vannak a képen. A háttér nem érzékelteti, hogy **feljebb** jutottál.

Ez minden pályánál így megy: a parallaxist a próbapályán csak nagyjából állítjuk be, és amikor a pálya elkészül, újra elővesszük.

**Maradjon le függőlegesen is.** A `ParallaxLayer` script két új mezőt kap, és a `LateUpdate` egy sora megváltozik:

```csharp
    [SerializeField, Range(0f, 1f)] private float _verticalFollow = 1f;
    [SerializeField] private float _restHeight = 0f;
```

```csharp
        // Függőlegesen nincs ismétlődés: a réteg a nyugalmi magasságtól mért emelkedésnek
        // csak a Vertical Follow szerinti részét teszi meg.
        float height = _restHeight + (cameraPosition.y - _restHeight) * _verticalFollow;

        transform.position = new Vector3(
            _startPosition.x + followed + wrap,
            _startPosition.y + height,
            _startPosition.z);
```

A régi sorban `_startPosition.y + cameraPosition.y` állt. Az új képletben két szám dolgozik:

- **`_restHeight`** (nyugalmi magasság): az a kameramagasság, amelynél a réteg pontosan a kép közepén áll.
- **`_verticalFollow`**: ha a kamera ettől a magasságtól eltávolodik, a réteg az útnak csak ekkora részét teszi meg. Az 1 a régi viselkedés (teljesen követi), a 0 azt jelentené, hogy a háttér a világban áll, mint a talaj.

1. Mentsd a scriptet. A Hierarchyben jelöld ki a `Background` mind a hat gyerekét, és az Inspectorban a **Vertical Follow** legyen `0.85`, a **Rest Height** `2.5`.

**Miért 2.5?** A kamera a hős talpa fölött 2,5 unittal néz (**Target Offset**, 9.5. pont). Amikor a hős a fő talajszinten áll (0), a kamera magassága éppen 2.5: a pálya nagy részén tehát a háttér pontosan ott van, ahová a rajzolója szánta.

**Miért 0.85?** Számoljuk ki, mennyit marad le a réteg a kamerától a pálya nevezetes pontjain:

| Hol áll a hős? | A kamera magassága | A réteg lemaradása |
|---|---|---|
| a fő talajszinten (0) | 2.5 | 0 |
| a fennsíkon (5) | 7.5 | 0,75: a háttér ennyivel **lejjebb** látszik |
| a kamera felső határán | 8.5 | 0,9 |
| a szurdok alján (-5) | -2.5 | 0,75: a háttér ennyivel **feljebb** látszik |
| a kamera alsó határán | -4.5 | 1,05 |

A fennsíkon a távoli fák háromnegyed mezővel lejjebb csúsznak: ennyi már érződik, és a rétegek rajza még nem esik szét. Kisebb értéknél a lemaradás nagyobb lenne, és a kép felső vagy alsó harmada üresen maradna.

**A kilátszó sáv.** A lemaradásnak ára van: a rétegek 9 unit magasak, pontosan egy képernyőnyi. Ha a réteg 0,9 unittal lejjebb áll a kameránál, a kép **tetején** 0,9 unit magas sávban nincs háttér; a szurdokban a kép **alján** hiányzik 1,05. A sávot két egyszínű téglalap takarja: az egyik a háttér tetejének a színét folytatja felfelé, a másik az aljáét lefelé.

2. A Hierarchyben kattints jobb gombbal a `Woods1` rétegre: **2D Object > Sprites > Square**. A neve legyen `TopFill`.
3. **Position** (0, 6.5, 0), **Scale** (48, 4, 1). Sprite Renderer: **Sorting Layer** `Background`, **Order in Layer** `4`.
4. A **Color** mezőre kattintva nyílik a színválasztó. A pipetta ikonnal kattints a Game nézetben a háttér legfelső, sötét sávjára: a téglalap felveszi a színét.
5. Ugyanígy a `Bushes` réteg alá: `BottomFill`, **Position** (0, -6.5, 0), **Scale** (48, 4, 1), `Background`, **Order in Layer** `5`, a színe a bokrok rétegének alsó, kékeszöld színe.

A 6.5 úgy jön ki, hogy a réteg fele 4,5, a téglalap fele 2: a kitöltés pontosan a réteg szélénél kezdődik. Azért gyereke egy rétegnek, hogy vele együtt mozogjon. Mindegy, melyiknek: függőlegesen mind a hat ugyanúgy mozog.

<p class="figure"><img class="shot" src="img/ch17-parallax-inspector.png" alt="A Woods1 réteg Inspectora: Parallax Layer component, Follow Factor 0.45, Tile Width 16, Vertical Follow 0.85, Rest Height 2.5" width="400"></p>

① a két új mező

Play. Menj fel a fennsíkra, aztán ereszkedj le a szurdokba, és közben figyeld a távoli fákat.

<p class="figure"><img class="shot" src="img/ch17-heights.jpg" alt="Két kép a játékból: balra a hős a fennsíkon, a háttér fái lejjebb látszanak, jobbra a szurdok alján a híd alatt, a háttér fái feljebb" width="747"></p>

Balra a fennsík, jobbra a szurdok a híd alatt. A háttér a két helyen másfél mezővel máshol áll a képen, és sehol nem látszik ki mögüle a semmi.

## 17.14 Rendrakás a második mérföldkőnél

A terv (GDD, 13.2. pont) szerint a második mérföldkő neve *Combat*: közelharc, két ellenség, HUD, hang, és az első pálya Tilemapből. Ez most megvan. Ugyanaz a lista következik, mint a 10.6. pontban.

**1. A játék jelenetei.** **File > Build Profiles > Scene List:** továbbra is egyetlen sor, a `_Project/Scenes/Level01`.

**2. Ami már nem kell.** A `Prefabs` mappa `Ground` prefabja a régi talaj volt: a Sprite Rendererében *Missing (Sprite)* áll a 17.3. pont óta, és a pályán a Tilemap váltotta ki. Kattints rá jobb gombbal: **Find References In Scene**. A lista üres, és a `Sandbox` jelenet sem használja. Töröld a Project ablakban.

A `Platform` prefab marad, pedig nincs belőle példány: a `PlatformStone` az ő változata. A 84 Tile assetből kilencet használunk, a többi is marad: együtt sem érnek el néhány kilobájtot, és a következő pályához kelleni fognak.

**3. Üres Console.** Játszd végig a pályát az elejétől a portáldombig, és közben próbálj ki mindent, ami ebben a fejezetben változott:

- a gödörből ki lehet ugrani, a szakadékba esve a pálya újraindul;
- az első láda két tűzgolyóra összetörik, a roncsain át lehet menni;
- az első goblin észrevesz, rohamoz, megsebez;
- a táborban a két goblin megfordul egymásnál és a ládáknál, és mindkettő támad;
- az egymáson álló ládák közül az alsót összetörve a felső leesik;
- a tüskés árok három platformján fel lehet jutni a fennsíkra;
- a gomba lő a párkányról, tűzgolyóval elérhető;
- a hídról le lehet jutni a szurdokba, és ki is lehet jönni belőle;
- a háttér sehol nem hagy üres sávot.

A végén a Console legyen üres.

**4. Visszaállítási próba.** A commit után klónozd a repót egy másik mappába, és nyisd meg. Megvan mind a 84 Tile asset, a paletta, a három új képmappa? A `Level01` megnyitásakor ott a pálya?

## 17.15 Mérföldkő: indul a saját projekt

Az első mérföldkőnél (10.7. pont) egyetlen oldalt írtál a saját játékodról. Azóta megépítettél egy harcrendszert, két ellenséget, egy felületet, a hangokat és egy teljes pályát: mostanra tudod, mi mennyi munka. Itt az ideje, hogy a saját játékod ne csak terv legyen.

1. Vedd elő a `docs/gdd.md` fájlodat, és olvasd újra az egyoldalas tervet. Ami azóta megváltozott benned, azt írd át: a terv élő dokumentum.
2. Töltsd ki a sablon következő pontjait: **3. Player**, **4. Enemies**, **5. Hazards and level elements**, **6. Level design** (a saját szabályaiddal és az első pályád vázlatával), **7. Controls**, **13. Production** (terjedelem, mérföldkövek, kockázatok) és **14. Asset list**. Az asset-listában minden sor mellett álljon ott a forrás és a licenc (17.9. pont).
3. Rajzold meg az első pályádat úgy, ahogy a 17.1. pontban láttad: kockás papíron vagy táblázatkezelőben, ütemekre bontva. Minden ütem mellé írd oda, mit tanít.
4. Hozd létre a saját Unity-projektedet és a repóját a 0. és az 1. fejezet szerint. Az első commit a terv legyen.
5. Mutasd meg a tervet és a pályarajzot az oktatódnak, mielőtt festeni kezdesz.

Innentől két projekted van. A jegyzet a Cinderwoodon halad tovább, és amit egy fejezetben megtanulsz, azt a sajátodban alkalmazod: nem másolva, hanem a saját terved szerint.

> **Tanács a pályához:** az első saját pályád legyen rövidebb, mint szeretnéd. Három ütem, amely működik, többet ér hétnél, amely félkész. A Cinderwood első pályája 140 mező, és az építése, a díszítése meg a hibák kijavítása ezt az egész fejezetet kitöltötte.

## 17.16 A teljes kép és a commit

| Objektum, asset | Component, tartalom | Szerep |
|---|---|---|
| `Grid` | **Grid** (Cell Size 1 × 1) | a rács |
| `Ground` | **Tilemap**, **Tilemap Renderer** (`World`), **Tilemap Collider 2D** (Merge), **Rigidbody 2D** (Static), **Composite Collider 2D** (Polygons); Layer: `Ground` | a talaj, a lebegő platformok és a híd: 1467 csempe, egyetlen collider |
| `Woods` paletta, 84 Tile | `_Project/Tiles` | amiből festünk |
| `WoodsGround` | **Rule Tile**, öt szabály | a talaj csempéje: a szomszédai alapján választ képet |
| `Decor` | 105 Sprite Renderer a `Midground` és a `Foreground` layeren | fák, bokrok, kunyhó, teleportkő, tábor |
| `Enemies` | három goblin, egy gomba | |
| `Crate` prefab | új kép, **Rigidbody 2D**, **Break On Death**, kisebb collider, Order in Layer 1 | összetörik: roncs marad, vagy eltűnik |
| `Goblin` prefab | **Ground Layer**: Default, Ground, Enemy | megfordul a társánál és a ládánál |
| `Player` prefab | **Cast Offset** Y 1.1 | a tűzgolyó eltalálja a ládát |
| `Background` rétegei | **Vertical Follow** 0.85, **Rest Height** 2.5; `TopFill`, `BottomFill` | a háttér függőlegesen is lemarad |

<!-- pdf-page-break -->

| Új eszköz | Mire jó? |
|---|---|
| **Tile Palette**, **Box Fill** | csempék festése a rácsra |
| **Rule Tile** | a csempe képe a szomszédoktól függ: a sarkokat és a széleket nem kell kézzel festeni |
| **Composite Collider 2D** | sok kis colliderből egyetlen alak |
| **Slice > Method: Safe** | új sprite-ok a lapra úgy, hogy a régiek megmaradnak |
| `-=0.125` a számmezőben | több kijelölt objektum értékének eltolása egyszerre |
| **Flip X** | egy kép tükrözése a Scale átírása nélkül |
| `_body.simulated = false` | a test és a colliderei kiszállnak a fizikából |
| `_body.IsTouchingLayers(maszk)` | hozzáér-e a test egy adott layer collideréhez |
| `_body.position` | a test valódi helye (a `transform.position` a kirajzolt hely) |

A kész scriptek megnézhetők a mintaprojektben: az új [`BreakOnDeath.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.17/Assets/_Project/Scripts/BreakOnDeath.cs), valamint a módosított [`Goblin.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.17/Assets/_Project/Scripts/Goblin.cs) és [`ParallaxLayer.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.17/Assets/_Project/Scripts/ParallaxLayer.cs).

A fejezet scriptjei a mintaprojektben magyarázó megjegyzésekkel és `[Tooltip]` szövegekkel szerepelnek.

**A prefabok.** Négy prefab módosult (`Crate`, `Goblin`, `Player`, `Platform`), egy megszűnt (`Ground`). Ha valamelyiket a jelenetbeli példányon szerkesztetted, az **Overrides** listából alkalmazd a prefabra (**Apply All**), különben a pálya többi ládája és goblinja a régi marad.

Nézz rá a Console-ra, mentsd a jelenetet, és commitolj:

```
git add .
git commit -m "Chapter 17: tilemap level, decoration, breakable crates, vertical parallax"
git push
```

A commitban a törölt `Ground` prefab is szerepel, és benne van a `CREDITS.md` négy új sora.

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti értéket.

1. **Varratok.** A `Ground` objektumon kapcsold ki a **Composite Collider 2D** componentet, a **Tilemap Collider 2D** **Composite Operation** értéke legyen *None*. Nézd meg a Scene nézetben a zöld vonalakat, aztán fuss végig a hőssel a hosszú, sík szakaszokon néhányszor. Megakadt valahol? Akár igen, akár nem: miért nem bízhatsz egy olyan hibában, amely „nálam nem jött elő”?
2. **Outlines.** A **Geometry Type** legyen *Outlines*. Play közben jelöld ki a `Player` objektumot, és írd át a **Position** Y értékét `-5`-re: a hős a talaj belsejébe kerül. Mi történik vele? Próbáld ki ugyanezt *Polygons* értékkel. Melyik a biztonságosabb, és miért?
3. **Mi lesz a keskeny oszloppal?** Fess a `WoodsGround` csempével egyetlen csempe széles, három csempe magas oszlopot. Melyik képet kapta a teteje, és melyiket az oldala? Miért? (Nézd végig a szabályokat sorban.) A csempelapon nincs olyan kép, amely mindkét oldalán szél lenne: mit tehet ilyenkor a pályatervező?
4. **Új szabály.** A talaj alja most föld (`_75`). Adj a `WoodsGround` Rule Tile-hoz egy hatodik szabályt: ha **alatta** nincs talaj, a csempelap alsó szélcsempéjét kapja. Fess egy lebegő szigetet, és nézd meg. Hová kell tenni a szabályt a listában, hogy a sarkok is jók legyenek?
5. **Második lap.** A `Grid` alatt hozz létre egy második Tilemapet (jobb gomb a `Grid` objektumon: **2D Object > Tilemap > Rectangular**), a neve `Details`, a Sorting Layere `Midground`. A Tile Palette **Active Tilemap** listájában válts rá, és fess rá néhány csempét a talaj mögé. Kell rá collider? Mire lenne jó egy `Foreground` lap?
6. **A hős a zuhanás végén.** Ess bele a szakadékba (45–47. mező), és figyeld a kép alját: látszik-e még a hős, amikor meghal? Számold ki: a kép alja -9-nél áll meg, a `KillZone` teteje -10-nél van, a hős 1,7 unit magas. Hová tennéd a `KillZone` objektumot, hogy a hős előbb tűnjön el a képről, és csak utána haljon meg? Mit kell hozzá még átírni? (10.2. pont.)
7. **Fent a felső láda.** A táborban törd össze előbb a **felső** ládát. Honnan éred el? Mi marad utána? Írd át ideiglenesen a `BreakOnDeath` scriptet úgy, hogy a felső láda is roncsot hagyjon, és nézd meg, mi történik, amikor utána az alsót is összetöröd.
8. **A hiba, amelyet érdemes elkövetni.** A `Health_Died` metódus utolsó sorát cseréld ki erre: `GetComponent<Collider2D>().enabled = false;`. Törd össze az első ládát, és közben figyeld a Scene nézetben. Hová lett? Mikor tűnik el végleg, és mi törli? (Gondolj a pálya aljára.)
9. **Saját díszlet.** Építs a 86–105. mezők közé egy kis tisztást a `tree1` lap elemeiből: legalább egy előtéri és egy háttérben álló fa, bokrok, kövek, virágok. Fuss át rajta a hőssel: sehol nem lóg ki a csizmája, és sehol nem takarja el egy fa a gombát, amelyik rád lő?
10. **Nehezebb: mennyit érzek a magasságból?** Állítsd a hat réteg **Vertical Follow** értékét `1`-re, `0.85`-re, `0.7`-re, majd `0.5`-re, és mindegyikkel menj fel a fennsíkra és le a szurdokba. Melyiknél kezd kilógni a kitöltő téglalap színe a rajz alól? Számold ki a 17.13. pont képletével, mekkora lemaradást bír el a 4 unit magas kitöltés, és mekkora **Vertical Follow** tartozik hozzá.

<!-- pdf-page-break -->

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | A csempelapon megvan a 84 új sprite (`Tilesheet - WOODS_0` … `_83`) és a `Woods_PlatformStone`; a `Woods_Ground` és a `Woods_Platform` nincs meg. |
| ☐ | A `_Project/Tiles` mappában ott a `Woods` paletta, a 84 Tile asset és a `WoodsGround` Rule Tile. |
| ☐ | A `WoodsGround` öt szabálya a 17.6. pont sorrendjében áll: két sarok, tető, két szél. |
| ☐ | A Hierarchyben van `Grid`, alatta `Ground`: Layer `Ground`, Sorting Layer `World`. |
| ☐ | A `Ground` objektumon Tilemap Collider 2D (Composite Operation: Merge), Rigidbody 2D (Static) és Composite Collider 2D (Polygons) van. |
| ☐ | A régi `Ground_A` … `Ground_D` és `Platform_A` … `Platform_C` objektum nincs a jelenetben; a `Platform_D` neve `MushroomLedge`. |
| ☐ | A talaj a 17.8. pont táblázata szerint áll; a három platform és a híd a platformcsempékből készült. |
| ☐ | A `CameraBounds` (70, 2), 140 × 22; a `KillZone` (70, -11), 160 × 2. |
| ☐ | A három új képmappa az `Assets/ThirdParty` alatt van, a fák mellett ott a `README.txt`; a `CREDITS.md` négy új sort kapott, a CC BY licenc ki van írva. |
| ☐ | El tudod mondani, mi a különbség a CC0 és a CC BY között, és mit teszel, ha egy képen nincs licenc. |
| ☐ | A díszek a `Decor` objektum gyerekei; a bokrok a `Foreground`, a fenyők a `Midground` layeren vannak. |
| ☐ | A bokrok és a lombos fák 0,125-tel, a négyszeres fenyők 0,25-tel a felszín alatt állnak; a hős csizmája nem látszik ki a bokor alól. |
| ☐ | A két koponyás karón be van pipálva a **Flip X**. |
| ☐ | A `Crate` prefab: `WoodCrate_0` kép, Order in Layer 1, collider Offset (0, 0.0625) és Size (1, 0.875), Destroy On Death üres, Break On Death kitöltve, Rigidbody 2D (Mass 10, Gravity Scale 3, Freeze Position X, Freeze Rotation Z). |
| ☐ | A láda két tűzgolyóra összetörik, a roncsain át lehet sétálni; az alsó láda törésekor a felső leesik. |
| ☐ | A `Player` prefab **Cast Offset** Y értéke 1.1. |
| ☐ | A `Goblin` prefab **Ground Layer** mezőjében *Default, Ground, Enemy* áll; az `IsBlocked` a `_body.position` értékéből számol. |
| ☐ | A goblinok megfordulnak egymásnál és a ládánál, **és** rohamoznak, ha meglátják a hőst. |
| ☐ | A hat háttérréteg **Vertical Follow** értéke 0.85, a **Rest Height** 2.5; a `TopFill` és a `BottomFill` a helyén van. |
| ☐ | A fennsíkon és a szurdokban sem látszik üres sáv a háttér fölött vagy alatt. |
| ☐ | A `Ground` prefab nincs a `Prefabs` mappában. |
| ☐ | A Console üres: nincs benne se hiba, se figyelmeztetés. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A Tile Palette közepe üres | még nincs paletta, vagy nem a `Woods` van kiválasztva | 17.4. pont; a paletták listájában válaszd a `Woods` sort |
| Festéskor semmi nem jelenik meg a Scene nézetben | nincs **Active Tilemap**, vagy nem a **Paint** eszköz az aktív | a Tile Palette tetején válaszd a `Ground` sort és az ecsetet |
| A csempék megjelennek, de a háttér mögött | a Tilemap Renderer a `Default` sorting layeren maradt | **Sorting Layer:** `World` |
| A csempék között vékony rések villognak | a csempelap **Filter Mode** vagy **Compression** értéke nem a 2.2. pont szerinti | Point (no filter), None |
| A csempe nagyobb vagy kisebb a cellánál | a csempelap **Pixels Per Unit** értéke nem 32 | állítsd 32-re, **Apply** |
| A hős átesik a csempéken | nincs Tilemap Collider 2D a `Ground` objektumon | 17.7. pont |
| A hős áll a csempéken, de nem tud ugrani | a `Ground` objektum Layere nem `Ground` | 17.5. pont, 3. lépés |
| Play indításakor a talaj lezuhan | a Composite Collider 2D-vel érkezett Rigidbody 2D **Dynamic** maradt | **Body Type:** Static |
| A Composite Collider 2D-nek nincs körvonala | a Tilemap Collider 2D **Composite Operation** értéke *None* | állítsd *Merge* értékre |
| A Rule Tile mindenhol a földet rajzolja | a szabályokhoz nincs sprite húzva, vagy a rácsokban zöld nyíl áll piros X helyett | 17.6. pont: a piros X a **második** kattintás |
| A talaj sarkain füves tető áll sarok helyett | a tető szabálya a sarkoké előtt áll a listában | húzd a két sarok szabályát a lista elejére |
| A `WoodsGround` nincs a palettán | nem húztad rá | húzd a Project ablakból a paletta egy üres cellájára |
| *Missing (Sprite)* egy prefabon vagy objektumon | a sprite-ot törölted a lapról (17.3. pont) | húzz be másik sprite-ot, vagy töröld az objektumot |
| A `Platform` prefab egy mező széles | a sprite cseréje visszaállította a **Size** értékét | **Size:** 4 × 1 |
| A kamera a régi pálya végénél megáll | a Confiner a régi keretet használja | `FollowCamera`: **Invalidate Bounding Shape Cache** |
| A hős a szurdok alján meghal | a `KillZone` a régi helyén maradt | **Position** (70, -11) |
| A díszek a talaj előtt vannak, pedig mögé szántad őket | a Sprite Renderer a `Default` vagy a `World` layeren van | **Sorting Layer:** `Midground` |
| A `-=0.125` beírása után a mezőben 0 áll, vagy semmi nem változik | a mező nem volt szerkeszthető, amikor gépelni kezdtél | kattints a mezőbe, jelöld ki a tartalmát, és úgy írd be |
| A láda képe sötétbarna | a Sprite Renderer **Color** értéke a régi barna maradt | állítsd fehérre |
| A láda a levegőben áll, vagy belesüllyed a talajba | az **Offset** vagy a **Size** nem a 17.11. pont szerinti | Offset (0, 0.0625), Size (1, 0.875) |
| A láda alját eltakarja a fű | az **Order in Layer** 0 maradt | legyen 1 |
| A törött láda eltűnik, pedig a földön állt | a **Ground Layer** mező a **Break On Death** componentben üres (*Nothing*) | pipáld be a `Ground` sort |
| A törött láda átesik a talajon | a script a collidert kapcsolja ki, nem a testet | `_body.simulated = false;` |
| A láda törés után is ott van épen, és nem lehet átmenni rajta | a **Broken Sprite** mező üres, vagy a script nincs a prefabon | 17.11. pont, 5. lépés |
| A láda összetörik, aztán azonnal eltűnik | a `Health` **Destroy On Death** pipája bent maradt | vedd ki |
| A goblin eltolja a ládát | a láda Rigidbody 2D-jén nincs **Freeze Position X** | pipáld be |
| A goblin észrevesz, de nem rohamoz | az `IsBlocked` a `transform.position` értékéből számol, és a maszkban benne van az `Enemy` | 17.12. pont: `_body.position` |
| A goblinok egymásnak feszülnek | a **Ground Layer** mezőből hiányzik az `Enemy` | *Default, Ground, Enemy* |
| A háttér fölött vagy alatt egyszínű, de rossz színű sáv látszik | a kitöltő téglalap színe nem a rajz széléé | vedd fel újra a pipettával |
| A háttér fölött a kamera háttérszíne látszik | a `TopFill` nem egy réteg gyereke, vagy a helye nem (0, 6.5) | 17.13. pont |
| A Console megtelik piros sorokkal: *Map index out of range*, `InputActionState`, `NullReferenceException` | a szerkesztő Play mód **közben** fordította újra a scripteket (mentettél egy scriptet, vagy törlődött egy fájl), és az Input System állapota megsérült | zárd be és nyisd meg újra a szerkesztőt; scriptet ne ments Play közben |
| Fordítás után egy piros sor: `NullReferenceException … UnityEditor.Graphs.Edge.WakeUp` | a szerkesztő saját hibája, ha fordításkor az Animator ablak nyitva van; nem a te kódod | **Clear**; ha zavar, fordítás előtt válts másik fülre |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.17` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.17).

---

# 18. fejezet: Képességek

A hős két dolgot tud: üt a botjával, és tűzgolyót lő. Mindkettő korlátlanul megy, és a játékos egy idő után rájön, hogy a tűzgolyó biztonságosabb: megáll a pálya szélén, és lő, amíg van mire. Ebben a fejezetben a képességek **árat** kapnak. A tűzgolyó manába kerül, a mana pedig lassabban töltődik, mint ahogy fogy. Megérkezik a harmadik képesség, a parázsrobbanás (Ember Burst), amelyhez töltetet kell gyűjteni, töltetet pedig csak az kap, aki harcol. A HUD-ra manacsík, töltetjelző és képességsáv kerül, hogy a játékos lássa, mije van, és mire kell várnia. A kódban közben rendet rakunk: az, hogy egy képesség mibe kerül és milyen sűrűn használható, mostantól egyetlen scriptben áll, nem háromban szétszórva.

**Új fogalmak:** erőforrás (resource), mana, töltet (charge), visszatöltődés (regeneration), a `Try…` minta (`TrySpend`, `TryUse`), időbélyeg a visszaszámláló helyett (`Time.time`), számított tulajdonság (`get` blokk), a `&&` rövidzára (short-circuit), `GetComponentInParent`, gyerekobjektum mint adathordozó, az Animator állapotának lekérdezése (`GetCurrentAnimatorStateInfo`, `IsInTransition`), interaction (*Hold*), `Random.value`, esély (drop chance), `GameObject.FindWithTag`, területi sebzés (area of effect), képességsáv (ability bar), *Radial 360* kitöltés, `Time.unscaledDeltaTime`, `Mathf.Sin`, `RectTransform.anchoredPosition`, Audio Source **Pitch**, hangolás (tuning), hangolótábla (tuning sheet).

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.17` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.17). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.17 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 18.1 Mit kér a terv?

A Cinderwood terve (GDD) a 3.2. pontjában három **erőforrást** (resource) ad a hősnek, a 3.3. pontjában három képességet:

| Erőforrás | Mekkora? | Hogyan szerezhető? | Mire megy el? |
|---|---|---|---|
| *Health* (élet) | nagyjából öt találatot bír ki | gyógyital, checkpoint | az ellenségek és a csapdák sebzése |
| *Mana* | öt tűzgolyóra elég; magától körülbelül tíz másodperc alatt telik meg | magától töltődik, manaital | tűzgolyó |
| *Embers* (töltetek) | legfeljebb három | a legyőzött ellenségek nagyjából fele ad egyet | parázsrobbanás |

| Képesség | Akció | Mivel fizet a játékos? | Ütem | Hatás |
|---|---|---|---|---|
| *Staff Strike* (botütés) | Attack | semmivel | másodpercenként körülbelül két ütés | rövid ív a hős előtt |
| *Firebolt* (tűzgolyó) | Cast | manával | kicsit lassabb a botnál | egyenes lövedék, nagyobbat sebez a botnál |
| *Ember Burst* (parázsrobbanás) | Burst | egy töltettel | minden használat után érezhető szünet | nagy sebzés a hős körül mindenkinek, és ellöki őket |

A táblázat alatt a terv azt is leírja, **miért** ilyen a három képesség:

- A botütés mindig megy, de veszélybe sodor: oda kell állni az ellenség elé.
- A tűzgolyó biztonságos, viszont a mana gyorsabban fogy, mint ahogy visszatér: körülbelül hat lövés egymás után, aztán várni kell, vagy bottal folytatni.
- A parázsrobbanás a „pánikgomb”. Ki kell érdemelni: harcolni kell érte.

Ez a három mondat fontosabb a számoknál. A játékos előtt mindig ott a kérdés: *most melyiket használjam?* Ha az egyik képesség minden helyzetben a legjobb, a másik kettő fölösleges. Az ár arra való, hogy a döntésnek tétje legyen.

A képességeknek háromféle ára van, és a fejezet mindhármat megépíti:

| Ár | Hogyan működik? | Kinél? |
|---|---|---|
| **idő** | használat után várni kell (cooldown) | mindhárom képességnél |
| **magától töltődő erőforrás** | elfogy, de ha kivársz, visszajön | mana |
| **gyűjtött erőforrás** | csak akkor van, ha megszerezted | töltet |

**Hol vannak a számok?** A terv törzse szándékosan a játékos szavaival beszél („öt tűzgolyóra elég”), a pontos értékeket pedig a végén, az **A függelékben** gyűjti össze: ez a **hangolótábla** (tuning sheet). A mi sorai:

| A terv sora (A.2, A.3) | Érték |
|---|---|
| *Mana*, max | 50 |
| *Mana*, visszatöltődés | 5 másodpercenként |
| *Embers*, max | 3 |
| *Embers*, esély egy legyőzött ellenség után | 50% |
| *Staff Strike* | ingyenes; cooldown 0,4 s |
| *Firebolt* | 10 mana; cooldown 0,5 s |
| *Ember Burst* | 1 töltet; cooldown 1,0 s; 5 sebzés 2,5 unit sugarú körben |

A táblában minden szám mellett **(T)** áll: *tunable*, vagyis hangolható. Ezek kiinduló értékek, amelyeket a játék kipróbálása után át fogunk írni; a 18.11. pontban meg is tesszük. A törzs és a függelék szétválasztásának ez az értelme: ha a tűzgolyó ára 10-ről 12-re változik, a terv szövegéhez nem kell nyúlni, mert az „öt tűzgolyóra elég” mondat a szándékot írja le, nem a számot.

> **A terv változott.** A Cinderwood terve ezzel a fejezettel a 0.7-es változatra lépett: a számok a szövegből a függelékbe kerültek, a grafika és a hang leírása külön részt kapott, a végére pedig bekerült a piac és a kiadás fejezete. A mintaprojekt `docs` mappájában az új változat van. A 10. fejezetben kitöltött saját terved pontszámai nem változtak, a sablon új változata a jegyzet repójában van.

**Mi van már meg ebből?** A két cooldown: a `PlayerCaster` és a `PlayerMelee` scriptben egy-egy `_cooldown` mező és egy visszaszámláló (8. és 12. fejezet). A harmadik képességnél ugyanezt harmadszor is le kellene írni, és ott lenne mellette a mana meg a töltet vizsgálata is. Mielőtt bármi új készül, ezt a közös részt kiemeljük.

## 18.2 A mana

A mana ugyanolyan szerepű script, mint a `Health`: **számon tart egy értéket, és szól, ha megváltozott**. Nem tudja, ki költi el, és azt sem, hol látszik.

Hozd létre a `Scripts` mappában a `Mana` scriptet:

```csharp
using System;
using UnityEngine;

public class Mana : MonoBehaviour
{
    [SerializeField] private int _maxMana = 50;
    [SerializeField] private float _regenPerSecond = 5f;

    private float _currentMana;

    public event Action ManaChanged;

    public float CurrentMana => _currentMana;
    public int MaxMana => _maxMana;

    private void Awake()
    {
        _currentMana = _maxMana;
    }

    private void Update()
    {
        if (_currentMana >= _maxMana)
        {
            return;
        }

        _currentMana = Mathf.Min(_currentMana + _regenPerSecond * Time.deltaTime, _maxMana);
        OnManaChanged();
    }

    public bool TrySpend(int amount)
    {
        if (_currentMana < amount)
        {
            return false;
        }

        _currentMana -= amount;
        OnManaChanged();
        return true;
    }

    private void OnManaChanged()
    {
        ManaChanged?.Invoke();
    }
}
```

- **A `_currentMana` tört szám (`float`), pedig az ára egész.** A visszatöltődés képkockánként történik: másodpercenként 5 mana hatvan képkockára elosztva képkockánként nagyjából 0,08. Ha a mana egész szám lenne, ezt a nyolc századot nem tudná eltárolni. (A fordító szólna is: a `Mathf.Min` tört eredménye `int` mezőbe csak `(int)` átalakítással fér be, az pedig minden képkockában levágná a törtrészt, és a mana soha nem nőne.) A maximum és az ár maradhat egész: azokat ember írja be.
- **A visszatöltődés (regeneration) képlete** a mozgásé a 6. fejezetből: *sebesség × eltelt idő*. Másodpercenként 5 mana, szorozva a képkocka hosszával.
- **`Mathf.Min(…, _maxMana)`**: a két szám közül a kisebbet adja vissza, így a mana nem nő a maximum fölé. A `Health` a `Mathf.Max` hívással ugyanígy védi a nullát.
- **Az `Update` elején a korai kilépés** (early return): ha a mana teli van, nincs mit számolni, és az esemény sem szól fölöslegesen.
- **Az esemény töltődés közben képkockánként szól.** A 15. fejezetben azt mondtuk: ne kérdezzünk képkockánként olyat, ami ritkán változik. Ez nem mond ellent annak: itt az érték **tényleg** képkockánként változik, amíg töltődik, és amint megtelt, az esemény elhallgat.

> **A `Try…` minta.** A `TrySpend` nem egyszerűen levon: **megpróbál** levonni, és visszaadja, sikerült-e. A hívónak így nem kell előbb megkérdeznie, van-e elég mana, aztán külön levonnia (két lépés, amelyek közé hiba csúszhat): egyetlen hívás dönt és cselekszik. A mintát ismered: a `TryGetComponent` is megpróbál valamit, és `bool` értékkel felel. A C# könyvtáraiban a `Try` előtag mindig ezt jelenti: *nem dob hibát, ha nem megy, hanem hamisat ad vissza*.

Tedd a hősre:

1. A Project ablakban kattints duplán a `Player` prefabra (prefab szerkesztő mód).
2. **Add Component > Mana.** A két mező a tervé: **Max Mana** `50`, **Regen Per Second** `5`.

A mana megvan, de még senki nem költi, és nem is látszik. Először az lesz meg, aki költi.

## 18.3 Az Ability: ár és ütem egy helyen

Mit kell tudni egy képességről ahhoz, hogy eldöntsük, használható-e most?

- mennyi a **cooldownja**, és letelt-e;
- mennyi **manába** kerül, és van-e annyi;
- hány **töltetbe** kerül, és van-e annyi.

Ez mindhárom képességnél ugyanaz a három kérdés, csak a számok mások. Azt viszont, hogy a képesség **mit csinál** (üt, lő, robban), mindegyiknél más kód végzi. A közös részt ezért külön scriptbe tesszük, `Ability` néven, a különbözőt pedig ott hagyjuk, ahol van. A `PlayerCaster` ezután nem azt kérdezi: „letelt-e a visszaszámlálóm?”, hanem azt: „használhatom a képességemet?”

Hozd létre az `Ability` scriptet:

```csharp
using System;
using UnityEngine;

public class Ability : MonoBehaviour
{
    [SerializeField] private float _cooldown = 0.5f;
    [SerializeField] private int _manaCost = 0;
    [SerializeField] private int _emberCost = 0;

    private Mana _mana;
    private Embers _embers;
    private float _readyTime;

    public event Action Denied;

    public bool IsOnCooldown => Time.time < _readyTime;

    public float CooldownFraction
    {
        get
        {
            if (_cooldown <= 0f)
            {
                return 0f;
            }

            return Mathf.Clamp01((_readyTime - Time.time) / _cooldown);
        }
    }

    public bool CanAfford
    {
        get
        {
            if (_manaCost > 0 && (_mana == null || _mana.CurrentMana < _manaCost))
            {
                return false;
            }

            if (_emberCost > 0 && (_embers == null || _embers.CurrentEmbers < _emberCost))
            {
                return false;
            }

            return true;
        }
    }

    private void Awake()
    {
        _mana = GetComponentInParent<Mana>();
        _embers = GetComponentInParent<Embers>();
    }

    public bool TryUse()
    {
        if (IsOnCooldown)
        {
            return false;
        }

        if (!CanAfford)
        {
            OnDenied();
            return false;
        }

        if (_manaCost > 0)
        {
            _mana.TrySpend(_manaCost);
        }

        if (_emberCost > 0)
        {
            _embers.TrySpend(_emberCost);
        }

        _readyTime = Time.time + _cooldown;
        return true;
    }

    private void OnDenied()
    {
        Denied?.Invoke();
    }
}
```

A script hivatkozik az `Embers` típusra, amely még nem létezik, ezért a Console egyelőre hibát jelez (*The type or namespace name 'Embers' could not be found*). Hozd létre most az `Embers` scriptet is, hogy a projekt leforduljon; a tartalmát a 18.5. pontban beszéljük meg:

```csharp
using System;
using UnityEngine;

public class Embers : MonoBehaviour
{
    [SerializeField] private int _maxEmbers = 3;
    [SerializeField] private int _startEmbers = 0;

    private int _currentEmbers;

    public event Action EmbersChanged;

    public int CurrentEmbers => _currentEmbers;
    public int MaxEmbers => _maxEmbers;

    private void Awake()
    {
        _currentEmbers = Mathf.Min(_startEmbers, _maxEmbers);
    }

    public void Add(int amount)
    {
        int newValue = Mathf.Min(_currentEmbers + amount, _maxEmbers);

        if (newValue == _currentEmbers)
        {
            return;
        }

        _currentEmbers = newValue;
        OnEmbersChanged();
    }

    public bool TrySpend(int amount)
    {
        if (_currentEmbers < amount)
        {
            return false;
        }

        _currentEmbers -= amount;
        OnEmbersChanged();
        return true;
    }

    private void OnEmbersChanged()
    {
        EmbersChanged?.Invoke();
    }
}
```

Vissza az `Ability` scripthez; négy új dolog van benne.

**Időbélyeg a visszaszámláló helyett.** A 8. fejezet cooldownja visszaszámláló volt: egy szám, amelyből minden képkockában levontuk az eltelt időt. Az `Ability` mást csinál: használatkor **felírja, mikor lesz újra kész** (`_readyTime`), utána pedig csak összehasonlít. A `Time.time` a játék órája: a játék indulása óta eltelt másodpercek száma. Ha most 12,3 másodpercnél járunk, és a cooldown 0,5, akkor a `_readyTime` 12,8 lesz, és a képesség addig „várakozik”, amíg az óra ennél kevesebbet mutat.

| | Visszaszámláló | Időbélyeg |
|---|---|---|
| Mit tárol? | mennyi van **hátra** | **mikor** telik le |
| Mit kell tenni képkockánként? | levonni az eltelt időt (`Update` kell) | semmit |
| Hogyan kérdezed meg, letelt-e? | `timer <= 0f` | `Time.time >= readyTime` |

Az `Ability` scriptnek így nincs `Update` metódusa: ha senki nem kérdezi, semmit nem csinál. A `Time.time` a szünetben megáll (a 13. fejezet óta a szünet a `Time.timeScale` nullázása), a cooldown tehát szünet alatt nem telik.

**Számított tulajdonság.** Eddig a tulajdonságaink egy mezőt adtak vissza (`public int MaxMana => _maxMana;`). A `CooldownFraction` és a `CanAfford` nem tárol semmit: minden lekérdezéskor **kiszámolja** az értékét. Ha a számítás több sor, a `=>` helyett `get` blokkot írunk, és `return` adja vissza az eredményt; kívülről ugyanúgy olvasható, mint egy mező. A `CooldownFraction` a hátralévő idő **aránya**: közvetlenül a használat után `1`, félidőben `0.5`, a végén `0`. A `Mathf.Clamp01` 0 és 1 közé szorítja, hogy a letelt cooldown ne adjon negatív számot. Ezt az arányt fogja kirajzolni a képességsáv, ugyanúgy, ahogy az életcsík a `fillAmount` számát.

**`GetComponentInParent`.** A `GetComponent` azon a GameObjecten keres, amelyiken a script van. A `GetComponentInParent` ott kezdi, aztán **fölfelé** megy a szülőkön, amíg talál. Az `Ability` a hős egy gyerekobjektumán fog ülni (mindjárt kiderül, miért), a `Mana` és az `Embers` pedig a hősön: ez a hívás találja meg őket. Ha nincs ilyen component (egy képességnek, amely nem kerül manába, nem is kell), a mező `null` marad; a `CanAfford` ezért vizsgálja a `null` értéket is.

**A `Denied` esemény** akkor szól, amikor a játékos megnyomta a gombot, de nem tudta megfizetni a képességet. Az `Ability` nem tudja, mi történjen ilyenkor: a 18.10. pontban a képességsáv ikonja iratkozik fel rá. Figyeld meg, hogy cooldown közben az esemény **nem** szól: aki gyorsan nyomkodja a gombot, annak ne csipogjon a játék minden második nyomásra. A várakozást az ikon úgyis mutatja majd.

### Három képesség, három gyerekobjektum

Hová kerüljön a három `Ability`? Mehetne mind a hős GameObjectjére: egy objektumon több egyforma component is lehet. Az Inspectorban azonban három egyforma **Ability** blokk állna egymás alatt, és amikor a `PlayerCaster` mezőjébe be kell húzni „a tűzgolyóét”, semmi nem mondaná meg, melyik az. Ezért mindegyik saját, **névvel ellátott gyerekobjektumot** kap. Ezeken az objektumokon nincs kép, nincs collider: csak adatot hordoznak, és a nevük mondja meg, mik.

A `Player` prefab szerkesztő módjában:

1. Jobb gomb a `Player` objektumon: **Create Empty**. A neve legyen `StaffStrikeAbility`. **Add Component > Ability.**
2. Ugyanígy még kettő: `FireboltAbility` és `EmberBurstAbility`.
3. Az értékek a hangolótáblából:

| Objektum | Cooldown | Mana Cost | Ember Cost |
|---|---|---|---|
| `StaffStrikeAbility` | `0.4` | `0` | `0` |
| `FireboltAbility` | `0.5` | `10` | `0` |
| `EmberBurstAbility` | `1` | `0` | `1` |

<p class="figure"><img class="shot" src="img/ch18-ability-children.jpg" alt="A Hierarchyben a Player alatt három gyerek: StaffStrikeAbility, FireboltAbility, EmberBurstAbility; a FireboltAbility kijelölve, az Inspectorban Transform és Ability: Cooldown 0.5, Mana Cost 10, Ember Cost 0" width="747"></p>

① a három képesség a `Player` gyereke · ② a kijelölt `FireboltAbility` · ③ az ára és az üteme: ezeket a számokat fogjuk hangolni

### A két régi script átírása

Nyisd meg a `PlayerCaster` scriptet. Három helyen változik.

A `_cooldown` mező helyére:

```csharp
    [SerializeField] private Ability _ability;
```

A `_cooldownTimer` mezőt töröld. Az `Update` metódus pedig ennyi lesz:

```csharp
    private void Update()
    {
        if (_castAction.WasPressedThisFrame() && _ability.TryUse())
        {
            _animator.SetTrigger("Cast");
        }
    }
```

A levonás, a visszaszámláló indítása és a vizsgálata eltűnt: mindet a `TryUse` végzi. A `PlayerMelee` scriptben ugyanez a három változás: a `_cooldown` helyett `_ability` mező, a `_cooldownTimer` törlése, az `Update` feltételében pedig:

```csharp
        if (_attackAction.WasPressedThisFrame() && _ability.TryUse())
        {
            _animator.SetTrigger("Attack");
        }
```

> **A `&&` sorrendje itt számít.** A `&&` (és) **rövidre zár** (short-circuit): ha a bal oldala hamis, a jobb oldalát **meg sem nézi**, hiszen az eredmény már biztosan hamis. Ezen múlik a kód helyessége. A `TryUse` nem ártatlan kérdés: ha sikerül, manát von le. Ha a két feltétel fordítva állna (`_ability.TryUse() && _castAction.WasPressedThisFrame()`), a `TryUse` **minden képkockában** lefutna, akár nyomja a játékos a gombot, akár nem, és a mana fél másodpercenként magától fogyna. Szabály: ami csak kérdez, az álljon elöl; ami változtat is, az hátul.

Mentsd a scripteket, és kösd be a prefab szerkesztő módban a `Player` objektumon:

1. A **Player Caster** componenten megjelent az **Ability** mező (a **Cooldown** eltűnt): húzd rá a Hierarchyből a `FireboltAbility` objektumot.
2. A **Player Melee** **Ability** mezőjébe a `StaffStrikeAbility` objektumot.
3. Lépj ki a prefab szerkesztő módból (a Hierarchy tetején a **<** nyíl).

Play. Lőj folyamatosan (**K**): hat tűzgolyó megy el, a hetedik gombnyomásra nem történik semmi. Várj két másodpercet: megint megy egy. A számolás:

| Lövés | Idő (s) | Mana előtte | Mana utána |
|---|---|---|---|
| 1. | 0,0 | 50 | 40 |
| 2. | 0,5 | 42,5 | 32,5 |
| 3. | 1,0 | 35 | 25 |
| 4. | 1,5 | 27,5 | 17,5 |
| 5. | 2,0 | 20 | 10 |
| 6. | 2,5 | 12,5 | 2,5 |
| 7. | 3,0 | 5 | nincs elég |

Két lövés között fél másodperc telik el, ez alatt 2,5 mana jön vissza: a lövés ára így valójában 7,5. Pontosan az történik, amit a terv kért („körülbelül hat lövés egymás után”), és a szám nem a tervben volt előre kitalálva, hanem a három értékből (50, 10, 5) **következik**. Ha bármelyiket átírod, ez a szám is megváltozik.

> **Mikor fizet a játékos?** A gombnyomáskor, nem akkor, amikor a tűzgolyó megszületik. A kettő között ott a varázslás mozdulata (három képkocka, 12. fejezet), és ha a hőst közben találat éri, a mozdulat megszakad: a tűzgolyó elvész, a mana is. Ez **szabály**, nem hiba, és a terv 3.3. pontja ki is mondja: aki az ellenség orra előtt varázsol, kockáztat. Az ilyen döntést érdemes leírni, különben az első játékos, aki belefut, hibának fogja jelenteni.

A játékos viszont ebből most semmit nem lát: a tűzgolyó egyszer csak nem jön. Ez rossz játék. Amiből gazdálkodni kell, annak látszania kell.

## 18.4 A manacsík

A manacsík az életcsík testvére: ugyanaz a három elem, más színnel, más számmal. Nem építjük újra.

1. A Hierarchyben nyisd le a `HUD` objektumot, jelöld ki a `HealthBar` objektumot, és másold le (**Ctrl+D**). A másolat neve legyen `ManaBar`.
2. A `ManaBar` Rect Transformja: **Pos Y** `-90`, **Height** `30`. (Az életcsík -40-től -80-ig tart; tíz képpont hézag, és a manacsík kicsit alacsonyabb: az élet a fontosabb.)
3. A `ManaBar` **Health Bar** componentjét távolítsd el (a component jobb felső sarkában a ⋮ menü: **Remove Component**). Ez a script `Health` típust vár, a manához nem jó.
4. A `ManaBar` alatti `Label` szövege legyen `MP`.
5. A `ManaBar` alatti `Background/Fill` **Color** értéke: `4080F2` (kék).

A script az életcsíké, a szükséges változtatásokkal. Hozd létre a `ManaBar` scriptet:

```csharp
using UnityEngine;
using UnityEngine.UI;

public class ManaBar : MonoBehaviour
{
    [SerializeField] private Mana _mana;
    [SerializeField] private Image _fill;

    private void OnEnable()
    {
        _mana.ManaChanged += Mana_ManaChanged;
    }

    private void OnDisable()
    {
        _mana.ManaChanged -= Mana_ManaChanged;
    }

    private void Start()
    {
        Refresh();
    }

    private void Mana_ManaChanged()
    {
        Refresh();
    }

    private void Refresh()
    {
        _fill.fillAmount = _mana.CurrentMana / _mana.MaxMana;
    }
}
```

Egy különbség van: az osztás előtt nincs `(float)`. A `CurrentMana` már tört szám, és ha az osztás egyik oldala tört, az eredmény is az.

6. A `ManaBar` objektumon: **Add Component > Mana Bar**. **Mana:** húzd rá a Hierarchyből a `Player` objektumot. **Fill:** a `ManaBar` alatti `Fill` objektumot. (Vigyázz: a Hierarchyben most két `Fill` van. A manacsíké az, amelyik a `ManaBar` alatt áll.)

<p class="figure"><img class="shot" src="img/ch18-mana-bar.jpg" alt="A Game nézet bal felső sarka: HP felirat teli piros csíkkal, alatta MP felirat kék csíkkal, amely a hosszának körülbelül négyötödéig van kitöltve" width="560"></p>

Play, és lőj: a kék csík lövésenként az ötödével rövidül, és közben folyamatosan kúszik vissza.

### Kifizetett, de meg nem született tűzgolyó

Most, hogy a mana látszik, próbálj ki valamit. Play, és nyomd **felváltva, gyorsan** a **J** és a **K** billentyűt, néhány másodpercig. Figyeld a kék csíkot és a tűzgolyókat.

A csík fogy, de nem minden fogyáshoz tartozik tűzgolyó. Egy mérés a mintaprojektből: nyolc J–K pár, a gombnyomások között valamivel több mint negyed másodperc. Az eredmény: **hét** varázslat ára ment el, és **három** tűzgolyó született.

Az ok a 12. fejezetben keresendő. A `SetTrigger("Cast")` nem indít el semmit: beállít egy jelzőt, amelyet az Animator akkor használ fel, amikor az `Actions` réteg az `Empty` állapotból tovább tud lépni. Ha a hős éppen üt, a jelző **vár**. Közben a tűzgolyó cooldownja (fél másodperc) letelik, a következő **K** újra fizet, és újra beállítja a jelzőt, amely már be volt állítva. Két kifizetés, egy jelző, egy tűzgolyó.

Ez a hiba a 12. fejezet óta ott volt a projektben. Azért nem vette észre senki, mert nem került semmibe: az elveszett gombnyomásnak nem volt ára. Most minden elveszett varázslat 10 mana. Ugyanaz történt, mint a 17. fejezetben az új pályával: **egy új rendszer régi hibát tesz láthatóvá.**

A javítás egy szabály: *amíg a hős egy mozdulat közepén van, nem kezdhet újat.* Hogy éppen mozdulat közepén van-e, azt az Animator tudja. Mindkét scriptbe (`PlayerCaster`, `PlayerMelee`) kerüljön be ez a metódus:

```csharp
    private bool IsFree()
    {
        return _animator.GetCurrentAnimatorStateInfo(1).IsName("Empty") && !_animator.IsInTransition(1);
    }
```

A `PlayerCaster` feltétele pedig:

```csharp
        if (_castAction.WasPressedThisFrame() && IsFree() && _ability.TryUse())
```

A `PlayerMelee` scriptben ugyanígy, az `_attackAction` után.

- **`GetCurrentAnimatorStateInfo(1)`** megmondja, melyik állapotban van az Animator megadott rétege. A rétegek sorszáma nullától indul: a `Base Layer` a 0., az `Actions` az 1.
- **`IsName("Empty")`** igaz, ha ez az állapot az `Empty`: a hős nem üt, nem varázsol, és nem most kapott találatot.
- **`IsInTransition(1)`** igaz, amíg a réteg éppen átmenetben van két állapot között. Ilyenkor a „jelenlegi” állapot még a régi, de a hős már úton van a következőbe: ez sem szabad pillanat.
- **A sorrend megint számít.** Az `IsFree()` csak kérdez, ezért a `TryUse()` elé kerül: ha a hős nem szabad, a mana hozzá sem ér a kérdéshez.

Ismételd meg a próbát: ahány fogyás, annyi tűzgolyó (a mintaprojektben ugyanazzal a nyolc párral: hat kifizetés, hat tűzgolyó). Az ára: a mozdulat közben megnyomott gomb mostantól **elvész**, nem áll sorba. A játék egy hajszállal kevésbé engedékeny lett, cserébe a mana nem tűnik el nyomtalanul. A parázsrobbanás (18.7. pont) szándékosan **nem** kapja meg ezt a szabályt: a pánikgombnak ütés közben is működnie kell.

A metódus két scriptben szerepel szóról szóra. Két előfordulásnál ez még belefér; ha egy harmadik script is kérné, a hős kapna egy közös scriptet, amelytől mindenki megkérdezheti, szabad-e.

> **Miért nem lett a két csíkból egy közös script?** A `HealthBar` és a `ManaBar` majdnem ugyanaz, és a programozó keze ilyenkor megindul, hogy összevonja őket. Meg lehet tenni (a C# erre való eszköze az *interface*, amelyet a 11. fejezet `IDamageable` típusánál láttál), de az életcsíknak van két külön képessége (elrejtés, keresés a szülőn), a manának nincs, és a kettő innentől másfelé fejlődik. Két rövid, érthető script jobb, mint egy közös, amelyet mindkét irányból feltételek szabdalnak. Összevonni akkor érdemes, amikor a **harmadik** ugyanilyen is megjelenik.

## 18.5 Töltetek

A mana azt jutalmazza, aki **kivár**. A töltet azt, aki **harcol**: nem töltődik magától, a legyőzött ellenségek adják, és egyszerre legfeljebb három lehet a hősnél. Az `Embers` scriptet a 18.3. pontban már létrehoztad; most nézzük meg, mi van benne.

- **Egész szám**, nem tört: töltetből nincs fél.
- **`_startEmbers`**: ennyivel indul a hős. A terv szerint nullával; a mező arra jó, hogy próbálgatás közben ne kelljen minden indításnál goblint keresni.
- **`Add`**: hozzáad, de a `Mathf.Min` a maximumnál megállítja: ami nem fér el, elvész. Ha a szám nem változott (a hős már teli volt), az esemény sem szól.
- **`TrySpend`**: ugyanaz a minta, mint a mananál.

A `Player` prefabon: **Add Component > Embers**. A próbák idejére a **Start Embers** legyen `3`; a fejezet végén visszaírjuk.

### Aki legyőzi, megkapja

A töltetet az ellenség adja, amikor meghal. A `Health` erre már szól (`Died` esemény); egy új, kicsi script feliratkozik rá. Hozd létre az `EmberReward` scriptet:

```csharp
using UnityEngine;

[RequireComponent(typeof(Health))]
public class EmberReward : MonoBehaviour
{
    [SerializeField] private int _amount = 1;

    [Range(0f, 1f)]
    [SerializeField] private float _chance = 0.5f;

    private Health _health;

    private void Awake()
    {
        _health = GetComponent<Health>();
    }

    private void OnEnable()
    {
        _health.Died += Health_Died;
    }

    private void OnDisable()
    {
        _health.Died -= Health_Died;
    }

    private void Health_Died()
    {
        if (Random.value > _chance)
        {
            return;
        }

        GameObject player = GameObject.FindWithTag("Player");

        if (player != null && player.TryGetComponent(out Embers embers))
        {
            embers.Add(_amount);
        }
    }
}
```

- **`Random.value`** egy véletlen tört számot ad 0 és 1 között; a két szélső értéket is visszaadhatja. Az **esély** (drop chance) így egyetlen összehasonlítás: ha a `_chance` 0,5, a véletlen szám az esetek felében nagyobb nála, és a jutalom elmarad. `1`-nél soha nem marad el (1-nél nagyobb számot nem kapunk), `0`-nál gyakorlatilag mindig.
- **`[Range(0f, 1f)]`**: az Inspectorban a mező csúszka lesz, és nem lehet 0 és 1 közén kívüli értéket beírni. Ez a mezőt védi az elírástól, nem a kódot.
- **`GameObject.FindWithTag("Player")`** megkeresi a jelenetben az első objektumot, amelynek ez a tagje. A goblin **prefab**, és egy prefab nem hivatkozhat a jelenet egy objektumára (15.9. pont), ezért itt nem lehet a hőst mezőbe húzni: futás közben kell megkeresni. A keresés nem ingyenes, de ellenségenként egyszer, a halálakor fut le. `Update` metódusba ilyet ne írj.
- **A `player != null` vizsgálat**: ha az ellenséget olyan pillanatban éri a halál, amikor a hős már nincs a jelenetben, a script ne álljon meg hibával.
- **Nincs `using System;`**, a 16. fejezetben látott okból: a `Random` a `System` névtérben is létezik.

Figyeld meg megint a függés irányát: az `EmberReward` tud a hős tölteteiről, de a `Goblin`, a `SporeMushroom` és a `Health` script **nem változott**. A jutalom egy külön darab, amelyet rá lehet tenni egy ellenségre, vagy le lehet venni róla.

1. Nyisd meg a `Goblin` prefabot: **Add Component > Ember Reward**. Az **Amount** `1`, a **Chance** `0.5`.
2. Ugyanez a `SporeMushroom` prefabon.

**A töltet nem tárgy.** A legyőzött ellenség után a töltet azonnal a hősnél van: nem esik a földre, nem kell érte odamenni. A következő fejezetben lesznek felvehető tárgyak (ital, kulcs, érme), a töltet azonban nem lesz köztük. Harci jutalom: azért jár, hogy legyőzted az ellenséget, nem azért, hogy utána odasétáltál a helyére. A párkányon ülő gomba töltete így sem vész kárba.

A töltetet egyelőre semmi nem költi el, és nem is látszik. Jöjjön, ami elkölti.

## 18.6 A Burst akció

A harmadik képesség saját akciót kap, `Burst` néven. A terv 7. pontja szerint:

| Akció | Billentyűzet | Gamepad |
|---|---|---|
| *Ember Burst (Burst)* | **E** vagy **L** | felső gomb (Xbox: Y, PlayStation: háromszög) |
| *Interact* | **W** vagy **fel nyíl** | jobb váll gomb |

Az **E** billentyű és a gamepad felső gombja azonban foglalt: a projekt akciókészletében ezeken az `Interact` akció ül, a sablon így érkezett. Az `Interact` akciót még egyetlen scriptünk sem használja, de két akció ne maradjon ugyanazon a gombon: előbb átköltöztetjük oda, ahová a terv szánja.

1. A Project ablakban kattints duplán az `Assets/Settings/InputSystem_Actions` eszközre: megnyílik az **Input Actions Editor** (8. fejezet). Az **Action Maps** oszlopban a `Player` legyen kijelölve.
2. Nyisd le az `Interact` akciót, és jelöld ki alatta az `E [Keyboard]` kötést. Jobbra a **Path** listában: **Listen**, nyomd meg a **W** billentyűt, és válaszd a `W [Keyboard]` sort.
3. Jelöld ki a `Button North [Gamepad]` kötést: **Path:** **Gamepad > Right Shoulder**.
4. Az `Interact` sorának jobb szélén **+ > Add Binding**: **Path:** **Keyboard > Up Arrow**, a control scheme **Keyboard&Mouse**.
5. Jelöld ki magát az `Interact` akciót. Jobbra, az **Interactions** alatt egy *Hold* sor áll: töröld (jobb gomb a soron: **Delete**).
6. Az **Actions** oszlop fejlécében **+**: az új akció neve `Burst`, az **Action Type** `Button`.
7. A `Burst` alatti üres kötés: **Path:** `E [Keyboard]`, control scheme **Keyboard&Mouse**.
8. **+ > Add Binding**: `L [Keyboard]`, **Keyboard&Mouse**.
9. **+ > Add Binding**: **Gamepad > Button North**, control scheme **Gamepad**.
10. **Save Asset**, és csukd be az ablakot.

<p class="figure"><img class="shot" src="img/ch18-input-actions.jpg" alt="Az Input Actions Editor: a Player action map akciói között az Interact W, Right Shoulder és Up Arrow kötéssel, a lista végén a kijelölt Burst E, L és Button North kötéssel; jobbra Action Type: Button, az Interactions alatt: No interactions have been added" width="747"></p>

① az `Interact` új kötései · ② az új `Burst` akció · ③ az **Interactions** lista (a képen a kijelölt `Burst` akcióé; a *Hold* törlése után az `Interact` akcióé is ugyanígy üres)

**Mi volt az a *Hold*?** Az **interaction** azt szabja meg, hogy a gomb milyen kezelése számít az akció elvégzésének. A *Hold* azt jelenti: nyomva kell tartani egy ideig. A sablon így adta az `Interact` akciót, mi viszont egyszerű gombnyomásra fogjuk használni (ajtó, láda), ahogy a többit. Ha rajta maradna, az akció attól függően viselkedne másképp, hogy a script melyik kérdést teszi fel neki (`WasPressedThisFrame` vagy `WasPerformedThisFrame`), és ez az a fajta hiba, amelyet órákig lehet keresni.

A `W` és a fel nyíl a `Move` akció kötései között is szerepel (a sablon négyirányú mozgásra készült). Ez nem ütközés: a platformerünk a `Move` értékéből csak a vízszintes részt olvassa ki, a függőlegeset senki nem használja.

## 18.7 A parázsrobbanás

A parázsrobbanás **területi sebzés** (area of effect): nem egy irányba hat, hanem a hős körül mindenkire. A mozdulata nincs, a gombnyomás pillanatában robban: a pánikgombnak azonnal kell hatnia.

A kód nagy részét ismered. A botütés egy kört rajzolt a hős **elé**, és megsebezte, aki belelógott (12. fejezet); a robbanás ugyanezt teszi egy nagyobb körrel a hős **körül**. Hozd létre a `PlayerBurst` scriptet:

```csharp
using UnityEngine;
using UnityEngine.InputSystem;

public class PlayerBurst : MonoBehaviour
{
    [SerializeField] private Ability _ability;
    [SerializeField] private Vector2 _centerOffset = new Vector2(0f, 1f);
    [SerializeField] private float _radius = 2.5f;
    [SerializeField] private int _damage = 5;
    [SerializeField] private LayerMask _hitLayers;
    [SerializeField] private GameObject _effectPrefab;

    private InputAction _burstAction;

    private void Awake()
    {
        _burstAction = InputSystem.actions.FindAction("Burst");
    }

    private void Update()
    {
        if (_burstAction.WasPressedThisFrame() && _ability.TryUse())
        {
            Burst();
        }
    }

    private void Burst()
    {
        Vector2 center = GetCenter();

        Instantiate(_effectPrefab, center, Quaternion.identity);

        Collider2D[] hits = Physics2D.OverlapCircleAll(center, _radius, _hitLayers);

        foreach (Collider2D hit in hits)
        {
            if (hit.TryGetComponent(out IDamageable target))
            {
                target.TakeDamage(_damage, center);
            }
        }
    }

    private Vector2 GetCenter()
    {
        Vector2 center = transform.position;
        return center + _centerOffset;
    }

    private void OnDrawGizmosSelected()
    {
        Gizmos.color = new Color(1f, 0.5f, 0f);
        Gizmos.DrawWireSphere(GetCenter(), _radius);
    }
}
```

- **Az `Update` ugyanaz a mondat**, mint a másik két képességnél: *ha megnyomták, és a képesség használható*. A töltet levonását, a cooldownt és az elutasítást az `Ability` intézi; ez a script csak robbant.
- **A kör közepe** a hős talpa fölött egy unittal van (`_centerOffset`), nagyjából a mellkasánál: a hős pivotja a talpán van, és a robbanás ne a föld alól induljon.
- **A sebzés forrása a kör közepe** (`TakeDamage(_damage, center)`). A `Health` és az ellenségek scriptjei ebből a pontból számolják, merre lökődjenek: mindenki a hőstől **távolodva** repül el. A „löki őket” kérést így nem kellett megírni: a 13. fejezet visszalökése megcsinálja.
- **Ellenség nincs a kódban.** A robbanás mindenkit megsebez, aki `IDamageable`, és a megadott layerek egyikén áll: a ládát is.
- **A robbanás a falon és a talajon is áthat.** A kör nem néz akadályt: a párkány alatt álló hős robbanása eléri a fölötte ülő gombát. Ez döntés, nem figyelmetlenség: a robbanás varázslat, a pánikgomb pedig ne azon múljon, hogy éppen egy láda sarka áll az útban. Ha a te játékodban a fal megállítja, minden találat előtt meg kell nézni, van-e talaj a kör közepe és a célpont között (`Physics2D.Linecast`).

### A robbanás látványa

Új részecskerendszert nem építünk: a tűzgolyó robbanása (8. fejezet) ugyanez kicsiben.

1. A `Prefabs` mappában jelöld ki a `FireboltExplosion` prefabot, és másold le (**Ctrl+D**). A másolat neve legyen `EmberBurstEffect`.
2. Nyisd meg, és a **Particle System** componenten írd át:

| Mező | Érték |
|---|---|
| **Start Lifetime** | `0.45` |
| **Start Speed** | `6` |
| **Start Size** | `0.2` |
| **Start Color** | `FF7A1A` |
| **Emission > Bursts > Count** | `80` |
| **Shape > Radius** | `0.3` |

3. Az **Audio Source** componenten: **Pitch** `0.6`, **Volume** `0.9`.

A **Pitch** a hangmagasság: `1` az eredeti, kisebb értéknél a hang lassabban, és ezért **mélyebben** szól. A tűzgolyó robbanásának hangja 0,6-os értékkel tompa dörrenés lesz: ugyanaz a fájl, új hang. Kis játékoknál ez gyakori fogás; a 16. fejezetben ugyanezzel a mezővel tettük változatossá a sérülés hangját.

### Bekötés

1. Nyisd meg a `Player` prefabot: **Add Component > Player Burst**.
2. **Ability:** az `EmberBurstAbility` gyerekobjektum. **Hit Layers:** ugyanazok, mint a **Player Melee** componenten (*Default* és *Enemy*). **Effect Prefab:** az `EmberBurstEffect` prefab a Project ablakból.
3. A **Center Offset** (0, 1), a **Radius** `2.5`, a **Damage** `5` maradjon.

A Scene nézetben a kijelölt hős körül narancssárga kör jelent meg: ekkora területen hat a robbanás. A piros kör a botütésé; egymás mellett jól látszik a két képesség közti különbség.

<p class="figure"><img class="shot" src="img/ch18-burst-gizmo.jpg" alt="A Scene nézet a kijelölt hőssel: körülötte nagy narancssárga kör, előtte kis piros kör" width="560"></p>

A narancssárga kör a parázsrobbanás hatóköre (2,5 unit), a piros a botütésé (0,7 unit).

Még egy hely van, ahol a hős képességeit felsoroltuk: a `PlayerDeath` a halál pillanatában kikapcsolja a mozgás, a varázslás és az ütés scriptjét (11. és 12. fejezet). A robbanás is közéjük tartozik: a halott hős ne robbantson. A `PlayerDeath` scriptben a többi mező mellé:

```csharp
    private PlayerBurst _burst;
```

Az `Awake` metódusba:

```csharp
        _burst = GetComponent<PlayerBurst>();
```

A `Health_Died` metódusba, a másik három kikapcsolás mellé:

```csharp
        _burst.enabled = false;
```

Play. Állj egy goblin mellé, és nyomd meg az **E** billentyűt: a goblin elrepül, az élete hatról egyre csökken. Három robbanás után a negyedik gombnyomásra nem történik semmi: elfogyott a három töltet, amellyel a próba kedvéért indultál.

<p class="figure"><img class="shot" src="img/ch18-burst.jpg" alt="A Game nézet: a hős körül szétrepülő narancssárga szikrák, mellette a hátralökött goblin, a feje fölött fogyó életcsík" width="747"></p>

## 18.8 A töltetjelző

A töltetből kevés van, és darabra számít: ezt nem csíkkal, hanem **pöttyökkel** mutatjuk, ahogy a terv HUD-rajza is: `(o)(o)( )`. Három kis kép, amelyek közül annyi világít, ahány töltet van.

A pötty képe saját rajz, 8 × 8 képpont, a neve `Ember.png`. A három képességikonnal együtt a mintaprojekt [`Assets/_Project/Sprites`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.18/Assets/_Project/Sprites) mappájából töltheted le, ahogy a 17. fejezetben a teleportkő és a kunyhó rajzát. (Ha kedved van, rajzolj sajátot: az ikon 16 × 16, a pötty 8 × 8 képpont, átlátszó háttérrel.)

1. Másold a négy képet (`Ember.png`, `IconStaffStrike.png`, `IconFirebolt.png`, `IconEmberBurst.png`) a saját projekted `Assets/_Project/Sprites` mappájába.
2. Jelöld ki mind a négyet, és az Inspectorban állítsd be, amit a pixel art képeknél szoktunk (2.2. pont): **Texture Type** *Sprite (2D and UI)*, **Sprite Mode** *Single*, **Filter Mode** *Point (no filter)*, **Compression** *None*; **Apply**.

<p class="figure"><img class="shot" src="img/ch18-icons.png" alt="Négy pixel art kép felnagyítva: bot kék kristállyal, jobbra repülő tűzgolyó, sugarasan szétnyíló sárga robbanás, kerek narancssárga parázs" width="560"></p>

A három képességikon (16 × 16 képpont) és a töltet képe (8 × 8). A HUD-on a **Pixels Per Unit** értéke nem számít: az `Image` akkora, amekkorának a Rect Transform mondja.

3. Jobb gomb a `HUD` objektumon: **UI (Canvas) > Image**. A neve legyen `EmberPips`. Anchor Presets, **Shift** lenyomva: **top / left**. **Pos X** `110`, **Pos Y** `-130`, **Width** `120`, **Height** `40`. (A 110 a csíkok bal széle: 40 a `HealthBar` helye, 70 a felirat.) **Color:** `1B1522`, **A** `220`: ugyanaz a sötét lap, mint a két csík háttere. A **Source Image** maradjon üres, a **Raycast Target** pipát vedd ki (15.6. pont).
4. Jobb gomb az `EmberPips` objektumon: **UI (Canvas) > Image**. A neve `Pip1`. Anchor Presets, **Shift** lenyomva: **middle / left**. **Pos X** `6`, **Pos Y** `0`, **Width** és **Height** `32`. **Source Image:** `Ember`. **Raycast Target** ki.
5. Másold le kétszer (**Ctrl+D**): `Pip2` (**Pos X** `44`) és `Pip3` (**Pos X** `82`).

A script:

```csharp
using UnityEngine;
using UnityEngine.UI;

public class EmberPips : MonoBehaviour
{
    [SerializeField] private Embers _embers;
    [SerializeField] private Image[] _pips;
    [SerializeField] private Color _fullColor = Color.white;
    [SerializeField] private Color _emptyColor = new Color(0.25f, 0.25f, 0.25f, 0.8f);

    private void OnEnable()
    {
        _embers.EmbersChanged += Embers_EmbersChanged;
    }

    private void OnDisable()
    {
        _embers.EmbersChanged -= Embers_EmbersChanged;
    }

    private void Start()
    {
        Refresh();
    }

    private void Embers_EmbersChanged()
    {
        Refresh();
    }

    private void Refresh()
    {
        for (int i = 0; i < _pips.Length; i++)
        {
            if (i < _embers.CurrentEmbers)
            {
                _pips[i].color = _fullColor;
            }
            else
            {
                _pips[i].color = _emptyColor;
            }
        }
    }
}
```

- **`Image[]`**: tömb típusú mező. Az Inspectorban lista lesz belőle, amelybe a három pötty behúzható (a 16. fejezet lépéshangjai ugyanilyen listában álltak).
- **`i < _embers.CurrentEmbers`**: a tömb indexe nullától indul. Két töltetnél a 0. és az 1. pötty világít, a 2. nem.
- **A szín szorzó.** Az `Image` **Color** értéke megszorozza a kép minden képpontját: fehérrel (csupa 1) a kép a saját színeiben látszik, sötétszürkével majdnem feketére sötétül. Az üres hely így nem tűnik el, hanem a töltet **árnyéka** marad ott, és a játékos látja, hogy oda még fér. A sötét lap ezért kell alá: a puszta háttéren, egy barna földfal előtt a sötét árnyék elveszne.

6. Az `EmberPips` objektumon: **Add Component > Ember Pips**. **Embers:** a `Player` a Hierarchyből. A **Pips** lista mérete `3`; a három elembe sorban a `Pip1`, `Pip2`, `Pip3` objektum.

Play: három világító pötty (a **Start Embers** még 3). Minden robbanás elolt egyet.

## 18.9 A képességsáv

A terv HUD-rajzának jobb alsó sarkában három ikon áll: `[Staff][Fire][Burst]`. Ez a **képességsáv** (ability bar). Minden ikonja két dolgot mutat:

- sötét, **körbeforduló réteggel**, mennyi van hátra a cooldownból;
- **elszürküléssel**, ha a képességet most nem lehet megfizetni.

Egy ikon három egymásra rakott képből áll:

```
HUD
└── AbilityBar              üres: a sáv helye
    └── FireboltIcon        Image: kékesszürke négyzet, az ikon háttere
        └── Icon            Image: a képesség rajza
            └── Cooldown    Image: fekete, félig átlátszó, Filled / Radial 360
```

1. Jobb gomb a `HUD` objektumon: **Create Empty**, a neve `AbilityBar`. Anchor Presets, **Shift** lenyomva: **bottom / right**. **Pos X** `-40`, **Pos Y** `40`, **Width** `296`, **Height** `88`.

A horgony a jobb alsó sarok, mert a sáv oda tartozik (15.3. pont): ha a képernyő szélesebb lesz, a sáv a sarokkal együtt megy.

2. Jobb gomb az `AbilityBar` objektumon: **UI (Canvas) > Image**, a neve `StaffStrikeIcon`. Anchor Presets, **Shift** lenyomva: **bottom / left**. **Pos X** `0`, **Pos Y** `0`, **Width** és **Height** `88`. **Source Image:** `Square`; **Color:** `39405E`, **A** `235`. A **Raycast Target** pipát vedd ki. (A szín szándékosan világosabb és kékebb a csíkok hátterénél: a sáv a kép alján van, ahol legtöbbször sötétbarna föld látszik, és azon a sötét lap eltűnne.)
3. Jobb gomb a `StaffStrikeIcon` objektumon: **UI (Canvas) > Image**, a neve `Icon`. Anchor Presets, **Alt** lenyomva: **stretch / stretch**; a **Left, Top, Right, Bottom** mind `12`. **Source Image:** `IconStaffStrike`. **Raycast Target** ki.
4. Jobb gomb az `Icon` objektumon: **UI (Canvas) > Image**, a neve `Cooldown`. Anchor Presets, **Alt** lenyomva: **stretch / stretch**; a **Left, Top, Right, Bottom** mind `-12` (a negatív szám **kijjebb** tolja a szélét a szülőnél: a réteg így az egész négyzetet takarja, nem csak a rajzot). **Source Image:** `Square`; **Color:** fekete (`000000`), **A** `178`. **Raycast Target** ki.
5. A `Cooldown` **Image** componentjén: **Image Type** *Filled*; **Fill Method** *Radial 360*; **Fill Origin** *Top*; a **Clockwise** pipát **vedd ki**; **Fill Amount** `0`.

Húzd a **Fill Amount** csúszkáját 1-ről 0 felé: a sötét réteg felülről indulva, az óramutató járása szerint tűnik el, mint egy fogyó tortaszelet. Ez a 15. fejezetben megígért visszaszámláló óra. A **Clockwise** pipa azt adja meg, merre **nő** a kitöltés; mi fogyasztjuk, ezért a fogyás akkor megy az óramutató szerint, ha a pipa nincs bent. A végén a csúszka álljon `0`-n.

<p class="figure"><img class="shot" src="img/ch18-cooldown-image.png" alt="A Cooldown objektum Image componente: Source Image Square, fekete félig átlátszó Color, Image Type Filled, Fill Method Radial 360, Fill Origin Top, Fill Amount csúszka, Clockwise pipa nélkül" width="400"></p>

A script első változata. Hozd létre az `AbilityIcon` scriptet:

```csharp
using UnityEngine;
using UnityEngine.UI;

public class AbilityIcon : MonoBehaviour
{
    [SerializeField] private Ability _ability;
    [SerializeField] private Image _icon;
    [SerializeField] private Image _cooldownOverlay;
    [SerializeField] private Color _unavailableColor = new Color(0.35f, 0.35f, 0.35f);

    private void Update()
    {
        _cooldownOverlay.fillAmount = _ability.CooldownFraction;

        if (_ability.CanAfford)
        {
            _icon.color = Color.white;
        }
        else
        {
            _icon.color = _unavailableColor;
        }
    }
}
```

Ez a script **képkockánként kérdez**, nem eseményre vár, pedig a 15. fejezet óta az eseményt dicsérjük. Itt a kérdezés a helyes: a cooldown órája folyamatosan forog, minden képkockában máshol áll, nincs olyan pillanat, amelyről szólni lehetne. Szabály: ami **ritkán, ugrásszerűen** változik (élet, töltet), arról esemény szóljon; ami **folyamatosan** változik (egy forgó óra, egy mozgó tárgy helye), azt az kérdezze le, aki kirajzolja.

6. A `StaffStrikeIcon` objektumon: **Add Component > Ability Icon**. **Ability:** a Hierarchyben nyisd le a `Player` objektumot, és húzd rá a `StaffStrikeAbility` gyerekét. **Icon:** az `Icon` objektum. **Cooldown Overlay:** a `Cooldown` objektum.
7. Másold le a `StaffStrikeIcon` objektumot kétszer (**Ctrl+D**):

| Név | Pos X | az `Icon` képe | Ability |
|---|---|---|---|
| `FireboltIcon` | `104` | `IconFirebolt` | `FireboltAbility` |
| `EmberBurstIcon` | `208` | `IconEmberBurst` | `EmberBurstAbility` |

Az **Icon** és a **Cooldown Overlay** mezőt a másolatokon nem kell újra bekötni: a Unity a másolat mezőit a másolat **saját** gyerekeire állítja át. Az **Ability** mező viszont a másolaton is a botütésre mutat, azt neked kell kicserélni.

<p class="figure"><img class="shot" src="img/ch18-hud.jpg" alt="A Game nézet játék közben: bal felül HP és MP csík, alattuk három pötty, közülük kettő világít; jobb alul három ikon: bot, tűzgolyó, robbanás; a tűzgolyó ikonján sötét tortaszelet" width="747"></p>

① életcsík és manacsík · ② töltetjelző: két töltet a háromból · ③ a képességsáv · ④ a tűzgolyó cooldownja éppen telik

Play, és próbáld végig:

- Üss (**J**): a bot ikonján gyorsan körbefut a sötét réteg.
- Lőj, amíg van mana: a tűzgolyó ikonja minden lövés után forog, a hatodik után pedig **elszürkül**, és csak akkor világosodik ki, amikor a mana megint eléri a tízet.
- Robbants háromszor: a harmadik után a robbanás ikonja szürke marad.

## 18.10 Ha nem megy, szóljon

Egy hiányosság maradt. Ha a játékos megnyomja a gombot, és nem történik semmi, két dolgot gondolhat: *nincs elég manám*, vagy *nem működik a gomb*. A jó játék mindig válaszol a gombnyomásra, akkor is, ha a válasz „nem”. A terv 3.3. pontja ezt így kéri: az a képesség, amelyet nem lehet megfizetni, rövid **elutasító hanggal** és az ikonja **megrázkódásával** jelez.

Az `Ability` már szól ilyenkor (`Denied` esemény), csak még senki nem figyel rá. Egészítsd ki az `AbilityIcon` scriptet. Új mezők a meglévők alá:

```csharp
    [SerializeField] private AudioClip _deniedSound;
    [SerializeField] private float _shakeTime = 0.25f;
    [SerializeField] private float _shakeDistance = 6f;

    private AudioSource _source;
    private RectTransform _iconTransform;
    private Vector2 _restPosition;
    private float _shakeTimer;
```

Az `Update` elé:

```csharp
    private void Awake()
    {
        _source = GetComponentInParent<AudioSource>();
        _iconTransform = _icon.rectTransform;
        _restPosition = _iconTransform.anchoredPosition;
    }

    private void OnEnable()
    {
        _ability.Denied += Ability_Denied;
    }

    private void OnDisable()
    {
        _ability.Denied -= Ability_Denied;
    }
```

Az `Update` végére egy sor:

```csharp
        UpdateShake();
```

És a két új metódus:

```csharp
    private void Ability_Denied()
    {
        _shakeTimer = _shakeTime;

        if (_deniedSound != null && _source != null)
        {
            _source.PlayOneShot(_deniedSound);
        }
    }

    private void UpdateShake()
    {
        if (_shakeTimer <= 0f)
        {
            return;
        }

        _shakeTimer -= Time.unscaledDeltaTime;

        if (_shakeTimer <= 0f)
        {
            _iconTransform.anchoredPosition = _restPosition;
            return;
        }

        float strength = _shakeTimer / _shakeTime;
        float offset = Mathf.Sin(_shakeTimer * 60f) * _shakeDistance * strength;
        _iconTransform.anchoredPosition = _restPosition + new Vector2(offset, 0f);
    }
```

- **`anchoredPosition`**: a Rect Transform **Pos X, Pos Y** mezője kódból. Az `Awake` megjegyzi az ikon nyugalmi helyét, a rázkódás ehhez képest tologatja, a végén pedig pontosan ide teszi vissza.
- **`Mathf.Sin`**: a szinusz -1 és 1 között hullámzik. Ha gyorsan változó számot kap (`_shakeTimer * 60f`), gyorsan vált előjelet: az ikon jobbra-balra rezeg.
- **`strength`**: 1-ről 0-ra fogy, ahogy a rázkódás ideje telik. A kitérést megszorozva vele a rezgés **elcsendesedik**, nem egyszer csak megáll.
- **`Time.unscaledDeltaTime`**: az eltelt idő, a `timeScale` figyelembevétele nélkül. A HUD a szünetben is él; a felület mozgásait ezért ezzel számoljuk (a 16. fejezet 10. feladatában a beúszó zenénél találkoztál vele).
- **`GetComponentInParent<AudioSource>()`**: a hangot a `HUD` gyökerén lévő Audio Source szólaltatja meg, amelyet a 16. fejezetben a gombok kattanásához tettünk oda. Az ikon a `HUD` unokája: a keresés fölfelé megtalálja.
- **Miért van itt esemény, ha a script amúgy képkockánként kérdez?** Mert az elutasítás **pillanat**, nem állapot: egyetlen képkockában történik, és ha nem szólna róla senki, az ikon csak úgy vehetné észre, ha maga figyelné a gombot. A két módszer megfér egy scriptben: az állapotot kérdezi, a pillanatról értesül.

A hang a Kenney *Interface Sounds* csomagjából való (16. fejezet), a neve `error_004.ogg`.

1. Másold az `error_004.ogg` fájlt a letöltött csomagból az `Assets/ThirdParty/KenneyInterfaceSounds` mappába.
2. Mindhárom ikonon (`StaffStrikeIcon`, `FireboltIcon`, `EmberBurstIcon`) a **Denied Sound** mezőbe húzd be. (Kijelölheted egyszerre mind a hármat: a közös mezőt egyszer kell kitölteni.)

Play. Lődd ki a manát, és nyomd tovább a **K** billentyűt: a tűzgolyó ikonja megrázkódik, és megszólal a tompa hang. Robbants töltet nélkül: ugyanez. Cooldown közben viszont csend van, ahogy a 18.3. pontban eldöntöttük.

## 18.11 Hangolás

A rendszer kész; most jön az, amiért a számokat az Inspectorba tettük. A **hangolás** (tuning) az a munka, amikor a játékot játszva addig igazítod a számokat, amíg jó érzés nem lesz. Ezt nem lehet papíron elvégezni, és nem lehet megúszni: a terv számai becslések.

Hol állítható a rendszer?

| Mit? | Hol? |
|---|---|
| a mana mérete és töltődése | `Player` prefab, **Mana** |
| a töltetek száma | `Player` prefab, **Embers** |
| a három képesség ára és cooldownja | a `Player` három gyerekobjektuma, **Ability** |
| a robbanás sugara és sebzése | `Player` prefab, **Player Burst** |
| mekkora eséllyel ad töltetet egy ellenség | `Goblin` és `SporeMushroom` prefab, **Ember Reward** |

Kódhoz egyik miatt sem kell nyúlni. A hangolás menete:

1. **Egyszerre egy számot változtass.** Ha kettőt írsz át, nem tudod, melyik miatt lett jobb vagy rosszabb.
2. **Play közben állíts.** A hős a jelenet része: jelöld ki a Hierarchyben a `Player` objektumot vagy valamelyik gyerekét, és írd át az értéket játék közben. Azonnal hat.
3. **Ami bevált, azt írd fel.** Amit Play közben állítasz, a leállításkor elvész (1. fejezet). Jegyezd fel a számot, állítsd le a játékot, és írd be a **prefabba**.
4. **Vezesd át a tervbe.** A hangolótábla (a terv A függeléke) arra való, hogy a terv és a játék ugyanazt mondja. Ha a tűzgolyó ára 12 lett, a táblában is 12 álljon.

Mit érdemes figyelni? A terv három mondatát a 18.1. pontból:

- *A botütés veszélybe sodor.* Ha a goblint bottal sérülés nélkül le lehet győzni, a tűzgolyóra nincs szükség.
- *A mana gyorsabban fogy, mint ahogy visszatér.* Ha a játékos soha nem fogy ki belőle, a mana csak dísz a HUD-on; ha folyton üres, a tűzgolyó nem képesség, hanem bosszúság.
- *A robbanást ki kell érdemelni.* Ha mindig van töltet, nem pánikgomb, hanem a legerősebb támadás, és a játékos csak azt fogja használni.

**A próbák vége.** A `Player` prefabon az **Embers** **Start Embers** mezőjét írd vissza `0`-ra: a játékos töltet nélkül indul, és az első goblinoknál szerzi meg az elsőt.

## 18.12 A teljes kép és a commit

Ki kinek szól?

| Ki szól? | Mivel? | Ki figyel rá? | Mit csinál? |
|---|---|---|---|
| `PlayerMelee`, `PlayerCaster` | kérdez: `IsFree()` | az Animator `Actions` rétege | megmondja, tart-e még egy mozdulat |
| `PlayerMelee`, `PlayerCaster`, `PlayerBurst` | `TryUse()` | a saját `Ability` gyerekobjektuma | dönt, levon, elindítja a cooldownt |
| `Ability` | `TrySpend()` | `Mana`, `Embers` | levonja az árat, ha van miből |
| `Mana` | `ManaChanged` | `ManaBar` | átírja a kék csík hosszát |
| `Embers` | `EmbersChanged` | `EmberPips` | meggyújtja vagy eloltja a pöttyöket |
| `Ability` | `Denied` | `AbilityIcon` | megrázza az ikont, megszólaltatja a hangot |
| a goblin és a gomba `Health` scriptje | `Died` | `EmberReward` | 50% eséllyel töltetet ad a hősnek |
| `AbilityIcon` | kérdez: `CooldownFraction`, `CanAfford` | `Ability` | forgatja az órát, szürkíti az ikont |

A fejezet elején a cooldown két scriptben volt leírva, és a harmadikhoz harmadszor is le kellett volna írni. Most egy helyen van, a mana és a töltet vizsgálatával együtt, és egy negyedik képesség **árához és üteméhez egyetlen új gyerekobjektum és egyetlen `TryUse()` hívás** kell. Ami a képességet képességgé teszi (az akció, a saját script, az ikon rajza), azt továbbra is meg kell csinálni; a cooldown órája, az elszürkülés és az elutasítás viszont készen várja.

A kész scriptek megnézhetők a mintaprojektben: [`Mana.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.18/Assets/_Project/Scripts/Mana.cs), [`Embers.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.18/Assets/_Project/Scripts/Embers.cs), [`Ability.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.18/Assets/_Project/Scripts/Ability.cs), [`PlayerBurst.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.18/Assets/_Project/Scripts/PlayerBurst.cs), [`EmberReward.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.18/Assets/_Project/Scripts/EmberReward.cs), [`ManaBar.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.18/Assets/_Project/Scripts/ManaBar.cs), [`EmberPips.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.18/Assets/_Project/Scripts/EmberPips.cs), [`AbilityIcon.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.18/Assets/_Project/Scripts/AbilityIcon.cs), valamint a módosított [`PlayerCaster.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.18/Assets/_Project/Scripts/PlayerCaster.cs), [`PlayerMelee.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.18/Assets/_Project/Scripts/PlayerMelee.cs) és [`PlayerDeath.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.18/Assets/_Project/Scripts/PlayerDeath.cs) a `v0.18` címkén.

A fejezet scriptjei a mintaprojektben magyarázó megjegyzésekkel és `[Tooltip]` szövegekkel szerepelnek.

**A prefabok.** Egy új prefab készült (`EmberBurstEffect`), négy módosult: `Player`, `Goblin`, `SporeMushroom`, `HUD`. A HUD új elemeit a jelenetbeli példányon építetted: jelöld ki a `HUD` objektumot, és **Overrides > Apply All**. A listában ezután is marad néhány sor, és a hozzájuk tartozó mezők neve félkövér: a `ManaBar` **Mana**, az `EmberPips` **Embers** és a három ikon **Ability** mezője. Ezek a jelenet egy objektumára (a hősre és a gyerekeire) mutatnak, a prefab pedig fájl, nem hivatkozhat rájuk: ugyanaz a helyzet, mint a 15.9. pontban az életcsíknál. A prefabban ezek a mezők üresek, a kötést a jelenet őrzi.

**A CREDITS.md.** A négy új kép saját rajz: ezt is írd be, a forrásmegjelölés a saját munkára is vonatkozik (ki készítette, milyen feltétellel használható). Az `error_004.ogg` a Kenney-csomag sorához tartozik, amely már szerepel benne.

Nézz rá a Console-ra, mentsd a jelenetet, és commitolj:

```
git add .
git commit -m "Chapter 18: abilities (mana, embers, Ember Burst, ability bar)"
git push
```

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti értéket.

1. **Fordított feltétel.** A `PlayerCaster` `Update` metódusában cseréld meg a `&&` két oldalát. Play, és ne nyúlj semmihez: mi történik a manacsíkkal? És mit csinál közben a tűzgolyó ikonja? Magyarázd el a rövidzárral.
2. **Számolj előre.** Mielőtt kipróbálnád: hány tűzgolyót lehet egymás után kilőni, ha a **Mana Cost** 15? És ha a **Regen Per Second** 20, a **Mana Cost** pedig 10? Készíts táblázatot, mint a 18.3. pontban, aztán ellenőrizd Play módban.
3. **Mindig jár.** Az `EmberReward` **Chance** értéke legyen `1`, aztán `0`. Győzz le három ellenséget mindkét beállítással. Melyik érzés jobb a játékosnak, és miért nem jó egyik sem?
4. **Óra visszafelé.** A három `Cooldown` képen pipáld be a **Clockwise** mezőt. Merre forog most a sötét réteg? Állítsd a **Fill Origin** értékét *Bottom*-ra. Melyik beállítás olvasható a legjobban egy pillantásra?
5. **Nagyobb robbanás.** Állítsd a **Radius** értékét 5-re, és figyeld a narancssárga kört a Scene nézetben. A robbanás látványa követi a változást? Mit kellene átírni az `EmberBurstEffect` prefabon, hogy a szikrák nagyjából a kör széléig repüljenek? (Segítség: út = sebesség × idő.)
6. **Billentyű az ikonon.** Tegyél mindhárom ikon bal felső sarkába egy kis TextMeshPro feliratot a gombja betűjével (`J`, `K`, `E`). Hová horgonyzod? Miért rossz megoldás ez akkor, ha a játékos gamepaddel játszik?
7. **Negyedik képesség: gyógyítás.** Készíts `HealAbility` gyerekobjektumot (cooldown 5 s, 25 mana) és egy `PlayerHeal` scriptet, amely a **H** billentyűre 3 életet ad vissza. A `Health` scriptnek ehhez kell egy `Heal(int amount)` metódus, amely nem enged a maximum fölé, és kiváltja a `HealthChanged` eseményt. Kell hozzá új akció és egy negyedik ikon. Mennyi kódot kellett írnod a cooldownhoz és a manához?
8. **Visszajáró mana.** A 18.3. pont szabálya szerint a megszakított varázslat ára odavész. Tegyük fel, hogy a te játékodban ez nem így van: a mana csak akkor fogyjon, amikor a tűzgolyó tényleg elindul. Írd le két mondatban, hogyan oldanád meg. Mit veszítene ezzel a `TryUse()`?
9. **Csúszó manacsík.** A tűzgolyó után a kék csík ugrik. Érd el, hogy a fogyás gyorsan, de láthatóan csússzon, a `Mathf.MoveTowards` hívással (a 15. fejezet 9. feladata ugyanezt kérte az életcsíknál). Töltődés közben szükség van rá?
10. **Nehezebb: töltet a levegőben.** Most a töltet a goblin halálakor azonnal a hősnél van. Készíts `EmberPickup` prefabot (a `Ember` kép, trigger collider), amelyet az `EmberReward` a goblin helyén hoz létre (`Instantiate`), és amelyet a hősnek **fel kell vennie** (`OnTriggerEnter2D`, a `Player` tag vizsgálatával). Melyik változat a jobb játék, és miért? (A 19. fejezet a felvehető tárgyakról szól: ott visszatérünk rá.)

<!-- pdf-page-break -->

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | A `Player` prefabon ott a **Mana** (50, 5), az **Embers** (3; a **Start Embers** `0`) és a **Player Burst** component. |
| ☐ | A `Player` három gyereke: `StaffStrikeAbility` (0.4, 0, 0), `FireboltAbility` (0.5, 10, 0), `EmberBurstAbility` (1, 0, 1). |
| ☐ | A `PlayerCaster` és a `PlayerMelee` scriptben nincs `_cooldown` mező és visszaszámláló; az **Ability** mezőjük be van kötve. |
| ☐ | Az `Update` feltételeiben a `WasPressedThisFrame()` áll elöl, a `TryUse()` hátul, és el tudod mondani, miért. |
| ☐ | Hat tűzgolyó megy el egymás után, a hetedikhez várni kell. |
| ☐ | A `PlayerCaster` és a `PlayerMelee` feltételében ott az `IsFree()`; a **J** és a **K** gyors váltogatásánál minden manafogyáshoz tartozik tűzgolyó. |
| ☐ | Az akciókészletben van `Burst` akció (**E**, **L**, gamepad *Button North*); az `Interact` kötései: **W**, *Up Arrow*, *Right Shoulder*, és nincs rajta *Hold*. |
| ☐ | A parázsrobbanás a hős körül mindenkit megsebez és ellök; a `PlayerDeath` a halálkor ezt a scriptet is kikapcsolja. |
| ☐ | Az `EmberBurstEffect` prefab a `Prefabs` mappában van; a hangja mélyebb, mint a tűzgolyó robbanásáé. |
| ☐ | A `Goblin` és a `SporeMushroom` prefabon ott az **Ember Reward** (1, 0.5). |
| ☐ | A HUD-on a `ManaBar` az életcsík alatt van, a kitöltése kék, és követi a manát. |
| ☐ | Az `EmberPips` három pöttye közül annyi világít, ahány töltet van. |
| ☐ | Az `AbilityBar` a jobb alsó sarokhoz van horgonyozva; mindhárom ikonon forog a cooldown órája. |
| ☐ | A `Cooldown` képek: *Filled*, *Radial 360*, *Top*, a **Clockwise** nincs bepipálva. |
| ☐ | Ha nincs elég mana vagy töltet, az ikon szürke; gombnyomásra megrázkódik, és megszólal az elutasító hang. Cooldown közben csend van. |
| ☐ | A `HUD` prefabra alkalmaztad a változásokat (**Apply All**); a félkövér mezők a hősre és a gyerekeire mutatnak. |
| ☐ | A négy saját kép szerepel a `CREDITS.md` fájlban. |
| ☐ | El tudod mondani, mi a különbség a visszaszámláló és az időbélyeg között, és mikor kérdezünk képkockánként esemény helyett. |
| ☐ | A Console üres: nincs benne se hiba, se figyelmeztetés. |
| ☐ | A fejezet állapota commitolva van. |

<!-- pdf-page-break -->

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| *The type or namespace name 'Embers' could not be found* | az `Ability` script hivatkozik rá, de az `Embers` script még nincs meg | hozd létre (18.3. pont) |
| `NullReferenceException` a `PlayerCaster` vagy a `PlayerMelee` `Update` metódusában | az **Ability** mező üres | húzd rá a megfelelő gyerekobjektumot (18.3. pont) |
| `NullReferenceException` a `PlayerBurst` `Awake` vagy `Update` metódusában | nincs `Burst` nevű akció, vagy nem mentetted az akciókészletet | Input Actions Editor: a név `Burst`, **Save Asset** |
| A mana magától fogy, a tűzgolyó ikonja folyamatosan forog | a `&&` két oldala fel van cserélve | elöl a `WasPressedThisFrame()`, hátul a `TryUse()` |
| A mana fogy, de nem jön tűzgolyó, ha gyorsan váltogatod az ütést és a varázslatot | a mozdulat közben megnyomott gomb is fizet, a trigger pedig sorban áll | `IsFree()` a feltételbe (18.4. pont) |
| Az ütés vagy a varázslat soha nem indul el | az `IsName` más nevet kap, mint az `Actions` réteg üres állapota, vagy a réteg sorszáma nem 1 | az állapot neve `Empty` (12. fejezet); az Animator ablakban a `Base Layer` alatt az `Actions` a második |
| A tűzgolyó nem kerül manába | a `FireboltAbility` **Mana Cost** értéke 0, vagy a `Mana` component nincs a hősön | 18.2. és 18.3. pont |
| A tűzgolyó soha nem megy, az ikonja mindig szürke | az `Ability` nem találja a `Mana` componentet: nem a `Player` gyerekén van | a három képességobjektum a `Player` **gyereke** legyen |
| A mana nem töltődik vissza | a `_currentMana` típusa `int` lett, és a fordító hibája miatt `(int)` átalakítás került a sorba | legyen `float`, átalakítás nélkül (18.2. pont) |
| A manacsík nem mozdul | a **Fill** mezőbe az életcsík `Fill` objektuma került | a `ManaBar` alatti `Fill` kell |
| A manacsík piros, vagy a felirata HP | a másolat színét és szövegét nem írtad át | 18.4. pont, 4–5. lépés |
| A kék csík sebzéskor megugrik, mintha az életet mutatná | a másolaton rajta maradt a **Health Bar** component, és ugyanazt a `Fill` képet írja | távolítsd el (18.4. pont, 3. lépés) |
| Az **E** billentyűre semmi nem történik | nincs töltet (a **Start Embers** 0), vagy a Game nézet nincs fókuszban | próbához **Start Embers** `3`; kattints a Game nézetbe |
| A robbanás látszik, de nem sebez | a **Hit Layers** üres (*Nothing*) | *Default*, *Enemy* |
| A robbanás a hőst is megsebzi | a **Hit Layers** között ott a `Player` layer | vedd ki |
| `UnassignedReferenceException`: *The variable _effectPrefab … has not been assigned* | az **Effect Prefab** mező üres | húzd rá az `EmberBurstEffect` prefabot |
| Soha nem jön töltet | az `EmberReward` nincs a prefabon (csak a jelenet egy goblinján), vagy a hős tagje nem `Player` | **Overrides > Apply All**; a `Player` tagje a 4. fejezet óta `Player` |
| A pöttyök sötét narancssárgák, nem világítanak | a **Full Color** nem fehér | állítsd fehérre |
| A cooldown rétege mindig takarja az ikont | a `Cooldown` kép **Image Type** értéke nem *Filled*, vagy nincs **Source Image** | `Square`, *Filled*, *Radial 360* |
| A cooldown rétege csak az ikon közepét takarja | a `Cooldown` szélei nem `-12`, hanem `0` | **Left, Top, Right, Bottom:** `-12` |
| A három ikon ugyanazt a képességet mutatja | a másolatok **Ability** mezője a botütésen maradt | 18.9. pont, 7. lépés |
| Az ikon megrázkódik, de nincs hang | a **Denied Sound** üres, vagy a `HUD` gyökerén nincs Audio Source | 18.10. pont; a forrást a 16. fejezetben tettük a `HUD` objektumra |
| Az ikon a rázkódás után arrébb marad | a script a rázkódás végén nem teszi vissza a nyugalmi helyére | `_iconTransform.anchoredPosition = _restPosition;` |
| A szünetben az ikon megáll a rázkódás közepén | a script `Time.deltaTime` értékkel számol | `Time.unscaledDeltaTime` |
| Az **E** vagy a **W** billentyűre a régi dolog történik | az akciókészlet nincs mentve | Input Actions Editor: **Save Asset** |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.18` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.18).

---

# 19. fejezet: Tárgyak és inventory

A pályán eddig csak ellenségek és akadályok voltak: minden, amihez a hős hozzáért, ártani akart neki. Ebben a fejezetben megjelenik, amit **keresni** érdemes. Bájital, amely életet vagy manát ad vissza; érme, amely megmutatja az utat; kulcs, amely nélkül nem megy tovább a pálya. A hős táskát (inventory) kap, a HUD gyorssávot, a ládák és az ellenségek zsákmányt hagynak maguk után, a goblintábor elé pedig zárt kapu kerül. A kódban egy új fajta dolog jelenik meg: a **ScriptableObject**, amely nem a jelenetben él, hanem a Project ablakban, és egyetlen dolga, hogy adatot tartson.

**Új fogalmak:** tárgy (item), táska (inventory), rekesz (slot), köteg (stack), felvehető tárgy (pickup), ScriptableObject, `[CreateAssetMenu]`, adatvezérelt tervezés (data-driven design), egyszerű C# osztály (nem component), automatikus tulajdonság (auto-property), `OnValidate`, zsákmány (loot), zsákmánytábla (loot table), súlyozott véletlen, egész és tört osztás, több egyforma component egy GameObjecten, pénznem (currency), interakció (interaction), `IInteractable`, `Vector3.MoveTowards`, prefabpéldány felülírása (override) mint pályatervezési eszköz.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.18` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.18). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.18 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 19.1 Mit kér a terv?

A Cinderwood terve (GDD) a 3.5. pontjában írja le a táskát és a tárgyakat, a 3.6. pontjában azt, mivel mit lehet csinálni a pályán. A számok a hangolótáblában vannak (A.5).

| Tárgy | Fajta | Mit csinál? | Egy rekeszben |
|---|---|---|---|
| *Health Potion* (életital) | elhasználható | visszaadja az élet felét (5 életpont) | 5 |
| *Mana Potion* (manaital) | elhasználható | visszaadja a mana felét (25 mana) | 5 |
| *Iron Key* (vaskulcs) | kulcs | kinyit egy zárat, és elfogy | 3 |
| *Rune Shard* (rúnaszilánk) | küldetéstárgy | három kell a pálya kijáratához | 3 |
| *Coin* (érme) | számláló, nem foglal rekeszt | pontszám; száz érme egy életpontot ad | – |

A terv többi mondata:

- A táska **8 rekeszes**. Az egyforma tárgyak egy rekeszben gyűlnek, amíg el nem érik a határt.
- Az **első négy rekesz** a HUD-on is látszik (gyorssáv), és az **1–4** billentyűvel használható.
- A felvehető tárgyat a hős **érintésre** veszi fel.
- A zárt ajtóhoz oda kell állni, és megnyomni az **Interact** gombot; kulcs kell hozzá.

Ebből a fejezetből kimarad három dolog, mindegyik okkal. A **rúnaszilánk** és a kijárat a következő fejezeté (több pálya): amíg nincs hová továbbmenni, nincs mit kinyitnia. A **táska panelje** (mind a nyolc rekesz, szünettel) a menük fejezetében készül el; addig a gyorssáv négy rekesze bőven elég, mert háromféle tárgyunk lesz. A **kincsesláda** (*Chest*) pedig az interakció második példája lesz, miután az elsőt, a kaput megépítettük.

Mielőtt bármit írnánk, érdemes megnézni, **hányféle** dolgot kér a terv, mert a fejezet szerkezete ebből következik:

| Kérdés | Élet- és manaital, kulcs | Érme |
|---|---|---|
| Hol van, miután felvettük? | a táska egy rekeszében | sehol, csak egy szám nő |
| Hány lehet belőle? | rekeszenként 5 (a kulcsból 3) | akármennyi |
| Mit lehet vele kezdeni? | használni, vagy egy zár elkéri | (később: költeni) |

A bal oszlop három tárgya **ugyanúgy viselkedik**, csak az adataik mások: más a képük, a nevük, a hatásuk. A jobb oszlop más állat. Az előző fejezet „a töltet nem tárgy” döntése itt folytatódik: *az érme sem tárgy*. Ami a játékosnak egyformán „felvehető valami”, az a kódban két külön dolog lesz.

## 19.2 Az adatlap: ScriptableObject

Kezdjük a három egyformán viselkedő tárggyal. Hol legyen leírva, hogy az életital 5 életpontot ad, és öt fér belőle egy rekeszbe?

Az eddigi eszközeinkkel két válasz adódik, és egyik sem jó:

- **A felvehető tárgy prefabján.** Csakhogy miután a hős felvette, a prefab példánya megszűnik. A táskának és a HUD-nak akkor is tudnia kell a tárgy képét és hatását, amikor a tárgy már nincs a pályán.
- **A táska scriptjében**, egy nagy `switch` ágaiban. Ekkor minden új tárgyhoz kódot kell írni, és a tervező nem tud számot állítani az Inspectorban.

A Unity erre külön eszközt ad. A **ScriptableObject** olyan osztály, amelynek a példányai nem GameObjecten ülnek, hanem **assetként** élnek a Project ablakban, ugyanúgy, mint egy sprite vagy egy hangfájl. Nincs `Update` metódusa, nincs helye a jelenetben: mezői vannak, amelyeket az Inspectorban töltesz ki. Bárki hivatkozhat rá, és mindenki **ugyanazt az egy példányt** látja.

| | Component (`MonoBehaviour`) | Adatlap (`ScriptableObject`) |
|---|---|---|
| Hol él? | GameObjecten, a jelenetben vagy prefabban | a Project ablakban, fájlként |
| Hány van belőle? | ahány GameObjectre rátetted | fajtánként egy |
| Mire való? | viselkedés: figyel, mozgat, reagál | adat: leírja, milyen valami |
| Példa | `Health`, `Goblin` | „életital”, „vaskulcs” |

Először a tárgy **fajtája**. Három érték közül az egyik, ez `enum` (13. fejezet). Hozd létre a `Scripts` mappában (**Create > Scripting > Empty C# Script**), a neve `ItemType`:

```csharp
public enum ItemType
{
    Consumable,
    Key,
    Quest
}
```

Aztán az adatlap. Új script (lehet **MonoBehaviour Script** is, az ősosztályt úgyis átírjuk), a neve `ItemData`:

```csharp
using UnityEngine;

[CreateAssetMenu(fileName = "NewItem", menuName = "Cinderwood/Item")]
public class ItemData : ScriptableObject
{
    [SerializeField] private string _displayName;
    [SerializeField] private Sprite _icon;
    [SerializeField] private ItemType _type;
    [SerializeField] private int _maxStack = 1;
    [SerializeField] private int _healthRestored;
    [SerializeField] private int _manaRestored;

    public string DisplayName => _displayName;
    public Sprite Icon => _icon;
    public ItemType Type => _type;
    public int MaxStack => _maxStack;
    public int HealthRestored => _healthRestored;
    public int ManaRestored => _manaRestored;
}
```

- **`: ScriptableObject`** áll a `MonoBehaviour` helyén. Ettől az osztály nem tehető GameObjectre (az **Add Component** listájában nincs is ott), cserébe asset készíthető belőle.
- **`[CreateAssetMenu]`** új sort tesz a Project ablak **Create** menüjébe. A `menuName` a menü útvonala (a perjel almenüt nyit), a `fileName` az új fájl javasolt neve.
- **Csak olvasható tulajdonságok.** A mezők privátak, kívülről csak olvasni lehet őket. Ez itt fontosabb, mint máshol: az adatlap **közös**. Ha egy script játék közben átírná az életital `HealthRestored` értékét, az a pálya összes életitalára, a táskára és a HUD-ra egyszerre hatna.
- **Nincs benne `Use()` metódus.** Az adatlap leírja, mit ad a tárgy; hogy ezt ki és mikor váltja be, azt a hős scriptje dönti el (19.6. pont). Az adat és a viselkedés külön marad.

A tárgyak képei saját rajzok (16 × 16 képpont, az érme 8 × 8, a kapu 16 × 80). A mintaprojekt [`Assets/_Project/Sprites`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.19/Assets/_Project/Sprites) mappájából töltheted le őket: `HealthPotion.png`, `ManaPotion.png`, `IronKey.png`, `Coin.png`, `Gate.png`.

<p class="figure"><img class="shot" src="img/ch19-icons.png" alt="Öt képpontrajz nagyítva: piros folyadékkal teli gömbölyű üveg, kék folyadékkal teli üveg, szürke vaskulcs, aranyérme, és két hegyes végű gerendából álló magas fakapu három vaspánttal és zárral" width="560"></p>

Az életital, a manaital, a kulcs, az érme és a kapu.

1. Másold az öt képet az `Assets/_Project/Sprites` mappába.
2. Jelöld ki mind az ötöt, és az Inspectorban: **Texture Type** *Sprite (2D and UI)*, **Sprite Mode** *Single*, **Pixels Per Unit** `16`, **Filter Mode** *Point (no filter)*, **Compression** *None*; **Apply**. (A 16-os érték a csempéké: így egy képpont a tárgyon ugyanakkora, mint a talajon.)
3. Jelöld ki külön a `Gate` képet: **Pivot** *Bottom*; **Apply**. (A kaput a talpánál fogva tesszük majd a talajra, ahogy a 17. fejezet díszeit.)
4. A Project ablakban hozd létre az `Assets/_Project/Items` mappát.
5. Jobb gomb az `Items` mappán: **Create > Cinderwood > Item**. A neve legyen `HealthPotion`.
6. Töltsd ki az Inspectorban, aztán készítsd el ugyanígy a másik kettőt:

| Asset | Display Name | Icon | Type | Max Stack | Health Restored | Mana Restored |
|---|---|---|---|---|---|---|
| `HealthPotion` | `Health Potion` | `HealthPotion` | *Consumable* | `5` | `5` | `0` |
| `ManaPotion` | `Mana Potion` | `ManaPotion` | *Consumable* | `5` | `0` | `25` |
| `IronKey` | `Iron Key` | `IronKey` | *Key* | `3` | `0` | `0` |

<p class="figure"><img class="shot" src="img/ch19-item-asset.png" alt="Az Inspector a kijelölt HealthPotion assettel: Display Name Health Potion, Icon HealthPotion, Type Consumable, Max Stack 5, Health Restored 5, Mana Restored 0" width="400"></p>

Három fájl lett az `Items` mappában, kód nélkül. Egy negyedik tárgyhoz (mondjuk egy nagyobb életitalhoz) megint csak egy jobb kattintás és hat mező kell. Ezt hívják **adatvezérelt** (data-driven) tervezésnek: a játék tartalma adatként bővül, nem kódként.

> **Az adatlap megjegyzi, amit Play közben írsz bele.** Az 1. fejezet óta tudod, hogy a Play módban a jelenet objektumain átírt érték a leállításkor **visszaáll**. A ScriptableObject asset, nem jelenetbeli objektum: amit Play közben az Inspectorában átírsz, az **megmarad**. Hangoláskor ez kényelmes, véletlenül viszont így lesz az életitalból 500 életpontos csodaszer. A mezőket ezért is zártuk el a kód elől.

## 19.3 A táska

A táska rekeszek sora. Egy rekeszről két dolgot kell tudni: **melyik tárgy** van benne, és **hány darab**. Ez a kettő összetartozik, ezért kap egy saját kis osztályt. Új script (**Empty C# Script**), a neve `ItemStack`:

```csharp
public class ItemStack
{
    public ItemStack(ItemData item, int count)
    {
        Item = item;
        Count = count;
    }

    public ItemData Item { get; }

    public int Count { get; set; }
}
```

- **Se `MonoBehaviour`, se `ScriptableObject`.** Ez egy közönséges C# osztály, olyan, amilyet konzolos programban is írnál. Nem kerül GameObjectre, nem lesz belőle asset; a táska hozza létre a `new` szóval, amikor kell, és a memóriában él, amíg a táska hivatkozik rá. A Unityben nem minden osztály component.
- **Konstruktor:** a `new ItemStack(item, 1)` hívásnál fut le, és beállítja a két értéket.
- **`{ get; }` és `{ get; set; }`** automatikus tulajdonság (auto-property): a fordító maga készíti el mögé a mezőt. Az `Item` csak a konstruktorban kaphat értéket (egy köteg tárgya nem cserélődik ki), a `Count` bármikor változhat.

Most a táska. Új **MonoBehaviour Script**, a neve `Inventory`:

```csharp
using System;
using UnityEngine;

public class Inventory : MonoBehaviour
{
    [SerializeField] private int _size = 8;

    private ItemStack[] _slots;

    public event Action Changed;

    public int Size => _size;

    private void Awake()
    {
        _slots = new ItemStack[_size];
    }

    public ItemStack GetSlot(int index)
    {
        if (index < 0 || index >= _slots.Length)
        {
            return null;
        }

        return _slots[index];
    }

    public bool TryAdd(ItemData item)
    {
        for (int i = 0; i < _slots.Length; i++)
        {
            ItemStack stack = _slots[i];

            if (stack != null && stack.Item == item && stack.Count < item.MaxStack)
            {
                stack.Count++;
                OnChanged();
                return true;
            }
        }

        for (int i = 0; i < _slots.Length; i++)
        {
            if (_slots[i] == null)
            {
                _slots[i] = new ItemStack(item, 1);
                OnChanged();
                return true;
            }
        }

        return false;
    }

    public bool TryRemove(ItemData item)
    {
        for (int i = 0; i < _slots.Length; i++)
        {
            if (_slots[i] != null && _slots[i].Item == item)
            {
                RemoveAt(i);
                return true;
            }
        }

        return false;
    }

    public void RemoveAt(int index)
    {
        ItemStack stack = GetSlot(index);

        if (stack == null)
        {
            return;
        }

        stack.Count--;

        if (stack.Count <= 0)
        {
            _slots[index] = null;
        }

        OnChanged();
    }

    private void OnChanged()
    {
        Changed?.Invoke();
    }
}
```

- **A szerkezet a régi:** számon tart, és eseménnyel szól, ha változott (`Health`, `Mana`, `Embers`). Hogy a változás hol látszik, azt megint a feliratkozó dönti el.
- **`new ItemStack[_size]`** nyolc rekeszt foglal, és mindegyik értéke `null`. A tömb elemei hivatkozások; amíg nem teszünk beléjük köteget, nem mutatnak semmire. **Az üres rekesz jele a `null`**, ezért kell minden használat előtt megnézni (`stack != null`).
- **A `TryAdd` kétszer megy végig a rekeszeken.** Először olyan köteget keres, amelyben már ez a tárgy van, és még fér bele. Csak ha ilyen nincs, akkor kezd új köteget az első üres rekeszben. Ha fordítva csinálná, a második életital új rekeszbe kerülne, hiába van hely az első mellett.
- **`stack.Item == item`** azt kérdezi, hogy a két hivatkozás **ugyanarra az assetre** mutat-e. Ezért működik a kötegelés: a pálya összes életitala ugyanarra az egy `HealthPotion` adatlapra hivatkozik.
- **A feltétel sorrendje** megint számít (18.3. pont): a `stack != null` áll elöl. Ha a rekesz üres, a `&&` rövidzára miatt a `stack.Item` már ki sem értékelődik; fordított sorrendben `NullReferenceException` lenne.
- **`TryRemove` és `RemoveAt`:** az első tárgy szerint keres (a kapu így kér majd kulcsot), a második rekesz szerint vesz ki (a gyorssáv gombja így fogyaszt). A `TryRemove` a `RemoveAt` hívásával végzi el a munkát, hogy a „ha elfogyott, a rekesz kiürül” szabály csak egy helyen legyen leírva.
- **Ha a táska tele van,** a `TryAdd` hamisat ad vissza, és semmi nem változik. A hívó dolga eldönteni, mi legyen ilyenkor.

1. Nyisd meg a `Player` prefabot, és **Add Component > Inventory**. A **Size** maradjon `8`.

A táskát most még semmi nem tölti, és semmi nem mutatja. A `_slots` tömb az Inspector Debug módjában (11. fejezet) sem látszik: a Unity csak azt tudja megmutatni, amit menteni is tud, a közönséges C# osztály pedig nem ilyen. A következő két pont után a HUD lesz az ablakunk a táskára.

## 19.4 Felvehető tárgy

A felvehető tárgy (pickup) egy kép a pályán, körülötte egy trigger. Ha a hős belesétál, a tárgy a táskába kerül, a kép pedig eltűnik.

### Saját layer

Mielőtt megépítenénk, gondold végig, **ki mindenki** érhet hozzá egy triggerhez a pályán. A tűzgolyó `OnTriggerEnter2D` metódusa (8. fejezet) mindenre felrobban, amihez hozzáér. A goblin falfigyelője (13. fejezet) mindent akadálynak lát a `Default` layeren. Ha az érme a `Default` layerre kerülne, a tűzgolyó felrobbanna rajta, a goblin pedig megfordulna előtte.

A megoldás ugyanaz, mint a 13. fejezetben az ellenségeknél: a felvehető dolgok **saját layert** kapnak, és a mátrixban megmondjuk, kivel találkozhatnak.

1. **Edit > Project Settings > Tags and Layers:** a **User Layer 11** neve legyen `Pickup`.
2. A **Physics 2D** oldal **Layer Collision Matrix** fülén a `Pickup` sorában és oszlopában **egyetlen pipa** maradjon: a `Player`. A többit vedd ki (a `Pickup` / `Pickup` párét is).

<p class="figure"><img class="shot" src="img/ch19-layer-matrix.png" alt="A Layer Collision Matrix: a bal szélső Pickup oszlopban egyetlen pipa áll, a Player sorában; a Pickup sor egyetlen négyzete üres" width="400"></p>

Ezzel a felvehető tárgy a fizika számára csak a hősnek létezik. A tűzgolyó, a spóra, a goblin és a láda átmegy rajta, mintha ott sem volna.

### A script

Új script, a neve `ItemPickup`:

```csharp
using UnityEngine;

[RequireComponent(typeof(SpriteRenderer))]
[RequireComponent(typeof(CircleCollider2D))]
public class ItemPickup : MonoBehaviour
{
    [SerializeField] private ItemData _item;
    [SerializeField] private AudioClip _pickupSound;
    [SerializeField] private OneShotSound _soundPrefab;

    private void OnValidate()
    {
        if (_item != null)
        {
            GetComponent<SpriteRenderer>().sprite = _item.Icon;
        }
    }

    private void OnTriggerEnter2D(Collider2D other)
    {
        if (!other.TryGetComponent(out Inventory inventory))
        {
            return;
        }

        if (!inventory.TryAdd(_item))
        {
            return;
        }

        if (_pickupSound != null)
        {
            OneShotSound sound = Instantiate(_soundPrefab, transform.position, Quaternion.identity);
            sound.Play(_pickupSound);
        }

        Destroy(gameObject);
    }
}
```

- **Egyetlen mező mondja meg, mi ez:** az `_item`. A script nem tudja, hogy életitalt vagy kulcsot tart; odaadja az adatlapot annak, aki felveszi.
- **`TryGetComponent(out Inventory …)`** (11. fejezet): a tárgyat az veheti fel, **akinek táskája van**. Nem kérdezzük, hogy hős-e; ha egyszer egy társ vagy egy tolvaj goblin kap táskát, ő is fel tudja venni.
- **Ha a `TryAdd` hamis** (tele a táska), a metódus visszatér, és a tárgy a helyén marad. A játékos visszajöhet érte.
- **A hang** a 16. fejezet `OneShotSound` prefabján szól, mert a tárgy a következő sorban megszűnik, és vele együtt elnémulna a saját hangja is.
- **`OnValidate`** új üzenet. A Unity a **szerkesztőben** hívja meg, valahányszor a component egy mezője megváltozik az Inspectorban (és amikor a script betöltődik). Itt arra használjuk, hogy a kép kövesse az adatlapot: amint behúzol egy tárgyat az **Item** mezőbe, a Sprite Renderer képe az adatlap ikonja lesz. A kész játékban ez a metódus soha nem fut le.

### A prefab

1. A Hierarchyben **Create Empty**, a neve `HealthPotionPickup`. A **Layer** legyen `Pickup`.
2. **Add Component > Sprite Renderer.** A **Sorting Layer** `Foreground`, az **Order in Layer** `2`. A 17. fejezet óta az előtér fái és bokrai a `Foreground` layeren állnak, a hős **előtt**. Ha a tárgy a `World` layeren maradna, egy lombkorona vagy egy bokor eltakarná; a mintaprojekt első változatában hat tárgy így tűnt el részben vagy egészen. Amit fel lehet venni, annak mindig látszania kell: ezért kerül a legelső rétegre, a díszek elé.
3. **Add Component > Circle Collider 2D.** **Is Trigger** bepipálva, a **Radius** `0.4`.
4. **Add Component > Item Pickup.** Az **Item** mezőbe húzd a `HealthPotion` adatlapot: a jelenetben megjelenik az üveg. **Pickup Sound:** `handleSmallLeather`, **Sound Prefab:** a `OneShotSound` prefab.
5. Húzd az objektumot a `Prefabs` mappába, a jelenetből pedig töröld.
6. A Project ablakban másold le a prefabot kétszer (**Ctrl+D**): `ManaPotionPickup` és `IronKeyPickup`. Mindkettőn csak az **Item** mezőt kell átírni (`ManaPotion`, illetve `IronKey`): a kép magától követi.

<p class="figure"><img class="shot" src="img/ch19-pickup-prefab.png" alt="A HealthPotionPickup prefab Inspectora: Layer Pickup; Sprite Renderer a HealthPotion képpel, Sorting Layer Foreground, Order in Layer 2; Circle Collider 2D, Is Trigger bepipálva, Radius 0.4; Item Pickup component, Item HealthPotion, Pickup Sound handleSmallLeather, Sound Prefab OneShotSound" width="400"></p>

A hang a Kenney *RPG Audio* csomagjából való (16. fejezet); másold a `handleSmallLeather.ogg` fájlt az `Assets/ThirdParty/KenneyRpgAudio` mappába. Ugyaninnen kell majd a `handleCoins.ogg`, a `metalLatch.ogg` és a `doorOpen_2.ogg`, a *Digital Audio* csomagból pedig a `powerUp2.ogg` (az `Assets/ThirdParty/KenneyDigitalAudio` mappába): most egyszerre bemásolhatod mindet.

7. A Hierarchyben a `Level` alatt hozz létre egy üres `Pickups` objektumot, és tegyél alá négy bájitalt. A magasság a talaj fölött 0,6 unit, hogy a tárgy ne a földön heverjen:

| Objektum | Prefab | Position X | Y | Hol van? |
|---|---|---|---|---|
| `HealthPotion_A` | `HealthPotionPickup` | `49.5` | `1.6` | a szakadék túloldalán, jutalom az ugrásért |
| `HealthPotion_B` | `HealthPotionPickup` | `72.5` | `5.6` | a fennsíkon, a tüskés árok után |
| `ManaPotion_A` | `ManaPotionPickup` | `88.5` | `0.6` | a gombás párkány előtt |
| `ManaPotion_B` | `ManaPotionPickup` | `120.5` | `0.6` | a szurdok után |

Play: sétálj az első életitalhoz. Az üveg eltűnik, a hang megszólal. Lőj egy tűzgolyót a következő felé: átrepül rajta.

**Miért éppen oda kerültek?** A bájital nem dísz: üzenet a játékosnak. A szakadék utáni életital azt mondja, „jól csináltad”; a párkány előtti manaital azt, „itt lőni kell majd”. Ahová tárgyat teszel, oda a játékos el fog menni: a tárgy a pályatervező mutatóujja.

## 19.5 A gyorssáv

A táska első négy rekesze a HUD bal alsó sarkában látszik, a képességsáv párjaként. Egy rekesz három rétegből áll, és nagyon hasonlít a képességsáv egy ikonjára (18.9. pont):

```
HUD
└── ItemBar                 üres, ez a sáv helye
    └── ItemSlot1           Image: kékesszürke négyzet, ez az ikon háttere
        ├── Icon            Image: a tárgy képe
        ├── Key             szöveg: a billentyű száma
        └── Count           szöveg: a darabszám
```

1. Jobb gomb a `HUD` objektumon: **Create Empty**, a neve `ItemBar`. Anchor Presets, **Shift** lenyomva: **bottom / left**. **Pos X** `40`, **Pos Y** `40`, **Width** `400`, **Height** `88`.
2. Jobb gomb az `ItemBar` objektumon: **UI (Canvas) > Image**, a neve `ItemSlot1`. Anchor Presets, **Shift** lenyomva: **bottom / left**; **Pos X** `0`, **Pos Y** `0`, **Width** és **Height** `88`. **Source Image:** `Square`, **Color:** `39405E`, **A** `235`; a **Raycast Target** pipáját vedd ki.
3. Jobb gomb az `ItemSlot1` objektumon: **UI (Canvas) > Image**, a neve `Icon`. Anchor Presets, **Alt** lenyomva: **stretch / stretch**; a **Left, Top, Right, Bottom** mind `12`. A **Raycast Target** pipáját vedd ki. A component neve melletti pipát vedd ki: az `Icon` **kikapcsolva** indul, mert az üres rekeszben nincs mit mutatnia.
4. Jobb gomb az `ItemSlot1` objektumon: **UI (Canvas) > Text - TextMeshPro**, a neve `Key`. Anchor Presets, **Shift** lenyomva: **top / left**; **Pos X** `6`, **Pos Y** `-2`, **Width** `24`, **Height** `26`. A szövege `1`, **Font Size** `18`, **Alignment** bal és felső, a színe világosszürke (`CCD1E6`).
5. Még egy szöveg, a neve `Count`. Anchor Presets, **Shift** lenyomva: **bottom / right**; **Pos X** `-6`, **Pos Y** `2`, **Width** `44`, **Height** `30`. A szövege **üres**, **Font Size** `24`, **Alignment** jobb és alsó, a színe fehér.

A script, a neve `ItemSlotView`:

```csharp
using TMPro;
using UnityEngine;
using UnityEngine.UI;

public class ItemSlotView : MonoBehaviour
{
    [SerializeField] private Inventory _inventory;
    [SerializeField] private int _slotIndex;
    [SerializeField] private Image _icon;
    [SerializeField] private TMP_Text _countLabel;

    private void OnEnable()
    {
        _inventory.Changed += Inventory_Changed;
    }

    private void OnDisable()
    {
        _inventory.Changed -= Inventory_Changed;
    }

    private void Start()
    {
        Refresh();
    }

    private void Inventory_Changed()
    {
        Refresh();
    }

    private void Refresh()
    {
        ItemStack stack = _inventory.GetSlot(_slotIndex);

        if (stack == null)
        {
            _icon.enabled = false;
            _countLabel.text = "";
            return;
        }

        _icon.enabled = true;
        _icon.sprite = stack.Item.Icon;

        if (stack.Count > 1)
        {
            _countLabel.text = stack.Count.ToString();
        }
        else
        {
            _countLabel.text = "";
        }
    }
}
```

- **Ugyanaz a váz, mint a `ManaBar` scripté:** feliratkozik, induláskor egyszer kirajzol, és minden változáskor újra. Ez a rekesz **esemény**re frissül, nem képkockánként: a táska ritkán változik, és amikor változik, szól (a 18.9. pont szabálya).
- **`_slotIndex`:** a rekesz sorszáma 0-tól indul, ahogy a tömbé. Az `1` billentyűhöz a `0.` rekesz tartozik.
- **A kép innen is az adatlapból jön:** `stack.Item.Icon`. A pályán heverő tárgy és a HUD rekesze ugyanazt az egy mezőt olvassa.
- **Egyetlen darabnál nincs szám.** A kép maga jelenti az egyet; a „1” felirat csak zaj lenne.
- **A nézet (view)** szó a nevében azt jelzi, hogy ez a script csak **mutat**: a táskába nem nyúl bele.

6. Az `ItemSlot1` objektumon: **Add Component > Item Slot View.** **Slot Index** `0`, **Icon:** az `Icon` objektum, **Count Label:** a `Count` objektum.
7. Másold le az `ItemSlot1` objektumot háromszor (**Ctrl+D**):

| Név | Pos X | Slot Index | A `Key` szövege |
|---|---|---|---|
| `ItemSlot2` | `104` | `1` | `2` |
| `ItemSlot3` | `208` | `2` | `3` |
| `ItemSlot4` | `312` | `3` | `4` |

<p class="figure"><img class="shot" src="img/ch19-hud-hierarchy.png" alt="A Hierarchy részlete: a HUD alatt az ItemBar, benne ItemSlot1 lenyitva (Icon, Key, Count), alatta ItemSlot2, ItemSlot3, ItemSlot4; a kép alján a 19.7. pontban elkészülő CoinCounter az Icon és a Label gyerekével" width="360"></p>

A képen már ott a `CoinCounter` is: az a 19.7. pontban készül el.

8. A `HUD` gyökerén: **Overrides > Apply All.**
9. Jelöld ki a négy rekeszt egyszerre (a jelenetben, nem a prefabban), és az **Inventory** mezőbe húzd a `Player` objektumot. Ez a kötés a jelenet eltérése marad, ahogy az életcsíké és a manacsíké.

Play: vedd fel az első életitalt. A bal alsó rekeszben megjelenik az üveg. A másodiknál a jobb alsó sarkába `2` kerül. A manaital a második rekeszbe megy.

## 19.6 Bájital: a tárgy használata

A tárgy a táskában van; most hasznát is vesszük. Az életital életet ad, a manaital manát, tehát a `Health` és a `Mana` scriptnek tudnia kell **visszaadni** is, nem csak elvenni.

### Gyógyulás

A `Health` scriptbe, a `TakeDamage` után:

```csharp
    public bool TryHeal(int amount)
    {
        if (IsDead || _currentHealth >= _maxHealth)
        {
            return false;
        }

        _currentHealth = Mathf.Min(_currentHealth + amount, _maxHealth);
        OnHealthChanged();
        return true;
    }
```

A `Mana` scriptbe, a `TrySpend` után:

```csharp
    public bool TryRestore(int amount)
    {
        if (_currentMana >= _maxMana)
        {
            return false;
        }

        _currentMana = Mathf.Min(_currentMana + amount, _maxMana);
        OnManaChanged();
        return true;
    }
```

Megint a `Try…` minta (18.2. pont): a metódus megpróbálja, és megmondja, sikerült-e. A hamis itt azt jelenti: **nem volt mit visszaadni**, az érték már a maximumon állt (vagy a hős halott). Ezt a választ mindjárt fel is használjuk. A `Mathf.Min` gondoskodik róla, hogy a gyógyulás ne lépje túl a maximumot.

### Négy új akció

A terv 7. pontja szerint a gyorssáv négy rekeszét az **1–4** billentyű használja. A projekt akciókészletében viszont az `1` és a `2` billentyű már foglalt: a sablonból örökölt `Previous` és `Next` akcióé, amelyeket soha nem használtunk.

1. Nyisd meg az akciókészletet (az `Assets/Settings/InputSystem_Actions` eszközre duplán kattintva), a `Player` action mapet.
2. Töröld a `Previous` és a `Next` akciót (jobb gomb az akción: **Delete**).
3. Az **Actions** oszlop fejlécében **+**: az új akció neve `Item1`, **Action Type:** *Button*. A kötése: **Path:** `1 [Keyboard]`, control scheme **Keyboard&Mouse**.
4. Ugyanígy az `Item2`, `Item3`, `Item4` akció a `2`, `3`, `4` billentyűvel.
5. **Save Asset**, és csukd be az ablakot.

<p class="figure"><img class="shot" src="img/ch19-input-actions.jpg" alt="Az Input Actions Editor: a Player action map akciói között már nincs Previous és Next; a lista végén Item1, Item2, Item3, Item4, az Item1 lenyitva, a kötése 1 [Keyboard]" width="747"></p>

Gamepad-kötés most nem kerül rájuk. A terv a D-padet adja a tárgyaknak, de csak nyitott táskapanel mellett, mert játék közben a D-pad a mozgásé. A panel a 22. fejezetben készül el; kontrollerrel onnan lehet majd tárgyat használni.

> **Rendrakás menet közben.** A sablon akciói közül a `Look`, a `Crouch` és a `Sprint` is használatlan. Ezek maradnak: nem foglalnak olyan billentyűt, amely kellene, és a guggolás még jöhet. Amit viszont törölsz, azt előbb keresd meg a kódban (a Visual Studio **Find in Files** parancsa, *Ctrl+Shift+F*): ha egy script `FindAction("Previous")` hívással kérné, a törlés után `null` értéket kapna.

### A script

Új script a hősre, a neve `PlayerItems`:

```csharp
using UnityEngine;
using UnityEngine.InputSystem;

[RequireComponent(typeof(Inventory))]
[RequireComponent(typeof(Health))]
[RequireComponent(typeof(Mana))]
[RequireComponent(typeof(AudioSource))]
public class PlayerItems : MonoBehaviour
{
    [SerializeField] private int _quickSlots = 4;
    [SerializeField] private AudioClip _useSound;

    private Inventory _inventory;
    private Health _health;
    private Mana _mana;
    private AudioSource _source;
    private InputAction[] _itemActions;

    private void Awake()
    {
        _inventory = GetComponent<Inventory>();
        _health = GetComponent<Health>();
        _mana = GetComponent<Mana>();
        _source = GetComponent<AudioSource>();

        _itemActions = new InputAction[_quickSlots];

        for (int i = 0; i < _itemActions.Length; i++)
        {
            _itemActions[i] = InputSystem.actions.FindAction("Item" + (i + 1));
        }
    }

    private void Update()
    {
        for (int i = 0; i < _itemActions.Length; i++)
        {
            if (_itemActions[i].WasPressedThisFrame())
            {
                Use(i);
            }
        }
    }

    private void Use(int index)
    {
        ItemStack stack = _inventory.GetSlot(index);

        if (stack == null || stack.Item.Type != ItemType.Consumable)
        {
            return;
        }

        ItemData item = stack.Item;

        bool healed = item.HealthRestored > 0 && _health.TryHeal(item.HealthRestored);
        bool restored = item.ManaRestored > 0 && _mana.TryRestore(item.ManaRestored);

        if (!healed && !restored)
        {
            return;
        }

        _inventory.RemoveAt(index);

        if (_useSound != null)
        {
            _source.PlayOneShot(_useSound);
        }
    }
}
```

- **Négy akció, egy tömb.** Négy külön mező és négy `if` helyett a négy akció egy tömbbe kerül, és ciklus megy végig rajtuk. A név összerakása: `"Item" + (i + 1)`. A zárójel kell: nélküle a `"Item" + i + 1` a nulladik körben `Item01` lenne, mert a szöveghez adott szám szöveggé válik.
- **A tömb indexe egyben a rekesz sorszáma:** az `Item1` akció a `0.` rekeszt használja.
- **Csak az elhasználható tárgy használható.** A kulcsra a gomb nem hat: azt a zár kéri majd el.
- **A script a tárgy adataiból dolgozik,** nem a nevéből. Nincs benne `if (item == healthPotion)`. Egy új bájital, amely életet **és** manát is ad, kód nélkül működne: csak ki kell tölteni mindkét mezőt.
- **Miért két külön sor a két hatás?** Kézenfekvő volna egy feltételbe írni őket: `if (TryHeal(…) || TryRestore(…))`. Csakhogy a `||` is rövidzáras: ha a bal oldal igaz, a jobb oldal **le sem fut**. A kettős bájital életet adna, manát nem. A 18. fejezetben a rövidzár védett meg egy hibától; itt ő maga okozná. Ezért fut le mindkét próba a saját sorában, és a feltétel már csak az eredményüket nézi.
- **Ha a tárgy semmit nem adna, nem fogy el.** Teli élettel az életital a táskában marad: a `TryHeal` hamisat ad, a metódus visszatér. Ezért volt érdemes a gyógyítást is `Try…` formában megírni.

1. A `Player` prefabon: **Add Component > Player Items.** **Use Sound:** `powerUp2`.
2. Egészítsd ki a `PlayerDeath` scriptet, ahogy a 18.7. pontban a robbanásnál: új mező, egy sor az `Awake` metódusban, egy a `Health_Died` metódusban.

```csharp
    private PlayerItems _items;
```

```csharp
        _items = GetComponent<PlayerItems>();
```

```csharp
        _items.enabled = false;
```

Play: vedd fel az életitalt, és nyomd meg az **1** billentyűt. Semmi nem történik: az élet teli van, az ital megmarad. Sétálj bele egy tüskébe, aztán nyomd meg újra: az életcsík visszanő, a rekesz kiürül.

> **Mikor igyon a játékos?** Az életital **fél** életcsíkot ad. Aki egyetlen hiányzó életpontnál issza meg, az négyet elpazarol; aki túl sokáig vár, az meghal, teli táskával. Ez a feszültség a bájital lényege, és két szám hangolja: mennyit ad, és mennyi van belőle a pályán. A terv hangolótáblájában (A.5) mindkettő „(T)” jelű.

## 19.7 Érmék

Az érme a 19.1. pont táblázatának jobb oszlopa: nem foglal rekeszt, nincs határa, és (egyelőre) nem lehet semmire használni. Egyetlen szám, amely nő. Ehhez nem kell táska és adatlap; elég egy **erszény**.

Új script a hősre, a neve `Wallet`:

```csharp
using System;
using UnityEngine;

public class Wallet : MonoBehaviour
{
    private int _coins;

    public event Action CoinsChanged;

    public int Coins => _coins;

    public void Add(int amount)
    {
        _coins += amount;
        OnCoinsChanged();
    }

    private void OnCoinsChanged()
    {
        CoinsChanged?.Invoke();
    }
}
```

És a felvehető érme, a neve `CoinPickup`:

```csharp
using UnityEngine;

[RequireComponent(typeof(CircleCollider2D))]
public class CoinPickup : MonoBehaviour
{
    [SerializeField] private int _value = 1;
    [SerializeField] private AudioClip _pickupSound;
    [SerializeField] private OneShotSound _soundPrefab;

    private void OnTriggerEnter2D(Collider2D other)
    {
        if (!other.TryGetComponent(out Wallet wallet))
        {
            return;
        }

        wallet.Add(_value);

        if (_pickupSound != null)
        {
            OneShotSound sound = Instantiate(_soundPrefab, transform.position, Quaternion.identity);
            sound.Play(_pickupSound);
        }

        Destroy(gameObject);
    }
}
```

A `CoinPickup` az `ItemPickup` testvére: ugyanaz a trigger, ugyanaz a hang, ugyanaz a `Destroy`. A különbség a közepén van: nem táskát keres, hanem erszényt, és nem kérdez, hanem ad (az erszény soha nincs tele).

> **Ez nem ismétlés?** De, részben az. A két script váza egyforma, és a 18. fejezet éppen az ilyen ismétlést szüntette meg az `Ability` scripttel. Ott viszont három helyen állt ugyanaz, és egy negyedik is jött volna. Itt kettő van, és a közös rész tíz sor. A közös ős (egy `Pickup` alaposztály, amelyből mindkettő származik) megoldás volna, de egy új nyelvi eszközt hozna be tíz sor megspórolásáért. A szabály, amelyet a 18.4. pontban is követtünk: **kettőnél még nem, a harmadiknál igen.**

1. A `Player` prefabon: **Add Component > Wallet.**
2. A Project ablakban másold le a `HealthPotionPickup` prefabot (**Ctrl+D**), a neve `CoinPickup`. Nyisd meg.
3. Az **Item Pickup** componentet távolítsd el, a helyére **Add Component > Coin Pickup**: **Value** `1`, **Pickup Sound:** `handleCoins`, **Sound Prefab:** `OneShotSound`.
4. A Sprite Renderer **Sprite** mezőjébe húzd a `Coin` képet (itt nincs adatlap, amely beállítaná), a collider **Radius** értéke legyen `0.3`.

### Az érme mint útjelző

Az érme a pályatervező legolcsóbb eszköze. Nem ad semmit, mégis mindenki felveszi; ezért arra való, hogy **megmutassa, merre érdemes menni**, és hogyan.

5. Tegyél 22 érmét a `Pickups` alá. A talajon állók a felszín fölött 0,75 unittal lebegnek:

| Hol? | Position X | Y | Mit mond a játékosnak? |
|---|---|---|---|
| az indulás után | `8.5`, `9.5`, `10.5` | `0.75` | „ezt fel lehet venni” |
| az első gödörben | `14.5`, `15.5`, `16.5` | `-1.25` | „ide le lehet menni, nem csapda” |
| a szakadék fölött | `45.5`, `46.5`, `47.5` | `3.6`, `4.1`, `4` | az ugrás íve |
| a tüskés árok platformjain | `54.5`, `58.5`, `62.5` | `2.75`, `3.75`, `4.75` | „a következő platform ott van” |
| a fennsíkon | `68.5`, `69.5`, `70.5` | `5.75` | pihenő a nehéz rész után |
| a hídon | `108.5`, `109.5`, `110.5`, `111.5` | `0.75` | „a híd elbír” |
| a portáldombon | `132.5`, `133.5`, `134.5` | `2.75` | „erre van a vége” |

A szakadék fölötti három érme a legbeszédesebb: **ív**ben állnak, a középső a legmagasabban. Aki fel akarja venni mindet, az pontosan azt az ugrást csinálja, amellyel át lehet jutni. Az érmék megtanítják az ugrást, mielőtt a játékos elrontaná.

> **Az ívet nem kitalálni kell, hanem kipróbálni.** A mintaprojekt első változatában a három érme szép szimmetrikus ívben állt (`2.8`, `3.3`, `2.8`), és a harmadik minden ugrásnál kimaradt: a hős ekkor még magasan jár, és átrepül fölötte. A mostani számok mérésből valók: négy elrugaszkodási pontról, rövid és hosszú ugrással is mindhárom érme felvehető. Az ív azért nem szimmetrikus, mert a hős nem a szakadék közepe fölött jár a legmagasabban: a szakadék széle előtt rugaszkodik el, és az ugrás tetőpontja a harmadik érme táján van. Mindhárom érme a **felszálló** ágon áll. Ha érmével ugrást rajzolsz, ugord végig néhányszor.

### A számláló

A terv 9.1. pontjának rajzán az érmék száma a jobb felső sarokban áll.

6. Jobb gomb a `HUD` objektumon: **UI (Canvas) > Image**, a neve `CoinCounter`. Anchor Presets, **Shift** lenyomva: **top / right**; **Pos X** `-40`, **Pos Y** `-40`, **Width** `150`, **Height** `44`. **Source Image:** `Square`, **Color:** `1B1522`, **A** `220` (ugyanaz a sötét lap, mint a töltetjelzőé).
7. A gyereke egy **Image**, a neve `Icon`: Anchor Presets, **Shift** lenyomva: **middle / left**; **Pos X** `8`, **Width** és **Height** `32`; **Source Image:** `Coin`.
8. A másik gyereke egy **Text - TextMeshPro**, a neve `Label`: Anchor Presets, **Shift** lenyomva: **middle / right**; **Pos X** `-10`, **Width** `96`, **Height** `40`. A szövege `0`, **Font Size** `28`, **Alignment** jobb és középső.

A script, a neve `CoinCounter`:

```csharp
using TMPro;
using UnityEngine;

public class CoinCounter : MonoBehaviour
{
    [SerializeField] private Wallet _wallet;
    [SerializeField] private TMP_Text _label;

    private void OnEnable()
    {
        _wallet.CoinsChanged += Wallet_CoinsChanged;
    }

    private void OnDisable()
    {
        _wallet.CoinsChanged -= Wallet_CoinsChanged;
    }

    private void Start()
    {
        Refresh();
    }

    private void Wallet_CoinsChanged()
    {
        Refresh();
    }

    private void Refresh()
    {
        _label.text = _wallet.Coins.ToString();
    }
}
```

9. A `CoinCounter` objektumon: **Add Component > Coin Counter**, **Label:** a `Label` objektum. **Overrides > Apply All**, aztán a jelenetben a **Wallet** mezőbe húzd a `Player` objektumot.

<p class="figure"><img class="shot" src="img/ch19-hud.jpg" alt="A Game nézet: a hős előtt három aranyérme lebeg a talaj fölött; a HUD bal alsó sarkában négy rekesz, az elsőben életital 2-es számmal, a másodikban manaital, a harmadikban kulcs, a negyedik üres; a jobb felső sarokban sötét lapon érme és a 7-es szám" width="747"></p>

① a gyorssáv: két életital, egy manaital, egy kulcs · ② az érmeszámláló · ③ érmék a pályán

Play: szedd össze az első három érmét. A számláló minden érménél lép egyet.

> **Mire jó az érme?** Most csak pontszám. A terv másik szabálya (száz érme egy életpontot ad) a 8. feladat. Ha pedig a játékban egyszer lesz mit venni rajta, ebből lesz a **pénznem** (currency): az erszénynek ehhez egyetlen új metódus kell majd, és már tudod, mi lesz a neve: `TrySpend`.

## 19.8 Zsákmány

A 17. fejezetben a láda képet kapott, és össze lehet törni, de üres. A terv 5. pontja szerint a láda „rejthet valamit”, a legyőzött ellenség pedig **mindig ad néhány érmét, és néha egy bájitalt**. A számok a hangolótáblában vannak (A.6): 1–3 érme mindig, életital és manaital 15–15% eséllyel.

Ez két külön szabály: az egyik biztos, a másik szerencse dolga. Egy script elég hozzá, ha a szabályt nem a kódba írjuk, hanem a mezőibe. Új script, a neve `LootDrop`:

```csharp
using UnityEngine;

[RequireComponent(typeof(Health))]
public class LootDrop : MonoBehaviour
{
    [Range(0f, 1f)]
    [SerializeField] private float _chance = 0.5f;
    [SerializeField] private GameObject[] _drops;
    [SerializeField] private int _minCount = 1;
    [SerializeField] private int _maxCount = 1;
    [SerializeField] private Vector2 _offset = new Vector2(0f, 0.5f);
    [SerializeField] private float _spacing = 0.5f;

    private Health _health;

    private void Awake()
    {
        _health = GetComponent<Health>();
    }

    private void OnEnable()
    {
        _health.Died += Health_Died;
    }

    private void OnDisable()
    {
        _health.Died -= Health_Died;
    }

    private void Health_Died()
    {
        if (_drops.Length == 0 || Random.value > _chance)
        {
            return;
        }

        int count = Random.Range(_minCount, _maxCount + 1);

        for (int i = 0; i < count; i++)
        {
            GameObject prefab = _drops[Random.Range(0, _drops.Length)];
            float x = (i - (count - 1) / 2f) * _spacing;
            Vector2 position = (Vector2)transform.position + _offset + new Vector2(x, 0f);

            Instantiate(prefab, position, Quaternion.identity);
        }
    }
}
```

- **A váz az `EmberReward` scripté** (18.5. pont): feliratkozik a `Died` eseményre, és a `Random.value` dönti el, lesz-e jutalom. A különbség az, amit a 18.5. pont megígért: ez a jutalom **a földre esik**, és fel kell venni.
- **Három véletlen egymás után.** Az első (`Random.value > _chance`) azt dönti el, esik-e **valami**; a második (`Random.Range(_minCount, _maxCount + 1)`) azt, hogy **hány darab**; a harmadik, darabonként, azt, hogy **mi**. A `Random.Range` egész számokkal a felső határt már nem adja vissza (16. fejezet): ezért kell a `+ 1` a darabszámnál, és ezért jön ki a tömbnél éppen egy érvényes index.
- **Az 1-es esély tényleg mindig.** A `Random.value` a 0-t és az 1-et is visszaadhatja. Ha a feltétel `>=` volna, akkor 1-es esélynél is kimaradhatna a zsákmány, nagyjából tízmillió esetből egyszer: éppen akkor, amikor a véletlen szám pontosan 1. A `>` mellett ilyen nincs, mert 1-nél nagyobb számot nem kaphatunk. Tízmillióból egy kevésnek hangzik, de mindjárt egy kulcsot bízunk erre a sorra.
- **A lista a zsákmánytábla (loot table).** A script egyenlő eséllyel választ az elemei közül, ezért **ami kétszer szerepel benne, az kétszer olyan gyakran esik**. A `[érme, érme, életital, manaital]` listából az esetek felében érme lesz. Ez a súlyozott véletlen legegyszerűbb formája: nem kell hozzá külön mező.
- **`GameObject[]`, nem `ItemData[]`.** A lista prefabokat tart, így érme és tárgy vegyesen lehet benne: a script nem tudja, és nem is kell tudnia, melyik micsoda.
- **Az `_offset`** fél unittal a GameObject helye fölé teszi a zsákmányt. A goblin pivotja a talpánál van; e nélkül a tárgy félig a földben jelenne meg.
- **A darabok sorban állnak.** Ha három érme pontosan ugyanoda kerülne, egynek látszana. Az `x` kiszámolja, hová kerül az `i`-edik darab egy vízszintes sorban, amelynek a közepe az `_offset` helye:

| Darabszám | `(i - (count - 1) / 2f)` értékei | `x`, ha a `_spacing` 0,5 |
|---|---|---|
| 1 | 0 | 0 |
| 2 | −0,5 és 0,5 | −0,25 és 0,25 |
| 3 | −1, 0 és 1 | −0,5; 0 és 0,5 |

- **A `2f` nem szépség kérdése.** A `(count - 1) / 2` két egész szám osztása volna, és C#-ban az egész osztás eldobja a törtrészt: két darabnál `1 / 2`, azaz `0` jönne ki, a két érme helye 0 és 0,5 lenne, a sor félrecsúszna. A `2f` miatt az osztás tört számokkal megy.
- **Miért nem véletlen a hely?** Az első változatban a darabok egy kis körben véletlenül szóródtak szét (`Random.insideUnitCircle`). A próbán gyakran egymásra estek, egyszer három érme szinte egy pontra, és az érmék el tudták takarni a kulcsot. Ahol a játékosnak **látnia** kell, mit kapott, ott a rend jobb, mint a véletlen.

A láda egyszerű eset: egy component, egy húzás.

1. Nyisd meg a `Crate` prefabot: **Add Component > Loot Drop.** **Chance** `0.6`; a **Drops** lista négy eleme: `CoinPickup`, `CoinPickup`, `HealthPotionPickup`, `ManaPotionPickup`. A **Min Count** és a **Max Count** maradjon `1`.

Az ellenségnek két szabálya van, ezért **két** `Loot Drop` componentet kap. Ugyanabból a componentből több is lehet egy GameObjecten; mindegyik külön iratkozik fel a `Died` eseményre, és külön dönt.

2. A `Goblin` prefabon: **Add Component > Loot Drop.** Ez az érméké: **Chance** `1`, **Drops:** `CoinPickup`, **Min Count** `1`, **Max Count** `3`. Az **Offset** marad `0`, `0.5`.
3. Ugyanott még egyszer: **Add Component > Loot Drop.** Ez a bájitalé: **Chance** `0.3`, **Drops:** `HealthPotionPickup`, `ManaPotionPickup`; a két darabszám `1`. Az **Offset** Y értéke legyen `1.1`: a bájital így az érmék sora **fölé** kerül, nem közéjük.
4. A `SporeMushroom` prefabon ugyanez a két component, ugyanezekkel az értékekkel.
5. A pályán a gomba egy párkányon áll, ahová a hős nem tud felugrani (14. fejezet). Ami ott marad, azt soha nem lehetne felvenni. A **jelenetben** jelöld ki a `SporeMushroom` objektumot, és a két **Loot Drop** component **Offset** Y értékét írd át: az érméké legyen `-3`, a bájitalé `-2.4`. A zsákmány így a párkány alatt, a talaj fölött jelenik meg, mintha leesett volna. Ezt ne alkalmazd a prefabra: a prefab a sík talajon álló gombát írja le, a párkány ennek az egy példánynak a sajátossága.

<p class="figure"><img class="shot" src="img/ch19-loot-prefab.png" alt="A Goblin prefab Inspectorának alsó része két Loot Drop componenttel. Az elsőn Chance 1, a Drops lista egyetlen eleme CoinPickup, Min Count 1, Max Count 3, Offset 0 és 0.5. A másodikon Chance 0.3, a Drops lista két eleme HealthPotionPickup és ManaPotionPickup, Min Count 1, Max Count 1, Offset 0 és 1.1" width="400"></p>

A terv 15–15%-a így jön ki: a második component az esetek 30%-ában ad, és akkor fele-fele eséllyel életitalt vagy manaitalt. (Egy apró eltérés marad: a terv szerint a két ital akár egyszerre is eshetne, nálunk soha. Ha ez számít, három component kell kettő helyett.)

> **Miért nem gyerekobjektumokra kerültek, mint a képességek?** A 18. fejezetben a három `Ability` azért kapott külön-külön gyerekobjektumot, mert **hivatkozni** kellett rájuk: a `PlayerCaster` mezőjébe pontosan a tűzgolyó képességét kellett behúzni, és egy GameObject több egyforma componense közül az Inspectorban nehéz kiválasztani az egyiket. A `LootDrop`-ra senki nem hivatkozik; teszi a dolgát, amikor az esemény megszólal. Így kettő is elfér egymás alatt.

Play: győzz le egy goblint. A helyén egy-három érme marad egy sorban; nagyjából minden harmadiknál fölöttük egy bájital is. Törd össze a ládákat: nagyjából minden másodikból esik valami, többnyire érme.

**A láda és a goblin ugyanazt a scriptet kapta,** mert mindkettőn `Health` van, és mindkettő a `Died` eseménnyel szól. A `LootDrop` nem tudja, hogy ládán ül-e vagy szörnyön; ezért nem kellett kétszer megírni. A `Health` script a 11. fejezet óta sokadszor kap új feliratkozót (villogás, hang, életcsík, törés, töltet, most a zsákmány), és egyszer sem kellett hozzányúlni azért, hogy tudjon róluk.

> **A szerencse nem igazságos.** 0,6-os esélynél a hat ládából átlagosan 3,6 ad valamit, de előfordul, hogy egy sem (ezer játékosból négynél). Aki éppen egy életitalra várt, az becsapva érzi magát. Ezért nem bízunk **fontos** dolgot a véletlenre: a pálya négy bájitala fix helyen áll (19.4. pont), a zsákmány csak ráadás. Ami nélkül nem lehet továbbjutni, annak az esélye mindig 1: mindjárt látsz rá példát.

## 19.9 Interakció

A felvehető tárgyhoz elég hozzáérni. A kapuhoz nem: ott a játékosnak **döntenie** kell, hogy most akarja-e kinyitni. Erre való az `Interact` akció, amelyet az előző fejezetben kötöttünk át a **W** és a fel nyíl billentyűre (18.6. pont), és amelyet azóta semmi nem használ.

A kérdés ugyanaz, mint a 11. fejezetben a sebzésnél. Ott a tűzgolyónak nem kellett tudnia, mit talált el: megkérdezte, van-e rajta `IDamageable`, és szólt neki. Most a hős nyom meg egy gombot valami előtt, és nem akarjuk, hogy tudnia kelljen, kapu, láda vagy árus áll-e ott. A válasz megint egy **interface**.

Új script (**Empty C# Script**), a neve `IInteractable`:

```csharp
using UnityEngine;

public interface IInteractable
{
    void Interact(GameObject actor);
}
```

Egyetlen metódus: „valaki megnyomta előtted a gombot”. A paramétere az, **aki** megnyomta. A kapunak erre szüksége lesz: annak a táskájában keres kulcsot, aki előtte áll.

A hős oldala: új script, a neve `PlayerInteract`:

```csharp
using UnityEngine;
using UnityEngine.InputSystem;

public class PlayerInteract : MonoBehaviour
{
    [SerializeField] private Vector2 _centerOffset = new Vector2(0f, 1f);
    [SerializeField] private float _radius = 1.2f;
    [SerializeField] private LayerMask _layers;

    private InputAction _interactAction;

    private void Awake()
    {
        _interactAction = InputSystem.actions.FindAction("Interact");
    }

    private void Update()
    {
        if (_interactAction.WasPressedThisFrame())
        {
            Interact();
        }
    }

    private void Interact()
    {
        Collider2D[] hits = Physics2D.OverlapCircleAll(GetCenter(), _radius, _layers);

        foreach (Collider2D hit in hits)
        {
            if (hit.TryGetComponent(out IInteractable target))
            {
                target.Interact(gameObject);
                return;
            }
        }
    }

    private Vector2 GetCenter()
    {
        Vector2 center = transform.position;
        return center + _centerOffset;
    }

    private void OnDrawGizmosSelected()
    {
        Gizmos.color = Color.green;
        Gizmos.DrawWireSphere(GetCenter(), _radius);
    }
}
```

Ha ez ismerős, nem véletlen: a botütés (12. fejezet) és a parázsrobbanás (18.7. pont) ugyanez a mondat. Kör a hős körül, `OverlapCircleAll`, aztán végig a találatokon egy `TryGetComponent` hívással. Három különbség van:

- **Mit keres:** nem `IDamageable`, hanem `IInteractable`.
- **Hányat szólít meg:** a robbanás mindenkit, aki a körben van; az interakció **csak az elsőt**. Ezért áll a hívás után `return`: egy gombnyomás egy dolgot szólít meg. Ha két kapcsoló állna egymás mellett, nem akarnánk mindkettőt átbillenteni.
- **Mit ad át:** nem sebzést, hanem önmagát (`gameObject`), hogy a megszólított tudja, kivel van dolga.

1. A `Player` prefabon: **Add Component > Player Interact.** **Layers:** *Default*. A **Center Offset** és a **Radius** maradhat.
2. A `PlayerDeath` scriptet egészítsd ki a szokott három sorral (`_interact` mező, `GetComponent<PlayerInteract>()`, `_interact.enabled = false;`): a halott hős kaput sem nyit.

A script kész, és még nem csinál semmit, mert a pályán nincs semmi, ami `IInteractable` volna. A **W** megnyomására a kör üresen jön vissza.

## 19.10 A zárt kapu és a kulcs

A goblintábor a pálya 32. és 44. mezője között áll, két goblinnal. Eddig be lehetett sétálni. Mostantól kapu állja el az utat, és a kulcsa az első goblinnál van: aki a táborba akar jutni, annak előbb vele kell megküzdenie.

### A kapu scriptje

Új script, a neve `LockedDoor`:

```csharp
using UnityEngine;

[RequireComponent(typeof(BoxCollider2D))]
[RequireComponent(typeof(AudioSource))]
public class LockedDoor : MonoBehaviour, IInteractable
{
    [SerializeField] private ItemData _key;
    [SerializeField] private Vector2 _openOffset = new Vector2(0f, -5f);
    [SerializeField] private float _openSpeed = 4f;
    [SerializeField] private AudioClip _openSound;
    [SerializeField] private AudioClip _lockedSound;

    private Collider2D _collider;
    private AudioSource _source;
    private Vector3 _openPosition;
    private bool _isOpen;

    private void Awake()
    {
        _collider = GetComponent<Collider2D>();
        _source = GetComponent<AudioSource>();
    }

    private void Update()
    {
        if (!_isOpen)
        {
            return;
        }

        transform.position = Vector3.MoveTowards(transform.position, _openPosition, _openSpeed * Time.deltaTime);
    }

    public void Interact(GameObject actor)
    {
        if (_isOpen)
        {
            return;
        }

        if (!actor.TryGetComponent(out Inventory inventory) || !inventory.TryRemove(_key))
        {
            Play(_lockedSound);
            return;
        }

        _isOpen = true;
        _openPosition = transform.position + (Vector3)_openOffset;
        _collider.enabled = false;
        Play(_openSound);
    }

    private void Play(AudioClip clip)
    {
        if (clip != null)
        {
            _source.PlayOneShot(clip);
        }
    }
}
```

- **`: MonoBehaviour, IInteractable`:** a kapu vállalja, hogy van `Interact` metódusa (11. fejezet). Ettől találja meg a hős scriptje.
- **A kulcs egy `ItemData` mező.** A kapu nem „vaskulcsot” keres, hanem **azt a tárgyat, amelyet az Inspectorban megadtál**. Egy másik kapu más kulcsot kérhet; ehhez elég egy új adatlap.
- **A feltétel két fele megint sorrendben áll.** `!TryGetComponent(…) || !TryRemove(…)`: ha a megszólítónak nincs táskája, a `||` rövidzára miatt a `TryRemove` már nem fut le (nem is tudna: az `inventory` ilyenkor `null`). Ha van táska, a `TryRemove` megpróbál kivenni egy kulcsot, és megmondja, sikerült-e. **Kérdez és cselekszik egy lépésben:** nincs külön „van-e kulcs?” és „vedd el a kulcsot”, a kettő között nem tud elromlani semmi.
- **Ha nincs kulcs, a zár megzörren,** és ennyi. A gombnyomásra van válasz (a 18.10. pont szabálya), a kapu marad.
- **Nyitáskor három dolog történik:** az `_isOpen` igaz lesz, a script kiszámolja, hová kell jutnia a kapunak, és kikapcsolja a collidert. Az út ettől a pillanattól szabad; a mozgás már csak látvány.
- **`Vector3.MoveTowards`** a `Mathf.MoveTowards` (15. fejezet) testvére, pontokkal: a jelenlegi helyről a cél felé lép, legfeljebb a megadott távolságnyit, és soha nem megy túl rajta. Az `Update` minden képkockában közelebb viszi a kaput, amíg oda nem ér; onnantól a hívás már nem mozdít rajta.
- **A kapu a saját hangforrásán szól** (`PlayOneShot`), nem a `OneShotSound` prefabon: ő nem szűnik meg, van ideje végigjátszani a hangját.

### A kapu prefabja

1. A Hierarchyben **Create Empty**, a neve `Gate`. A **Layer** maradjon `Default`.
2. **Add Component > Sprite Renderer.** **Sprite:** `Gate`, **Sorting Layer:** `Midground`, **Order in Layer:** `5`.
3. **Add Component > Box Collider 2D.** **Size** X `1`, Y `5`; **Offset** X `0`, Y `2.5`. (A kép pivotja alul van, a collider közepe ezért két és fél unittal följebb.)
4. **Add Component > Audio Source.** **Play On Awake** ki, **Output:** `Sfx` (16. fejezet).
5. **Add Component > Locked Door.** **Key:** az `IronKey` adatlap. **Open Offset** X `0`, Y `-5.2`. **Open Speed** `4`. **Open Sound:** `doorOpen_2`, **Locked Sound:** `metalLatch`.
6. Húzd a `Prefabs` mappába, aztán a jelenetben tedd a `Level` alá: **Position** X `33.5`, Y `1`.

<p class="figure"><img class="shot" src="img/ch19-gate-inspector.png" alt="A Gate objektum Inspectora: a Transform, a Sprite Renderer, a Box Collider 2D és az Audio Source összecsukva; alattuk a Locked Door component: Key IronKey, Open Offset 0 és -5.2, Open Speed 4, Open Sound doorOpen_2, Locked Sound metalLatch" width="400"></p>

Három döntés van ebben a hat lépésben, érdemes megállni náluk:

- **Öt unit magas.** A hős ugrása nagyjából három mező (GDD 3.1). Ami ennél alacsonyabb, az nem kapu, hanem akadály: át lehet ugrani. A zárnak csak akkor van értelme, ha **nincs más út**.
- **A `Default` layeren áll.** Így a hős nekimegy, a tűzgolyó felrobban rajta (a táborba nem lehet belőni), a goblin falfigyelője pedig megfordul előtte (17. fejezet). A `PlayerInteract` is ezen a layeren keres.
- **A `Midground` sorting layeren áll,** a talaj csempéi **mögött**. Amikor lesüllyed, a talaj eltakarja: úgy látszik, mintha a földbe csúszna. Ugyanaz a fogás, mint a 17. fejezet lejjebb ültetett szikláinál. Az **Open Offset** azért `-5.2` és nem `-5`, hogy a hegyes vége se maradjon kint.

<p class="figure"><img class="shot" src="img/ch19-gate-scene.jpg" alt="A Scene nézet: a kijelölt hős a zárt kapu előtt áll; a mellkasa körül zöld kör, amely eléri a kaput; mellette a hős többi segédköre: nagy sárga, kisebb piros és halványkék; a kapu ötször olyan magas, mint amilyen széles" width="560"></p>

A zöld kör a `PlayerInteract` keresési köre (csak akkor látszik, ha a hős ki van jelölve). Ahol a kör beleér a kapu colliderébe, ott már működik a gomb: a mintaprojektben a kapu előtti lépcső tetejéről igen, a lépcső aljáról még nem. A többi kör régi ismerős: a nagy sárga a parázsrobbanásé (18. fejezet), a piros a boté (12. fejezet), a halványkék a talajfigyelőé (7. fejezet). Négy script, négy kör, ugyanaz a gondolat.

Play: állj a kapu elé, és nyomd meg a **W** billentyűt. A zár megzörren, a kapu marad. Ugorj neki: nem jutsz át (a hős talpa a legnagyobb ugrásnál is közel két unittal a kapu teteje alatt marad).

### A kulcs gazdája

A kulcs lehetne egy fix helyen álló tárgy, mint a bájitalok. Érdekesebb, ha **valakinél** van. Az első goblin (`Goblin_A`) a tábor előtt járőrözik: legyen nála.

A `Goblin` prefab második `LootDrop` componentje 0,3-as eséllyel egy bájitalt ad. Ezt nem a prefabban írjuk át, hiszen akkor minden goblin kulcsot dobna. Csak ezen az egy **példányon** térünk el tőle:

1. A Project ablakban ellenőrizd, hogy megvan az `IronKeyPickup` prefab (19.4. pont, 6. lépés).
2. A Hierarchyben jelöld ki a `Goblin_A` objektumot (az `Enemies` alatt).
3. A **második** **Loot Drop** componenten (a bájitalén): **Chance** `1`; a **Drops** lista egyetlen eleme az `IronKeyPickup` legyen. Az elsőhöz ne nyúlj: az érmék ennek a goblinnak is járnak.

<p class="figure"><img class="shot" src="img/ch19-goblin-loot.png" alt="A Goblin_A Inspectorában a két Loot Drop component. Az első a prefab értékeit mutatja: Chance 1, CoinPickup, Min Count 1, Max Count 3. A másodikon Offset 0 és 1.1, Chance 1, a Drops lista egyetlen eleme IronKeyPickup; ennek a két mezőnek a neve vastag betűs, a bal szélükön kék csík" width="400"></p>

A két mező neve **vastag** lett, a bal szélükön kék csík: a Unity így jelzi, hogy a példány itt eltér a prefabtól (3. fejezet). Ezt az eltérést most **nem** alkalmazzuk a prefabra (nincs *Apply*): pontosan az a célja, hogy csak erre az egy goblinra legyen igaz.

- **Az esély 1.** Ami nélkül nem lehet továbbjutni, azt nem bízzuk a szerencsére (19.8. pont).
- **A prefab az alapeset, az eltérés a kivétel.** Három goblin egyforma; az, hogy az egyiknél kulcs van, egyetlen példány két mezője. Ez a prefabpéldány felülírása (override) mint **pályatervezési eszköz**: a pálya attól lesz egyedi, hogy az egyforma építőkockák itt-ott eltérnek.
- **Elakadhat-e a játékos?** A kérdést minden kulcsnál fel kell tenni. A goblin a 17. és a 31. mező közötti sík részen jár, szakadék nincs a közelében; a kulcs ott marad, ahol a goblin elesett, és nem tűnik el. A táskában mindig van hely (háromféle tárgyunk van, nyolc rekeszre). Ha a hős meghal, a pálya újraindul, a goblin és a kulcsa is. Nincs olyan állapot, amelyből a kapu nem nyitható ki.

Play: győzd le az első goblint. A helyén ott marad a kulcs az érmék fölött; vedd fel (az első üres rekeszbe kerül).

<p class="figure"><img class="shot" src="img/ch19-loot-game.jpg" alt="A Game nézet: a hős a legyőzött goblin helye mellett áll; a goblin helyén három aranyérme egy sorban, fölöttük egy szürke kulcs" width="747"></p>
 Állj a kapu elé, **W**: a kulcs eltűnik a gyorssávról, a kapu a földbe süllyed, az út szabad.

<p class="figure"><img class="shot" src="img/ch19-gate-opening.jpg" alt="Két kép a Game nézetből egymás mellett. Az elsőn a hős a zárt kapu előtt áll, a kapu magasabb a fáknál, a közepén vasveret és zár. A másodikon a kapu már félig a földbe süllyedt, csak a felső fele látszik ki a talajból; mögötte a tábor cserzőkerete és egy közeledő goblin" width="747"></p>

> **Egy apróság, amelyet érdemes észrevenni.** A kulcs a gyorssávon van, a rekeszén ott a billentyű száma. Nyomd meg: semmi nem történik, mert a kulcs nem *Consumable*. A játékos ezt kétszer próbálja ki, aztán megjegyzi. Ha zavarónak találod, a 6. feladat erről szól.

## 19.11 A teljes kép és a commit

Ki kinek szól?

| Ki szól? | Mivel? | Ki hallja meg? | Mit csinál? |
|---|---|---|---|
| a bájital a pályán (`ItemPickup`) | `TryAdd(item)` | `Inventory` | beteszi egy rekeszbe, vagy visszautasítja |
| `Inventory` | `Changed` | `ItemSlotView` (négy) | újrarajzolja a rekeszt |
| `PlayerItems` | kérdez: `GetSlot(i)` | `Inventory` | megmondja, mi van a rekeszben |
| `PlayerItems` | `TryHeal`, `TryRestore` | `Health`, `Mana` | visszaad, ha van mit |
| `PlayerItems` | `RemoveAt(i)` | `Inventory` | kivesz egy darabot |
| az érme (`CoinPickup`) | `Add(1)` | `Wallet` | számol |
| `Wallet` | `CoinsChanged` | `CoinCounter` | kiírja a számot |
| a láda, a goblin, a gomba `Health` scriptje | `Died` | `LootDrop` (az ellenségeken kettő) | zsákmányt hagy a helyén |
| `PlayerInteract` | `Interact(gameObject)` | `LockedDoor` | kulcsot kér, kinyílik vagy megzörren |
| `LockedDoor` | `TryRemove(key)` | `Inventory` | odaadja a kulcsot, ha van |

Az `ItemData` nincs a táblázatban, mert nem szól senkinek, és őt sem szólítja meg senki: **mindenki olvassa**. A felvehető tárgy tőle kérdezi a képét, a táska tőle a rekesz határát, a HUD tőle az ikont, a `PlayerItems` tőle a hatást, a kapu vele hasonlítja össze, amit a táskában talál. Öt script, egy adatlap, és egyik sem tudja a másikról, hogy ugyanazt olvassa.

A fejezet három dolgot használt újra, mindegyiket a második vagy harmadik alkalommal:

- **Számon tart, és szól, ha változott:** `Health`, `Mana`, `Embers`, most `Inventory` és `Wallet`.
- **Megpróbálja, és megmondja, sikerült-e:** `TrySpend`, `TryUse`, most `TryAdd`, `TryRemove`, `TryHeal`, `TryRestore`.
- **Nem kérdezi, mi az, csak hogy tud-e valamit:** `IDamageable`, most `IInteractable`.

Aki ezt a hármat érti, az a jegyzet scriptjeinek nagy részét el tudja olvasni, mielőtt elmagyaráznánk.

**Ami a halállal elvész.** Ha a hős meghal, a jelenet újratöltődik (10. fejezet), és vele a `Player` objektum is: a táska kiürül, az erszény nullára áll. Ez most következetes, hiszen a pálya is elölről indul, a ládákkal, a goblinokkal és a kulccsal együtt. De a kérdés már itt van: mi maradjon meg, amikor a játékos **továbbmegy** egy másik pályára? A táska és az érmék biztosan. Erről szól a következő fejezet.

**A prefabok.** Öt új prefab készült (`HealthPotionPickup`, `ManaPotionPickup`, `IronKeyPickup`, `CoinPickup`, `Gate`), és öt régi változott: `Player`, `Crate`, `Goblin`, `SporeMushroom`, `HUD`. A `HUD` új elemei a prefabban vannak (**Overrides > Apply All**), a hősre mutató kötéseik a jelenetben. A `Goblin_A` két felülírt mezője és a `SporeMushroom` két **Offset** értéke szándékosan a jelenetben marad.

**A CREDITS.md.** Az öt új kép saját munka; az öt új hang a Kenney-csomagok már szereplő soraihoz tartozik.

Nézz a Console-ra, mentsd a jelenetet, és commitolj:

```
git add .
git commit -m "Chapter 19: items and inventory (potions, coins, loot, locked gate)"
git push
```

A kész scriptek megnézhetők a mintaprojektben: [`ItemType.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/ItemType.cs), [`ItemData.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/ItemData.cs), [`ItemStack.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/ItemStack.cs), [`Inventory.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/Inventory.cs), [`ItemPickup.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/ItemPickup.cs), [`ItemSlotView.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/ItemSlotView.cs), [`PlayerItems.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/PlayerItems.cs), [`Wallet.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/Wallet.cs), [`CoinPickup.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/CoinPickup.cs), [`CoinCounter.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/CoinCounter.cs), [`LootDrop.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/LootDrop.cs), [`IInteractable.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/IInteractable.cs), [`PlayerInteract.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/PlayerInteract.cs), [`LockedDoor.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/LockedDoor.cs), valamint a módosított [`Health.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/Health.cs), [`Mana.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/Mana.cs) és [`PlayerDeath.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.19/Assets/_Project/Scripts/PlayerDeath.cs) a `v0.19` címkén.

A fejezet scriptjei a mintaprojektben magyarázó megjegyzésekkel és `[Tooltip]` szövegekkel szerepelnek.

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti értéket.

1. **Negyedik tárgy, kód nélkül.** Készíts `Elixir` adatlapot, amely 3 életpontot **és** 15 manát ad, és kettő fér belőle egy rekeszbe. Rajzolj hozzá képet, vagy használd egyelőre az életitalét. Készíts hozzá felvehető prefabot, és tegyél egyet a pályára. Hány scriptet kellett megnyitnod?
2. **A rövidzár csapdája.** A `PlayerItems` `Use` metódusában a két `bool` sort és az utánuk álló feltételt cseréld erre az egyre: `if (!(_health.TryHeal(item.HealthRestored) || _mana.TryRestore(item.ManaRestored))) { return; }`. Sérülj meg, lőj el pár tűzgolyót, és idd meg az 1. feladat elixírjét. Mi marad el, és miért?
3. **Rossz sorrend.** Az `Inventory` `TryAdd` metódusában cseréld meg a két ciklust. Vegyél fel két életitalt. Mit látsz a gyorssávon? Mondd el egy mondatban, miért az első ciklusnak kell elöl állnia.
4. **Teli táska.** Állítsd az `Inventory` **Size** értékét `1`-re, és vegyél fel egy életitalt, aztán sétálj a manaitalhoz. Mi történik? Honnan tudja a játékos, hogy **miért** nem tudta felvenni? Találj ki rá visszajelzést (a 18.10. pont mintájára), és írd le két mondatban.
5. **Súlyok.** A `Crate` prefab **Drops** listája legyen `[CoinPickup, CoinPickup, CoinPickup, HealthPotionPickup]`, a **Chance** `1`. Mekkora eséllyel esik életital egy ládából? És hat ládából mekkora eséllyel **egy sem**? Számold ki, aztán törd össze a hat ládát néhányszor.
6. **A kulcs nem ital.** A gyorssávon a kulcs alatt is ott a billentyű száma, pedig a gombra semmi nem történik. Érd el, hogy az `ItemSlotView` csak akkor mutassa a `Key` feliratot, ha a rekeszben elhasználható tárgy van. Milyen új mező kell a scriptbe?
7. **Lebegő tárgy.** Az `ItemPickup` kapjon `Update` metódust, amelyben a tárgy lassan fel-le lebeg a kiinduló helye körül (`Mathf.Sin`, 18.10. pont). Mekkora kitérés és milyen gyorsaság mellett veszi észre a szem, de nem zavaró még?
8. **Teli erszény.** A terv szerint száz érme egy életpontot ad vissza. Írd meg a `Wallet` `Add` metódusában: ha az érmék száma eléri a 100-at, vonjon le 100-at, és gyógyítson egyet a hősön. Mit csinálj, ha a hős élete éppen teli van: vesszen el a száz érme, vagy várjon a gyógyítás? Döntsd el, és indokold.
9. **Második kapu, második kulcs.** Készíts `BronzeKey` adatlapot és hozzá felvehető prefabot. Tegyél egy második kaput a fennsíkra, amely ezt kéri, a kulcsát pedig rejtsd a tüskés árok egyik platformjára. Próbáld kinyitni a vaskulccsal. Hány sor kódot írtál?
10. **Beszélő tábla.** Készíts `Sign` scriptet, amely megvalósítja az `IInteractable` interface-t, és az `Interact` hívásra kiír egy mondatot a Console-ra (`Debug.Log`). Tedd egy üres objektumra Box Collider 2D mellé (**Is Trigger** bepipálva, hogy át lehessen sétálni rajta), és állítsd a kapu elé. Előbb hagyd a `Default` layeren: lőj felé egy tűzgolyót, és figyeld meg, mit csinál előtte a goblin (19.4. pont). Aztán tedd a `Pickup` layerre, és a hős **Player Interact** componentjén a **Layers** mezőben pipáld be azt is. Végül: mi történik, ha a tábla és a kapu is a körben van? Melyik szólal meg, és min múlik?

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | Az `Assets/_Project/Items` mappában három adatlap van: `HealthPotion` (5 élet, 5 egy rekeszben), `ManaPotion` (25 mana, 5), `IronKey` (*Key*, 3). |
| ☐ | Az öt új kép **Pixels Per Unit** értéke 16, a `Gate` pivotja *Bottom*. |
| ☐ | Van `Pickup` layer, és a Layer Collision Matrixban csak a `Player` layerrel ütközik. |
| ☐ | A `Player` prefabon ott az **Inventory** (8), a **Wallet**, a **Player Items** és a **Player Interact** (*Default*) component. |
| ☐ | A négy felvehető prefab a `Pickup` layeren van, a colliderük trigger; az `ItemPickup` képe követi az **Item** mezőt. |
| ☐ | A tűzgolyó átrepül a bájitalon és az érmén, a goblin nem fordul meg előttük. |
| ☐ | Az akciókészletben nincs `Previous` és `Next`; van `Item1`…`Item4` az **1–4** billentyűvel. |
| ☐ | Két életital egy rekeszbe kerül, a rekesz sarkában `2` áll; egyetlen darabnál nincs szám. |
| ☐ | Teli élettel az **1** billentyű nem fogyasztja el az életitalt; sérülten igen, és az élet nem megy a maximum fölé. |
| ☐ | Az érmék száma a jobb felső sarokban nő; az érme nem foglal rekeszt. |
| ☐ | A párkányon álló gomba zsákmánya a párkány alatt jelenik meg, és a földről felvehető. |
| ☐ | A legyőzött ellenség mindig hagy 1–3 érmét, és nagyjából minden harmadik egy bájitalt is; a ládákból nagyjából minden másodikból esik valami. |
| ☐ | A kapu előtt a **W** kulcs nélkül csak hangot ad; a kaput nem lehet átugrani. |
| ☐ | A `Goblin_A` az érmék mellett mindig kulcsot hagy maga után; a kulccsal a kapu kinyílik, és a kulcs eltűnik a táskából. |
| ☐ | A halott hős nem iszik bájitalt, és nem nyit kaput. |
| ☐ | A `HUD` új elemei a prefabban vannak; a `Goblin_A` és a `SporeMushroom` eltérése **nincs** a prefabra alkalmazva. |
| ☐ | El tudod mondani, miben más egy `ScriptableObject`, egy `MonoBehaviour` és egy közönséges C# osztály, és a fejezetből tudsz mindegyikre példát. |
| ☐ | A Console üres: nincs benne hiba és figyelmeztetés. |
| ☐ | A fejezet állapota commitolva van. |

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A **Create** menüben nincs **Cinderwood > Item** | az `ItemData` fölül hiányzik a `[CreateAssetMenu]`, vagy a script nem fordul le | nézd meg a Console-t; 19.2. pont |
| Az `ItemData` ott van az **Add Component** listájában, de hibát ad | az ősosztály `MonoBehaviour` maradt | `: ScriptableObject` |
| A hős átsétál a tárgyon, és semmi nem történik | a tárgy nem a `Pickup` layeren van, vagy a mátrixban a `Pickup` / `Player` pár pipája is kikerült | 19.4. pont |
| A tűzgolyó felrobban az érmén | az érme a `Default` layeren maradt | **Layer:** `Pickup` |
| A hős nekimegy a tárgynak, mint egy falnak | a Circle Collider 2D **Is Trigger** mezője nincs bepipálva | pipáld be |
| A felvehető tárgy láthatatlan | az **Item** mező üres, vagy az adatlap **Icon** mezője üres | töltsd ki; a kép az `OnValidate` miatt azonnal megjelenik |
| `NullReferenceException` az `ItemSlotView` `OnEnable` metódusában | az **Inventory** mező üres a jelenetben | jelöld ki a négy rekeszt, és húzd rá a `Player` objektumot |
| Minden rekesz ugyanazt a tárgyat mutatja | a másolatok **Slot Index** értéke `0` maradt | `0`, `1`, `2`, `3` |
| A rekeszben fehér négyzet áll | az `Icon` kép be van kapcsolva, és nincs képe | kapcsold ki a componentet (19.5. pont, 3. lépés) |
| A második életital új rekeszbe kerül | a `TryAdd` két ciklusa fordított sorrendben áll, vagy a **Max Stack** `1` | 19.3. pont; az adatlapon `5` |
| Az **1** billentyűre semmi nem történik | az akciókészlet nincs mentve; az akció neve nem `Item1`; vagy a hős élete teli van | **Save Asset**; a név betűre egyezzen; sérülj meg |
| `NullReferenceException` a `PlayerItems` `Update` metódusában | a `FindAction("Item1")` `null` értéket adott: nincs ilyen nevű akció | Input Actions Editor, 19.6. pont |
| A kettős hatású bájital csak életet ad | a két próba egyetlen feltételben áll, *vagy* jellel összekötve | két külön sor (19.6. pont) |
| Az érme felvétele után a szám nem változik | a `CoinCounter` **Wallet** mezője üres, vagy a hősön nincs `Wallet` | kösd be; **Add Component > Wallet** |
| A ládából soha nem esik semmi | a **Drops** lista üres, vagy a **Chance** `0` | 19.8. pont |
| A zsákmány a földbe süllyedve jelenik meg | az **Offset** Y értéke `0` | `0.5` |
| A goblin három érméje egynek látszik | a **Spacing** `0` | `0.5` |
| Két érménél a sor félrecsúszik | a scriptben `(count - 1) / 2` áll `2f` helyett | 19.8. pont |
| A gomba zsákmánya fent marad a párkányon | a jelenetbeli `SporeMushroom` két **Offset** értéke nincs átírva | 19.8. pont, 5. lépés |
| A bájital vagy a kulcs az érmék közé esik | a második **Loot Drop** **Offset** Y értéke `0.5` maradt | `1.1` |
| Az első goblin után nincs kulcs, csak érme | a `Goblin_A` **első** Loot Drop componentjét írtad át, vagy egyiket sem | 19.10. pont: a másodikon **Chance** `1`, **Drops:** `IronKeyPickup` |
| A **W** billentyűre a kapu meg sem zörren | a hős túl messze áll; a `PlayerInteract` **Layers** mezője üres; vagy a kapu nem a `Default` layeren van | jelöld ki a hőst, és nézd a zöld kört a Scene nézetben |
| A kapu kulccsal sem nyílik | a **Key** mező üres, vagy más adatlapra mutat, mint ami a táskában van | a kapun és a felvehető kulcson ugyanaz az `IronKey` legyen |
| A kapu kinyílik, de a hős nem tud átmenni | a script nem kapcsolja ki a collidert | `_collider.enabled = false;` |
| A kapu a talaj **előtt** süllyed le | a **Sorting Layer** nem `Midground` | 19.10. pont |
| Minden goblin kulcsot dob | a `Goblin_A` eltérését a prefabra alkalmaztad | a `Goblin` prefab második **Loot Drop** componentjén állítsd vissza: **Chance** `0.3`, a lista a 19.8. pont szerint |
| Play után az életital 500 életpontot ad | Play közben átírtad az adatlapot, és megmaradt | írd vissza `5`-re (19.2. pont doboza) |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.19` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.19).

---

# 20. fejezet: Több pálya

A Cinderwood eddig egyetlen jelenet volt: a pálya végén a hős megállt a domb tetején, és nem történt semmi. Ebben a fejezetben a pályának **célja** lesz, és lesz hová továbbmenni. A hős három rúnaszilánkot gyűjt, a domb tetején kinyílik a kijárat, mögötte pedig egy második pálya vár. Az első átlépésnél kiderül, amire az előző fejezet vége már figyelmeztetett: a jelenet cseréje **mindent** eldob, a táskát és az érméket is. A fejezet második fele arról szól, hogyan marad meg az, aminek meg kell maradnia, és milyen csapdát rejt az a megoldás, amelyik a legkézenfekvőbbnek látszik.

**Új fogalmak:** küldetéstárgy (quest item), kijárat (exit portal), jelenetváltás (scene change), jelenet másolása, `SceneManager.LoadScene` névvel, a Global Light 2D színe, statikus osztály és statikus tulajdonság (`static`), munkamenet (session), hivatkozás és másolat (deep copy), pillanatkép (snapshot), domain reload, `[AutoStaticsCleanup]`, `partial`, `DontDestroyOnLoad`, egyke (singleton).

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.19` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.19). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.19 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 20.1 Mit kér a terv?

A terv (GDD) négy helyen szól arról, ami most következik.

| A terv mondata | Mi lesz belőle? |
|---|---|
| *Level: reach the exit portal. The portal opens when all 3 rune shards of the level are collected.* | a pálya célja: három szilánk, aztán a kijárat |
| *Rune Shard: quest; all 3 open the level's exit portal; removed when the level ends* | a szilánk tárgy a táskában, de a következő pályára nem megy át |
| *Exit portal: inactive until 3 rune shards are held; then touch to finish the level* | a kijárat sötét, amíg nincs meg mind; utána érintésre működik |
| a HUD rajzán: *Shards: \* \* o* | három pötty a HUD-on, annyi világít, ahány szilánk megvan |

Két dologban a fejezet **kevesebbet** épít, mint amit a terv kér, és jobb ezt előre tudni.

- **A második pálya.** A terv második pályája az Öreg Őrtorony (*The Old Watchtower*), új ellenségekkel és csapdákkal. Ahhoz toronycsempe, repülő szem és csontváz kell, és egyik sincs még. Itt egy rövid **próbapálya** készül az erdő mélyén, alkonyi fényben: arra való, hogy legyen hová átlépni, és ki lehessen próbálni rajta mindent, amit a jelenetváltás megkövetel. Ha saját pályát építenél helyette, tedd: a fejezet egyetlen dolgot kér tőle, hogy legyen benne három szilánk és egy kijárat.
- **A jelenetek rendje.** A terv azt írja, hogy a kész játékban a közös dolgok (a hős, a kamera, a HUD) külön jelenetben élnek, és a pálya melléjük töltődik be. Ez a jó végső rend, de előbb a menüknek kell meglenniük (21. fejezet), és ki kell derülnie, mibe kerül nélküle élni; a közös jelenet a 22. fejezetben készül el. Ebben a fejezetben minden pálya **teljes jelenet** marad, a saját hősével és HUD-jával. Látni fogod, hogy ez miért működik mégis: a `Player` és a `HUD` prefab, tehát a két jelenet ugyanabból a mintából dolgozik.

A munka sorrendje:

| Lépés | Mi készül? | Új kód? |
|---|---|---|
| 20.2 | a rúnaszilánk: adatlap, felvehető prefab, három darab a pályán | nincs |
| 20.3 | a szilánkjelző a HUD-on | egy rövid script, egy új metódus a táskán |
| 20.4 | a kijárat | egy script |
| 20.5 | a második pálya | nincs |
| 20.6 | első átlépés: mi veszett el, és miért? | nincs |
| 20.7 | a megőrzött adatok | két rövid script, három új metódus |
| 20.8 | a statikus adat csapdája | egy attribútum |
| 20.9 | zene, amely nem szakad meg | egy rövid script |

## 20.2 A rúnaszilánk

Az előző fejezet 1. feladata azt kérte, hogy készíts negyedik tárgyat **kód nélkül**. Most a terv kér egyet, és ugyanúgy készül.

A három új kép (`RuneShard.png`, `Portal.png`, `PortalGlow.png`) a mintaprojekt `Assets/_Project/Sprites` mappájában van; saját rajzok, a `CREDITS.md` *own work* sorában szerepelnek. Másold át őket a saját projektedbe, vagy rajzolj helyettük sajátot.

<p class="figure"><img class="shot" src="img/ch20-art.png" alt="A fejezet három új képe felnagyítva: narancssárgán izzó, szürke rúnaszilánk; rúnákkal vésett kőív; és ugyanez a kőív, a belsejében narancssárga örvénnyel" width="560"></p>

A rúnaszilánk, a kapu, és a kapu a rá fektetett örvénnyel (`PortalGlow`)

1. Jelöld ki a három képet a Project ablakban. Az Inspectorban: **Pixels Per Unit:** `16`, **Filter Mode:** *Point (no filter)*, **Compression:** *None*, majd **Apply**. A `Portal` és a `PortalGlow` **Pivot** értéke legyen *Bottom* (a kaput a talajra állítjuk), a `RuneShard` maradhat *Center*.
2. Az `Assets/_Project/Items` mappában jobb gomb, **Create > Cinderwood > Item**, a neve `RuneShard`. Töltsd ki:

| Mező | Érték |
|---|---|
| **Display Name** | `Rune Shard` |
| **Icon** | `RuneShard` |
| **Type** | *Quest* |
| **Max Stack** | `3` |
| **Health Restored**, **Mana Restored** | `0` |

3. A `Prefabs` mappában jelöld ki az `IronKeyPickup` prefabot, és nyomd meg a **Ctrl+D** billentyűt. A másolat neve legyen `RuneShardPickup`. Nyisd meg, és az **Item Pickup** component **Item** mezőjébe húzd a `RuneShard` adatlapot. A kép abban a pillanatban szilánkra vált: ez az `OnValidate` (19.4. pont).
4. Húzz három példányt a `Level01` jelenetbe, a `Level/Pickups` objektum alá:

| Név | Position | Hol van? |
|---|---|---|
| `RuneShard_A` | (66.5, 5.75) | a fennsík szélén, a tüskés árok platformjai után: jutalom a pontos ugrásokért |
| `RuneShard_B` | (99.5, 0.75) | a gomba párkánya mögött: előbb a gombával kell kezdeni valamit |
| `RuneShard_C` | (110.5, -4.25) | a szurdokban, a híd **alatt**: aki csak átsétál a hídon, nem látja meg |

A három hely a terv pályarajzából jön (GDD 6.2), és mindhárom ugyanazt a kérdést teszi fel a játékosnak: *észrevetted?* Az érmék az utat mutatják; a szilánk ott van, ahová az út **nem** visz magától.

**Képernyőkép:** a `RuneShard` adatlap az Inspectorban.

<p class="figure"><img class="shot" src="img/ch20-item-shard.png" alt="Az Inspector a RuneShard adatlappal: Display Name: Rune Shard, Icon: RuneShard, Type: Quest, Max Stack: 3, Health Restored: 0, Mana Restored: 0" width="400"></p>

Indítsd el a játékot, és vedd fel az elsőt. A szilánk megjelenik a gyorssáv első üres rekeszében, a második darabnál `2` áll a sarkában, és a rekesz billentyűjére **nem történik semmi**: a `PlayerItems` csak az elhasználható (*Consumable*) tárgyakkal foglalkozik, a szilánk pedig *Quest*. Egyetlen scriptet sem nyitottál meg. Ezt jelenti az, hogy a tárgyak **adatból** vannak (19.2. pont).

> **A gyorssáv nem elég.** A szilánk most ott látszik, ahol a bájital: ha a hősnél már van négyféle tárgy, az ötödik rekeszbe kerül, és eltűnik a szem elől. A pálya célját viszont **mindig** látni kell. Ezért kap a szilánk saját jelzőt a HUD-on, ahogy a terv rajza is mutatja.

## 20.3 A szilánkjelző

A jelzőnek egyetlen számra van szüksége: **hány szilánk van a táskában?** A táska ezt eddig nem tudta megmondani, mert senki nem kérdezte: a `GetSlot` egy rekeszt ad vissza, a szilánkok viszont akár több rekeszben is lehetnek. Nyisd meg az `Inventory` scriptet, és írd a `RemoveAt` metódus után:

```csharp
    public int CountOf(ItemData item)
    {
        int count = 0;

        for (int i = 0; i < _slots.Length; i++)
        {
            if (_slots[i] != null && _slots[i].Item == item)
            {
                count += _slots[i].Count;
            }
        }

        return count;
    }
```

Végigmegy a rekeszeken, és összeadja azoknak a kötegeknek a darabszámát, amelyekben a kérdezett tárgy van. A feltétel első fele (`!= null`) itt is az üres rekesz ellen véd: az `&&` rövidzár miatt a második fele üres rekesznél le sem fut (19.6. pont).

Most a jelző. Új **MonoBehaviour Script**, a neve `ShardPips`:

```csharp
using UnityEngine;
using UnityEngine.UI;

public class ShardPips : MonoBehaviour
{
    [SerializeField] private Inventory _inventory;
    [SerializeField] private ItemData _shard;
    [SerializeField] private Image[] _pips;
    [SerializeField] private Color _fullColor = Color.white;
    [SerializeField] private Color _emptyColor = new Color(0.25f, 0.25f, 0.25f, 0.8f);

    private void OnEnable()
    {
        _inventory.Changed += Inventory_Changed;
    }

    private void OnDisable()
    {
        _inventory.Changed -= Inventory_Changed;
    }

    private void Start()
    {
        Refresh();
    }

    private void Inventory_Changed()
    {
        Refresh();
    }

    private void Refresh()
    {
        int count = _inventory.CountOf(_shard);

        for (int i = 0; i < _pips.Length; i++)
        {
            if (i < count)
            {
                _pips[i].color = _fullColor;
            }
            else
            {
                _pips[i].color = _emptyColor;
            }
        }
    }
}
```

Ha ismerősnek tűnik, nem véletlen: ez a 18. fejezet `EmberPips` scriptje, két különbséggel. A szám nem az `Embers` componenstől jön, hanem a táskától (`CountOf`), és az esemény neve `Changed`. A minta ugyanaz: feliratkozik, és ha szólnak neki, újrarajzolja magát. A táska nem tud a jelzőről; a jelző pedig nem tudja, **miért** változott a táska, csak újraszámol.

A HUD-elem:

1. Nyisd meg a `HUD` prefabot. A `CoinCounter` objektumon jobb gomb, **Duplicate**, a másolat neve `ShardPips`. A **Pos Y** értéke legyen `-92` (az érmeszámláló alá kerül).
2. A másolatról vedd le a **Coin Counter** componentet (jobb gomb a nevén, **Remove Component**), és töröld a `Label` gyerekét.
3. Az `Icon` gyereket nevezd át `Pip1`-re: **Source Image:** `RuneShard`, **Pos X** `14`, a mérete 34 × 34. Másold le kétszer (`Pip2`, `Pip3`), a **Pos X** értékük `58` és `102`.
4. A `ShardPips` objektumra **Add Component > Shard Pips**. A **Shard** mezőbe a `RuneShard` adatlap, a **Pips** listába sorban a három kép kerül.
5. Lépj ki a prefabból. A jelenetben jelöld ki a `HUD/ShardPips` objektumot, és az **Inventory** mezőbe húzd a `Player` objektumot. Ez a kötés itt is a jelenetben marad, ahogy a HUD többi, hősre mutató mezője (15. fejezet).

<p class="figure"><img class="shot" src="img/ch20-hud-shardpips.png" alt="Az Inspector a ShardPips objektummal: a Shard Pips componentben Inventory: Player (Inventory), Shard: RuneShard (Item Data), Pips: 3 elem, alatta a Full Color fehér és az Empty Color szürke színmezője" width="400"></p>

**Képernyőkép:** az első szilánk a fennsík szélén, a jobb felső sarokban a szilánkjelző.

<p class="figure"><img class="shot" src="img/ch20-shard-game.jpg" alt="A Game nézet: a hős a fennsík szélén áll, előtte lebeg egy rúnaszilánk; a jobb felső sarokban az érmeszámláló alatt három szilánk képe, közülük az első világít, a másik kettő sötét" width="747"></p>

① a szilánk a pályán · ② a jelző: egy megvan, kettő hiányzik

## 20.4 A kijárat

A kijárat egy kőív. Két állapota van: **sötét**, amíg a hősnél nincs meg a három szilánk, és **izzó**, amikor megvan. Az izzó kapuhoz elég hozzáérni.

### A script

Új **MonoBehaviour Script**, a neve `ExitPortal`:

```csharp
using UnityEngine;
using UnityEngine.SceneManagement;

[RequireComponent(typeof(AudioSource))]
public class ExitPortal : MonoBehaviour
{
    [SerializeField] private Inventory _inventory;
    [SerializeField] private ItemData _shard;
    [SerializeField] private int _required = 3;
    [SerializeField] private string _nextScene;
    [SerializeField] private GameObject _glow;
    [SerializeField] private AudioClip _readySound;

    private AudioSource _source;
    private bool _isReady;

    private void Awake()
    {
        _source = GetComponent<AudioSource>();
    }

    private void OnEnable()
    {
        _inventory.Changed += Inventory_Changed;
    }

    private void OnDisable()
    {
        _inventory.Changed -= Inventory_Changed;
    }

    private void Start()
    {
        Refresh();
    }

    private void Inventory_Changed()
    {
        Refresh();
    }

    private void Refresh()
    {
        bool ready = _inventory.CountOf(_shard) >= _required;

        if (ready && !_isReady && _readySound != null)
        {
            _source.PlayOneShot(_readySound);
        }

        _isReady = ready;
        _glow.SetActive(ready);
    }

    private void OnTriggerEnter2D(Collider2D other)
    {
        if (!_isReady)
        {
            return;
        }

        // A halott hős teste még beleeshet a kapuba: őt már nem engedjük tovább.
        if (other.TryGetComponent(out Health health) && health.IsDead)
        {
            return;
        }

        for (int i = 0; i < _required; i++)
        {
            _inventory.TryRemove(_shard);
        }

        SceneManager.LoadScene(_nextScene);
    }
}
```

- **A kapu is feliratkozó.** Ugyanarra a `Changed` eseményre figyel, mint a szilánkjelző, és ugyanazt kérdezi a táskától (`CountOf`). A kettő nem tud egymásról, és nem is kell tudniuk: a HUD pöttyei és a kapu izzása azért jár mindig együtt, mert **ugyanabból a számból** dolgoznak.
- **`_glow.SetActive(ready)`.** Az izzás a kapu gyerekobjektuma, amelyet a script ki- és bekapcsol. A `SetActive` az objektum pipája az Inspector tetején: a kikapcsolt objektum nem látszik, és a componentjei nem futnak.
- **`ready && !_isReady`.** A hang csak a **változás** pillanatában szól: akkor, amikor a kapu az imént még nem volt nyitva, most pedig igen. E nélkül a hang minden olyan alkalommal megszólalna, amikor a táska változik, és a szilánkok megvannak (például ha a nyitott kapu előtt megiszol egy bájitalt).
- **Az `OnTriggerEnter2D` nem nézi, ki ért hozzá.** Nem kell: a kapu a `Pickup` layerre kerül, az pedig csak a `Player` layerrel ütközik (19.4. pont). A tűzgolyó átrepül rajta, a goblin nem veszi észre.
- **A halott hős nem lép át.** A hős teste a halála után még egy másodpercig a pályán marad, mielőtt a jelenet újratöltődik (10. fejezet). Ha éppen a nyitott kapu fölött hal meg, a teste beleesik, és a kapu e vizsgálat nélkül továbbengedné: a következő pályán teli élettel állna. Ez nem kitalált eset: a gépi próbán a kapu fölött megölt hős 0,4 másodperc múlva a második pályán volt. Az `IsDead` a `Health` tulajdonsága (11. fejezet).
- **A szilánkok elfogynak.** A terv szerint a szilánk a pályához tartozik (*removed when the level ends*): a kapu elveszi őket, mielőtt továbbenged. A `TryRemove` egy darabot vesz ki, ezért hívjuk annyiszor, ahány kell.
- **`SceneManager.LoadScene(_nextScene)`.** A 10. fejezetben sorszámmal töltöttünk újra jelenetet (`buildIndex`), mert ugyanazt kellett újratölteni. Itt **név** áll, és szándékosan az Inspectorban: ugyanaz a script minden pályán más nevet kap, a kód változatlan.

> **A jelenet neve szöveg.** A fordító nem tudja ellenőrizni: ha `Level2`-t írsz `Level02` helyett, a játék csak akkor szól, amikor a hős már a kapuban áll. Ezért érdemes a kaput rögtön kipróbálni, amint egy új pályára leteszed.

### A prefab

1. Üres GameObject a jelenetben, a neve `Portal`, **Layer:** `Pickup`.
2. **Add Component > Sprite Renderer:** **Sprite:** `Portal`, **Sorting Layer:** `Midground`, **Order in Layer:** `4`. A kapu így a hős mögött áll, a hős átsétál előtte.
3. **Add Component > Box Collider 2D:** **Is Trigger** bepipálva, **Size** 1.5 × 3, **Offset** (0, 1.5). A doboz a kapu **nyílása**, nem az egész kőív: a hősnek be kell lépnie a kapuba, nem elég súrolnia az oszlopot.
4. **Add Component > Audio Source:** a **Play On Awake** pipáját vedd ki, az **Output** legyen `Sfx` (16. fejezet), a **Pitch** `0.7`.
5. A `Portal` alá hozz létre egy gyereket, a neve `Glow`: **Position** (0, 0.125), Sprite Renderer: **Sprite:** `PortalGlow`, **Sorting Layer:** `Midground`, **Order in Layer:** `3`. Az izzás a kőív **mögé** kerül, így a kép széle nem lóg ki az ív alól. Végül vedd ki a `Glow` pipáját az Inspector tetején: a kapu sötéten indul.
6. A `Portal` objektumra **Add Component > Exit Portal:** **Shard:** `RuneShard`, **Required:** `3`, **Glow:** a `Glow` gyerek, **Ready Sound:** `phaserUp5` (a Kenney Digital Audio csomagból). Ez a hang szól a spóra becsapódásakor is; a 0,7-es **Pitch** miatt itt mélyebben és lassabban szól, a fül más hangnak hallja (18.7. pont).
7. Húzd a `Portal` objektumot a `Prefabs` mappába, aztán a jelenetbeli példányt tedd a `Level` alá: **Position** (136.25, 2), a pálya végi domb tetejére. A domb nagy fenyője (`Decor/Tree_L`) éppen itt áll, és a törzse kitöltené a kapu nyílását: told balra, a **Position X** értéke legyen `132`. Az **Inventory** mezőbe húzd a `Player` objektumot, a **Next Scene** mezőbe írd: `Level02`.

Az **Inventory** és a **Next Scene** a jelenetben kap értéket, nem a prefabban: az egyik a jelenet hősére mutat, a másik pályánként más.

**Képernyőkép:** a `Portal` a jelenetben, az Inspectorban az **Exit Portal** component.

<p class="figure"><img class="shot" src="img/ch20-portal-inspector.png" alt="Az Inspector a Portal objektummal: Layer: Pickup; az Exit Portal componentben Inventory: Player (Inventory), Shard: RuneShard (Item Data), Required: 3, Next Scene: Level02, Glow: Glow, Ready Sound: phaserUp5" width="400"></p>

Próbáld ki. Sétálj a kapuhoz szilánk nélkül: sötét, és átmehetsz rajta, mintha ott sem volna. Gyűjtsd össze a hármat: a harmadiknál megszólal a hang, a kapu felizzik, a HUD három pöttye világít.

**Képernyőkép:** a kapu két szilánkkal és hárommal.

<p class="figure"><img class="shot" src="img/ch20-portal-states.jpg" alt="Két Game nézet egymás mellett. Balra a hős a sötét kőív előtt áll, a HUD-on két szilánk világít. Jobbra ugyanott az ív belsejében narancssárga örvény izzik, a HUD-on mindhárom szilánk világít" width="747"></p>

① két szilánk: a kapu sötét · ② három szilánk: a kapu nyitva

Most lépj bele. A kapu kialszik, a három szilánk eltűnik a HUD-ról, a hős pedig ott áll, ahol volt. A Console-ban piros sor jelent meg:

```
Scene 'Level02' couldn't be loaded because it has not been added to the active build profile
or shared scene list or the AssetBundle has not been loaded.
To add a scene to the active build profile or shared scene list use the menu File->Build Profiles
```

A kapu azt tette, amit kértünk tőle: elvette a szilánkokat, és betöltötte volna a `Level02` jelenetet, csak éppen ilyen jelenet még nincs. (Hogy a szilánkok közben odalettek, az a kapu hibája; a 2. feladat kijavítja.) Állítsd le a játékot: jöhet a második pálya.

## 20.5 A második pálya

Új pályát kétféleképpen lehet kezdeni: üres jelenetből, vagy egy meglévő **másolatából**. Az üres jelenetbe mindent újra be kellene tenni és kötni (hős, kamera, határok, HUD, zene, háttér), a másolatban minden ott van, és működik. A másolatot választjuk, aztán kicseréljük benne azt, ami pályánként más.

1. Mentsd a jelenetet (**Ctrl+S**). A Project ablakban jelöld ki a `Scenes/Level01` jelenetet, és nyomd meg a **Ctrl+D** billentyűt. Nevezd át a másolatot `Level02`-re (**F2**).
2. Nyisd meg a `Level02` jelenetet dupla kattintással. A Hierarchy tetején most ez a név áll; minden, amit innentől csinálsz, ebbe a jelenetbe kerül, a `Level01` érintetlen marad.

**Mi másolódott, és mi nem?** A Hierarchyben kék kockával jelölt objektumok prefabpéldányok: a `Player`, a `HUD`, a goblinok, a ládák, a kapu. Belőlük nem lett új minta, csak új **példány**: ha később a `Player` prefabon változtatsz, mindkét pályán változik a hős. Ezért nem baj, hogy most két jelenetben van `Player` és `HUD`. Ami nem prefab (a `Grid` a kifestett csempékkel, a `CameraBounds`, a `KillZone`, a `Decor` díszei), az valódi másolat: a két jelenetben egymástól függetlenül él.

A felülírások is átjöttek. A `Goblin_A` második **Loot Drop** componentje itt is mindig kulcsot dob, a `HUD` mezői itt is a `Player` objektumra mutatnak, mégpedig **ennek** a jelenetnek a `Player` objektumára: a jeleneten belüli hivatkozásokat a Unity a másolatban a másolat objektumaira köti át.

### Az új pálya

A próbapálya 64 mező hosszú, és ugyanazokból az elemekből áll, mint az első: lépcső, szakadék, goblin, tüske, gomba a párkányon, domb a kijárattal. A talajt a 17. fejezet módszerével fested át (Tile Palette, `WoodsGround` Rule Tile): előbb a radírral (**D**) töröld a régit, aztán fesd meg az újat.

| Mezők (X) | A talaj teteje (Y) | Mi van ott? |
|---|---|---|
| 0–1 | 6 | fal: balra nincs tovább |
| 2–11 | 0 | kezdőhely, teleportkő |
| 12–13 | 1 | lépcső |
| 14–19 | 2 | láda (benne az első szilánk) |
| 20–22 | nincs talaj | szakadék |
| 23–31 | 2 | goblin (nála a második szilánk) |
| 32–33 | 0 | lépcső lefelé |
| 34–43 | -2 | völgy: tüske, fölötte gomba a párkányon, alatta a harmadik szilánk |
| 44–45 | 0 | lépcső fölfelé |
| 46–51 | 2 | goblin |
| 52–61 | 3 | domb, rajta a kijárat |
| 62–63 | 9 | fal: jobbra nincs tovább |

Az objektumok. Ami az első pályáról megmaradt, azt **áthelyezed**; ami fölösleges, azt törlöd.

| Objektum | Mi történjen vele? |
|---|---|
| `Player` | marad a helyén: (5.5, 0) |
| `Level/Gate`, `Crate_B`…`Crate_F`, `Spikes_B`…`Spikes_H`, `Enemies/Goblin_C` | törlöd |
| `Level/Pickups` gyerekei | mindet törlöd, az alábbiakat teszed a helyükre |
| `Crate_A` | **Position** (16.5, 2.375) |
| `Goblin_A`, `Goblin_B` | (27, 2) és (48.5, 2) |
| `Spikes_A` | (38, -2) |
| `MushroomLedge`, `SporeMushroom` | (40.5, 1) és (40.5, 1.5) |
| `Portal` | (58.5, 3); **Next Scene:** `Level01` |
| `CameraBounds` | **Position** (32, 2), a Box Collider 2D **Size** értéke 64 × 22 |
| `KillZone` | **Position** (32, -11), **Size** 84 × 2 |
| `Decor` | a régi fák és bokrok a levegőben maradtak: töröld a gyerekeit, és díszítsd újra a pályát a 17.10. pont szerint |

A kijárat egyelőre **visszavisz** az első pályára. Körbe lehet járni a két pályát, ami próbálgatáshoz éppen jó; a győzelem képernyője a következő fejezetben kerül a helyére.

A felvehető tárgyak a `Level/Pickups` alatt: három érme a kezdőhelyen (7.5, 8.5 és 9.5; Y: 0.75), három a szakadék fölött ugyanazzal az ívvel, mint az első pályán (20.5, 21.5, 22.5; Y: 4.6, 5.1, 5), három a dombon (54.5, 55.5, 56.5; Y: 3.75), egy életital (30.5, 2.6) és egy manaital (44.5, 0.6).

### Három szilánk, háromféleképpen

Az első pályán mindhárom szilánk a földön feküdt. Itt az előző fejezet mindhárom eszköze előkerül:

- **A földön.** `RuneShardPickup` a `Pickups` alá, a neve `RuneShard_C`, **Position** (41.5, -1.25): a völgyben, a gomba párkánya alatt. Aki érte megy, azt a gomba végig lövi.
- **A ládában.** Jelöld ki a `Crate_A` ládát. A **Loot Drop** componenten: **Chance** `1`, a **Drops** lista egyetlen eleme a `RuneShardPickup`, **Min Count** és **Max Count** `1`. Ez a láda mindig szilánkot ad; a többi láda (ha teszel még a pályára) a prefab szabálya szerint dob.
- **A goblinnál.** A `Goblin_A` **második** Loot Drop componentjén a **Drops** elemét cseréld `IronKeyPickup`-ról `RuneShardPickup`-ra. A **Chance** már `1`: ezt a másolat az első pályáról hozta.

Mindhárom a jelenetben marad felülírásként, a prefabokhoz nem nyúlunk (19.10. pont). A pályatervező így dönt arról, **ki** hordja a szilánkot, miközben a goblin és a láda scriptje semmit nem tud a szilánkokról.

<p class="figure"><img class="shot" src="img/ch20-valley.jpg" alt="A Game nézet a második pálya völgyében: a hős a völgy alján áll, előtte három tüske, fölöttük a párkányon spóragomba, a párkány alatt lebeg a rúnaszilánk" width="747"></p>

① a tüske · ② a gomba a párkányon · ③ a harmadik szilánk (a kép már az alkonyi fénnyel készült, amelyet a következő lépés állít be)

### Alkonyi fény

A másolat pontosan úgy néz ki, mint az eredeti. Egyetlen beállítás elég ahhoz, hogy a játékos érezze: máshol jár.

Jelöld ki a `GlobalLight2D` objektumot. A **Light 2D** componenten a **Color** legyen `FF9CD0` (halvány rózsaszín), az **Intensity** maradjon `1`. A Global Light a jelenet minden megvilágított képére hat, és a színeiket **megszorozza** a sajátjával: a türkiz háttérből mélykék lesz, a fűből szalmasárga, a földből bordó. A HUD-ra nem hat, mert az nem a jelenet fényében áll. A fényekről a 27. fejezet szól részletesen; az 1. fejezet „ne állítgasd” kérése alól ez az egy mező most kivétel.

> **Miért nem színezzük át a képeket?** Lehetne: a Sprite Renderer **Color** mezője és a Tilemap **Color** mezője is megszorozza a kép színeit. De akkor minden objektumon külön kellene beállítani, és az új objektum mindig a régi színében érkezne. A fény egy helyen van, és arra is hat, amit csak később teszel a pályára.

**Képernyőkép:** a `Level02` a Scene nézetben, teljes hosszában.

<p class="figure"><img class="shot" src="img/ch20-level02-scene.jpg" alt="A Scene nézet a Level02 pályával: balról jobbra a kezdőhely a teleportkővel, lépcső, láda, szakadék, fennsík goblinnal, völgy tüskékkel és a párkányon álló gombával, újabb fennsík goblinnal, végül a domb a kőívvel; a színek az alkonyi fénytől melegebbek" width="747"></p>

① kezdőhely · ② láda (szilánk) · ③ szakadék · ④ goblin (szilánk) · ⑤ völgy: tüske, gomba, alatta szilánk · ⑥ goblin · ⑦ kijárat

A képen a háttér ki van kapcsolva, hogy a pálya alakja látsszon.

### A Scene List

A `LoadScene` csak olyan jelenetet tud betölteni, amely szerepel a játék jelenetei között (10. fejezet).

1. A `Level02` jelenet legyen nyitva. **File > Build Profiles**, bal oldalt **Scene List**, majd az **Add Open Scenes** gomb.
2. A listában most két sor áll: `_Project/Scenes/Level01` a 0-s, `_Project/Scenes/Level02` az 1-es sorszámmal. A kész játék a 0-s jelenettel indul, ezért a sorrend számít: ha fordítva állnak, húzd a helyére az egyiket.

**Képernyőkép:** a Scene List a két pályával.

<p class="figure"><img class="shot" src="img/ch20-scene-list.png" alt="A Build Profiles ablak, bal oldalt a Scene List kijelölve; a listában két sor: _Project/Scenes/Level01 a 0-s és _Project/Scenes/Level02 az 1-es sorszámmal, alatta az Add Open Scenes gomb" width="560"></p>

Mentsd a jelenetet, és nyisd meg újra a `Level01` jelenetet: a próbát mindig az első pályáról indítjuk.

## 20.6 Az első átlépés

Indítsd el a játékot, és játszd végig az első pályát úgy, hogy figyeled, mid van. Vegyél fel néhány érmét és egy-két bájitalt, győzz le egy goblint (hátha ad töltetet), gyűjtsd össze a három szilánkot, és lépj a kapuba.

A második pálya betöltődik, a fény alkonyi, a hős a teleportkőnél áll. A HUD pedig ezt mutatja:

| | A kapu előtt | A kapu után |
|---|---|---|
| érmék | amennyit összeszedtél | `0` |
| gyorssáv | bájitalok, talán egy kulcs | üres |
| töltetek | amennyit szereztél | egy sem |
| szilánkok | három | egy sem |
| élet, mana | amennyi maradt | teli |
| zene | szól | **elölről** kezdődik |

A szilánkok eltűnése szándékos: a kapu elvette őket. A többi nem az.

**Miért veszett el?** A `LoadScene` a régi jelenet **minden** GameObjectjét megsemmisíti, mielőtt az újat betölti (10.4. pont). A `Level01` hőse megszűnt, vele az `Inventory`, a `Wallet` és az `Embers` componentje, bennük a számokkal. A `Level02` hőse **másik objektum**: ugyanabból a prefabból készült, de most jött létre, az `Awake` metódusai most futottak le, a táskája üres tömb. A játékos egyetlen hőst lát; a Unity kettőt, és a kettő között nincs semmi kapcsolat.

Ugyanez történt eddig minden halálnál is, csak ott nem tűnt fel, mert a pálya is elölről indult.

Három út van arra, hogy valami túlélje a jelenet cseréjét:

| Megoldás | Hogyan? | Mikor jó? | Mi az ára? |
|---|---|---|---|
| **maga az objektum marad meg** | `DontDestroyOnLoad(gameObject)`: a Unity nem semmisíti meg a jelenettel | ha az objektum minden jelenetben ugyanaz, és senki nem hivatkozik rá a jelenetből (zene) | az új jelenetben is ott a saját példánya: kettő lesz belőle, és valakinek el kell tűnnie |
| **az adat marad meg, az objektum nem** | az értékeket a váltás előtt eltesszük egy helyre, amely nem tartozik jelenethez, utána visszatöltjük | ha kevés, jól körülírható adatról van szó (táska, érmék) | el kell dönteni, **mi** az adat; és a helynek, ahová tesszük, megvan a maga csapdája (20.8. pont) |
| **az adat fájlba kerül** | mentés és betöltés | ha a játék bezárását is túl kell élnie | a legtöbb munka: a 25. fejezet témája |

A hősre az első út nem jó. Ha a `Level01` hőse megmaradna, a `Level02` saját `Player` objektuma mellé érkezne: két hős, két táska, és a HUD a rosszat mutatná. A második pálya `Player` objektumát törölni lehetne, de akkor a `Level02` jelenetet nem lehetne önmagában elindítani és kipróbálni, a kamera és a HUD pedig hiába keresné, kire mutasson.

A hős tehát minden pályán új lesz, és az **adatait** visszük át. A zenére viszont éppen az első út illik (20.9. pont).

## 20.7 A megőrzött adatok

### Hová tegyük?

Olyan hely kell, amely **nem GameObject**, mert a GameObject a jelenettel megy. A C# ad ilyet: a **statikus** (`static`) osztályt.

Eddig minden osztályunkból **példány** készült: az `Inventory` scriptből annyi táska van, ahány GameObjectre rátettük, és mindegyiknek saját rekeszei vannak. A statikus osztályból nem készül példány. A mezői **egyszer** léteznek az egész programban, és nem egy objektumhoz tartoznak, hanem magához az osztályhoz: a nevével éred el őket (`GameSession.Coins`), bárhonnan, `GetComponent` és Inspector-mező nélkül. Mivel nincs GameObjectje, a jelenet cseréje nem ér el hozzá.

Találkoztál már ilyennel, csak nem neveztük meg: a `Time.deltaTime`, a `Mathf.Max`, a `Random.value`, a `Physics2D.OverlapCircle` mind statikus tag. Senki nem írt `new Time()` sort.

Új script (**Empty C# Script**), a neve `GameSession`:

```csharp
public static class GameSession
{
    public static bool HasData { get; private set; }

    public static int Coins { get; private set; }

    public static int Embers { get; private set; }

    public static ItemStack[] Slots { get; private set; }

    public static void Save(int coins, int embers, ItemStack[] slots)
    {
        Coins = coins;
        Embers = embers;
        Slots = slots;
        HasData = true;
    }

    public static void Clear()
    {
        Coins = 0;
        Embers = 0;
        Slots = null;
        HasData = false;
    }
}
```

- **`static class`:** az osztályból nem lehet példányt készíteni, és minden tagjának statikusnak kell lennie. Nem `MonoBehaviour`: nem kerül GameObjectre.
- **`{ get; private set; }`:** az értéket bárki olvashatja, de írni csak az osztály maga tudja, a `Save` és a `Clear` metódusban. Ez itt fontosabb, mint máshol: a statikus adatot **bárhonnan** el lehet érni, tehát bárhonnan el is lehetne rontani. Így egyetlen ajtó vezet be.
- **`HasData`:** a játék első indításakor még senki nem mentett semmit. A hősnek tudnia kell, hogy a munkamenet (session) üres, és akkor nem kell visszatöltenie semmit.
- **Mi nincs benne?** Az élet és a mana. Ez döntés: minden pályát teli élettel és teli manával kezd a hős. (A 6. feladat megfordítja.)

Mentéskor a Console-ban sárga figyelmeztetések jelennek meg (`UAL0010`, `UAL0013`). Nem hibák, a játék fut tőlük; a 20.8. pont róluk szól, addig hagyd őket.

> **A statikus adat kényelmes, és ezért veszélyes.** Ami bárhonnan elérhető, arról nehéz megmondani, ki változtatta meg. Egy nagy játékban, ahol minden statikus, senki nem tudja követni, mi mitől függ. Itt azért vállalható, mert kicsi és zárt: három szám és egy tömb, egyetlen író (`Save`), és pontosan két hely a játékban, amely hozzányúl.

### Ki tölti fel, ki olvassa ki?

A `GameSession` csak tárol. Kell valaki a hősön, aki a pálya végén beleteszi az adatokat, a pálya elején kiveszi. Ehhez a három componentnek, amely az adatokat őrzi, előbb meg kell engednie, hogy **beállítsák** az értékét. Eddig egyik sem engedte: érmét csak hozzáadni lehetett, töltetet csak szerezni és költeni.

A `Wallet` scriptbe, az `Add` után:

```csharp
    public void Set(int coins)
    {
        _coins = coins;
        OnCoinsChanged();
    }
```

Az `Embers` scriptbe, a `TrySpend` után:

```csharp
    public void Set(int embers)
    {
        _currentEmbers = Mathf.Clamp(embers, 0, _maxEmbers);
        OnEmbersChanged();
    }
```

Mindkettő **szól**, hogy változott: a HUD így magától frissül, amikor a hős megkapja a régi értékeit. Az `Embers` a határok közé is szorítja az értéket (`Mathf.Clamp`): ami kívülről jön, azt ellenőrizni kell.

Az `Inventory` scriptbe, a `CountOf` után:

```csharp
    public ItemStack[] CopySlots()
    {
        ItemStack[] copy = new ItemStack[_slots.Length];

        for (int i = 0; i < _slots.Length; i++)
        {
            if (_slots[i] != null)
            {
                copy[i] = new ItemStack(_slots[i].Item, _slots[i].Count);
            }
        }

        return copy;
    }

    public void Restore(ItemStack[] saved)
    {
        for (int i = 0; i < _slots.Length; i++)
        {
            _slots[i] = null;

            if (i < saved.Length && saved[i] != null)
            {
                _slots[i] = new ItemStack(saved[i].Item, saved[i].Count);
            }
        }

        OnChanged();
    }
```

Mindkét metódus **új kötegeket** készít (`new ItemStack(...)`), pedig egyszerűbb is lehetne: a `CopySlots` visszaadhatná magát a `_slots` tömböt, a `Restore` pedig egyszerűen betehetné a mentett kötegeket a rekeszekbe (`_slots[i] = saved[i];`). Hogy ez miért volna hiba, arra a fejezet egyik legfontosabb bekezdése felel.

### Hivatkozás és másolat

A tömb és az `ItemStack` **referenciatípus**. A változóban nem maga a köteg van, hanem egy hivatkozás rá: egy cím, amely megmondja, hol van a memóriában. Ha a `Restore` a mentett kötegeket úgy tenné a rekeszekbe, ahogy kapta őket, a hős táskája és a munkamenet **ugyanazokra a kötegekre** mutatna. Amikor a hős a második pályán megiszik egy életitalt, a köteg darabszáma eggyel csökken; és mivel köteg csak egy van, két névvel, a „mentésben” is csökken.

| | `_slots[i] = saved[i];` | `new ItemStack(...)` |
|---|---|---|
| hány köteg van? | egy, ketten mutatnak rá | kettő |
| a hős megiszik egy italt a pályán | a mentésben is eggyel kevesebb van | a mentés nem változik |
| mit kap vissza a hős a halála után? | amije a halálakor volt | amivel **megérkezett** |

A `Restore` ezért a munkamenet kötegeit nem veszi át, csak **leolvassa**: mindegyikről újat készít magának. A mentés így akkor is érintetlen marad, ha a hős a pályán mindenét elhasználja. Az olyan másolatot, amely a belső objektumokat is lemásolja, mély másolatnak (deep copy) hívják. Az `ItemData` adatlapot viszont nem másoljuk: az életital adatlapjából egy van az egész játékban, arra mindenki nyugodtan hivatkozhat.

**És a `CopySlots`?** Itt őszintének kell lenni: a mostani játékban a `return _slots;` is hibátlanul működne. A kapu a mentés után azonnal jelenetet vált, a régi hős megszűnik, a kötegeihez többé senki nem nyúl. A másolat mégis ott van, mert a szabály nem a mai helyzetről szól: **aki adatot ad ki a kezéből, másolatot ad.** Amint a mentés olyankor történik, amikor a hős utána tovább játszik (ellenőrzőpont a pálya közepén), a kiadott kötegek megint közösek volnának, és ugyanez a hiba visszajönne a másik irányból.

A két másolat tehát két irányban véd:

| Melyik? | Mitől védi a mentést? | Mikor számít? |
|---|---|---|
| `Restore` | attól, amit a hős a visszatöltés **után** tesz | már most: minden halálnál |
| `CopySlots` | attól, amit a hős a mentés **után** tesz | amint lesz ellenőrzőpont |

Az ilyen érintetlen másolat neve pillanatkép (snapshot): azt rögzíti, mi volt igaz **egy adott pillanatban**, és később sem változik.

### A híd

Új **MonoBehaviour Script**, a neve `PlayerSession`:

```csharp
using UnityEngine;

[RequireComponent(typeof(Inventory))]
[RequireComponent(typeof(Wallet))]
[RequireComponent(typeof(Embers))]
public class PlayerSession : MonoBehaviour
{
    private Inventory _inventory;
    private Wallet _wallet;
    private Embers _embers;

    private void Awake()
    {
        _inventory = GetComponent<Inventory>();
        _wallet = GetComponent<Wallet>();
        _embers = GetComponent<Embers>();
    }

    private void Start()
    {
        if (!GameSession.HasData)
        {
            return;
        }

        _wallet.Set(GameSession.Coins);
        _embers.Set(GameSession.Embers);
        _inventory.Restore(GameSession.Slots);
    }

    public void Save()
    {
        GameSession.Save(_wallet.Coins, _embers.CurrentEmbers, _inventory.CopySlots());
    }
}
```

- **Visszatöltés a `Start` metódusban, nem az `Awake`-ben.** Az `Inventory` az `Awake` metódusában hozza létre a rekeszek tömbjét, az `Embers` ott állítja be a kezdőértékét. Hogy egy GameObject componentjeinek `Awake` metódusai milyen sorrendben futnak, arra nem építhetünk; arra viszont igen, hogy a `Start` csak azután fut, hogy **minden** `Awake` lefutott (0. és 14. fejezet). A `Start`-ban a táska már biztosan létezik, és a kezdőértékeket felülírhatjuk.
- **A `Save` nyilvános,** mert nem a hős dönti el, mikor kell menteni, hanem a kapu.

Tedd rá a hősre: nyisd meg a `Player` prefabot, **Add Component > Player Session**.

Végül a kapu. Az `ExitPortal` `OnTriggerEnter2D` metódusa így változik:

```csharp
    private void OnTriggerEnter2D(Collider2D other)
    {
        if (!_isReady)
        {
            return;
        }

        // A halott hős teste még beleeshet a kapuba: őt már nem engedjük tovább.
        if (other.TryGetComponent(out Health health) && health.IsDead)
        {
            return;
        }

        if (!other.TryGetComponent(out PlayerSession session))
        {
            return;
        }

        for (int i = 0; i < _required; i++)
        {
            _inventory.TryRemove(_shard);
        }

        session.Save();
        SceneManager.LoadScene(_nextScene);
    }
```

A sorrend a lényeg: előbb a szilánkok kerülnek ki a táskából, **utána** készül a pillanatkép, és csak a legvégén jön a jelenetváltás. Ha a mentés a szilánkok elvétele előtt állna, a hős három szilánkkal érkezne a következő pályára, és a kapuja már nyitva várná.

Próbáld ki ugyanazt, mint az előbb. A második pályán az érmék száma, a bájitalok és a töltetek megvannak, a szilánkjelző sötét.

**Képernyőkép:** megérkezés a második pályára.

<p class="figure"><img class="shot" src="img/ch20-arrive.jpg" alt="A Game nézet a második pályán, alkonyi fényben: a hős a teleportkő mellett áll, a HUD-on tizenkét érme, a gyorssávon két életital és egy manaital, a töltetjelzőn két töltet világít, a három szilánk helye sötét" width="747"></p>

① az érmék megvannak · ② a táska megvan · ③ a töltetek megvannak · ④ a szilánkok a kapunál maradtak

### A halál, még egyszer

Most gyűjts valamit a második pályán, aztán ugorj a szakadékba. A jelenet újratöltődik (10. fejezet), a hős megint új objektum, a `PlayerSession` `Start` metódusa megint lefut, és visszatölti a pillanatképet. A hős azzal kezdi újra a pályát, amivel **megérkezett**: amit a halála előtt itt szedett össze, az elveszett, de amit az első pályáról hozott, az megvan.

Ezt nem kellett külön megírni. A halál és a pályaváltás a hős szemszögéből ugyanaz: új jelenet, új objektum, és valaki megmondja neki, mije van. A terv ennyit kér: *restart … with the inventory at that checkpoint*. Ellenőrzőpontunk még nincs, tehát az „ellenőrzőpont” most a pálya eleje.

Az első pályán a kapu előtt meghalva a táska ugyanúgy kiürül, mint eddig: ott még senki nem mentett, a `HasData` hamis.

## 20.8 A statikus adat csapdája

Amikor a `GameSession` scriptet elmentetted, a Console-ban öt sárga sor jelent meg, és azóta ott van: egy az osztályról, és egy-egy a négy tulajdonságáról. Az első így kezdődik:

```
warning UAL0010: A type with static fields, automatic properties or events must have a
Unity.Scripting.LifecycleManagement.AutoStaticsCleanup or NoAutoStaticsCleanup attribute. […]
Static members: HasData, Coins, Embers, Slots.
```

<p class="figure"><img class="shot" src="img/ch20-static-warning.png" alt="A Console ablak sárga figyelmeztetésekkel, mind a GameSession.cs fájlra mutat; négy sor látszik, az ötödikhez görgetni kell; a jobb felső sarokban a számláló: 0 hiba, 5 figyelmeztetés" width="747"></p>

A figyelmeztetés nem hiba: a játék fut. De a jegyzet elejétől az a szabály, hogy a Console **üres**, és ez a sor ráadásul egy valódi csapdára mutat. Előbb lépj bele, utána megszüntetjük.

1. Indítsd el a játékot az első pályán. Szedj össze néhány érmét és a három szilánkot, és lépj át a kapun. (Ezzel a `GameSession` megtelt.)
2. Állítsd le a Play módot.
3. Indítsd el **újra**. A hős az első pálya elején áll, a HUD-on pedig ott vannak az előző játék érméi.

A játék el sem kezdődött, és a hősnél már ott az előző menet zsákmánya. A jelenet objektumai rendben újra létrejöttek; a `GameSession` értékei viszont **túlélték a Play leállítását**.

**Miért?** A statikus adat nem a jelenethez tartozik, hanem a betöltött **kódhoz**. A szerkesztő a Play indításakor kétféle dolgot tölthet újra: a jelenetet és a kódot. A kód és a hozzá tartozó statikus adatok együttesét a Unity *domain*nek hívja; az újratöltése a *domain reload*. Ez lassú (minden Play indítása másodpercekkel tovább tartana), ezért a Unity 6.7 új projektjeiben alapértelmezés szerint ki van kapcsolva:

**Edit > Project Settings > Editor**, az **Enter Play Mode Settings** részben a **When entering Play Mode** értéke *Reload Scene only*.

<p class="figure"><img class="shot" src="img/ch20-enter-play-mode.png" alt="A Project Settings ablak Editor lapjának részlete: Enter Play Mode Settings, alatta a When entering Play Mode legördülő lista, a kiválasztott érték: Reload Scene only" width="560"></p>

A jelenet tehát minden indításkor tiszta lappal kezd, a kód viszont **ugyanaz a betöltött példány** marad, a statikus értékeivel együtt. Eddig ez nem tűnt fel, mert a projektben egyetlen saját statikus mező sem volt.

| A beállítás értéke | A jelenet objektumai | A statikus adatok | A Play indítása |
|---|---|---|---|
| *Reload Domain and Scene* | újra létrejönnek | alaphelyzetbe állnak | lassú |
| *Reload Scene only* (alapérték) | újra létrejönnek | **megmaradnak** | gyors |

> **A kész játékban ez a hiba nincs meg.** Ott minden indítás új program, üres statikus adatokkal. A csapda a szerkesztőé: a teszt mást mutat, mint amit a játékos látni fog. Ettől veszélyes: az ember hajlamos a szerkesztőben látott viselkedéshez igazítani a kódot.

A beállítást **ne** írd át: a gyors indítás megéri. Ehelyett azt kérjük a Unitytől, amit a figyelmeztetés is javasol. A `GameSession` eleje így változik:

```csharp
using Unity.Scripting.LifecycleManagement;

[AutoStaticsCleanup]
public static partial class GameSession
{
```

- **`[AutoStaticsCleanup]`:** arra kéri a Unityt, hogy a Play mód minden indításakor állítsa **alaphelyzetbe** az osztály statikus tagjait. Az alaphelyzet az, amit a deklaráció mond: ahol nincs megadva kezdőérték, ott a típus alapértéke (`false`, `0`, `null`). A `HasData` tehát minden indításkor hamis, és a hős nem tölt vissza semmit.
- **`partial`:** az osztály több darabban is megírható, akár több fájlban. A másik darabot itt nem te írod: a visszaállító kódot a Unity **generálja** fordításkor, és a `partial` szó engedi meg neki, hogy a te osztályodhoz hozzátegye. A generált darabot nem látod a Project ablakban, és nem kell vele törődnöd.

Mentsd el. A sárga sorok eltűnnek a Console-ból, és a három lépés megismétlésekor a hős üres táskával indul.

> **Régebbi anyagokban** ugyanerre egy kézzel írt metódust találsz, amelyet a `[RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.SubsystemRegistration)]` attribútum futtat le minden indításkor. Az is működik. A 6.7 azonban minden statikus tagról **döntést** kér: vagy a Unity állítsa vissza (`AutoStaticsCleanup`), vagy kimondod, hogy szándékosan nem kéred (`NoAutoStaticsCleanup`), például mert magad intézed. Amíg egyik sincs ott, a figyelmeztetés marad.

A `Clear` metódusra így a Play indításakor nincs szükség. Azért marad meg, mert a játékon **belül** is kell majd üríteni: amikor a játékos új játékot kezd (5. feladat, és a következő fejezet főmenüje).

## 20.9 Zene, amely nem szakad meg

A táska megvan, a zene viszont minden kapunál és minden halálnál **elölről** kezdődik. A `Music` objektum a jelenet része: megsemmisül a jelenettel, az új jelenet `Music` objektuma pedig az elejéről indítja a számot.

A zenére az a megoldás illik, amelyet a hősnél elvetettünk: maga az **objektum** maradjon meg. A zene minden pályán ugyanaz, a jelenetből senki nem hivatkozik rá, és nincs benne semmi, amit pályánként újra kellene kezdeni.

Új **MonoBehaviour Script**, a neve `PersistentMusic`:

```csharp
using Unity.Scripting.LifecycleManagement;
using UnityEngine;

public partial class PersistentMusic : MonoBehaviour
{
    [AutoStaticsCleanup]
    private static PersistentMusic _instance;

    private void Awake()
    {
        if (_instance != null)
        {
            Destroy(gameObject);
            return;
        }

        _instance = this;
        DontDestroyOnLoad(gameObject);
    }
}
```

- **`DontDestroyOnLoad(gameObject)`:** a Unity ezt az objektumot átteszi egy külön, mindig betöltött jelenetbe, amelynek a neve `DontDestroyOnLoad`. A `LoadScene` ehhez nem nyúl. Csak a Hierarchy **gyökerében** álló objektummal működik; a `Music` ott áll.
- **Miért kell az `_instance`?** Mert a `Level02` jelenetnek is van `Music` objektuma (a másolat hozta), és a `Level01` újratöltésekor is érkezik egy. A megmaradt zene mellé minden jelenetváltásnál beállna egy második, harmadik: a számok egymásra szólnának. A statikus `_instance` mező megjegyzi az **első** példányt. Aki később érkezik, és azt látja, hogy a hely foglalt, megszünteti magát, mielőtt megszólalna.
- **`_instance` statikus, de `private`:** minden `PersistentMusic` példány ugyanazt az egy mezőt látja (ezért tudja az új, hogy van már régi), kívülről viszont senki nem éri el.
- **`[AutoStaticsCleanup]` és `partial`:** statikus mező, tehát ugyanaz a döntés kell hozzá, mint az előző pontban. Itt az attribútum egyetlen mezőn áll, nem az egész osztályon; a `partial` így is kell. A Play leállításakor a megmaradt `Music` objektum is megsemmisül, a mező pedig a következő indításra kiürül.

Ezt a mintát egykének (singleton) hívják: *ebből pontosan egy lehet*. Sok Unity-projekt mindenre ezt használja (`GameManager.Instance`, `AudioManager.Instance`), és a végén minden mindenről tud. Itt szándékosan a legszűkebb változata áll: az egyke **senkinek nem adja oda magát**, csak arra ügyel, hogy egyedül maradjon.

1. Nyisd meg a `Level01` jelenetet, jelöld ki a `Music` objektumot: **Add Component > Persistent Music**.
2. Nyisd meg a `Level02` jelenetet, és tedd ugyanezt. (A jelenet másolásakor a script még nem volt a `Music` objektumon. Ha a `Music` prefab lenne, elég volna egy helyen.)

Play. Lépj át a kapun: a zene megszakítás nélkül szól tovább. Közben nézz a Hierarchyre: a pálya jelenete alatt megjelent egy második, `DontDestroyOnLoad` nevű, benne a `Music`.

**Képernyőkép:** a Hierarchy Play módban, a jelenetváltás után.

<p class="figure"><img class="shot" src="img/ch20-hierarchy-ddol.png" alt="A Hierarchy ablak Play módban: felül a Level02 jelenet az objektumaival, alatta külön jelenetként a DontDestroyOnLoad, benne egyetlen objektum, a Music" width="400"></p>

① a pálya jelenete: ez cserélődik · ② a `DontDestroyOnLoad` jelenet: ez marad

> **A zene most a halált is túléli.** Eddig minden halál után elölről indult a szám, most megszakítás nélkül megy tovább. Ez jobb is: a gyakran ismétlődő kudarc mellé nem jár még egy zenei újrakezdés is.

## 20.10 A teljes kép és a commit

Ki kinek szól?

| Ki szól? | Mivel? | Ki hallja meg? | Mit csinál? |
|---|---|---|---|
| a szilánk a pályán (`ItemPickup`) | `TryAdd(item)` | `Inventory` | beteszi egy rekeszbe |
| `Inventory` | `Changed` | `ShardPips`, `ExitPortal` | megkérdezik: `CountOf(shard)` |
| `ExitPortal` | `TryRemove(shard)`, háromszor | `Inventory` | odaadja a szilánkokat |
| `ExitPortal` | `Save()` | `PlayerSession` | pillanatképet készít a hősről |
| `PlayerSession` | `GameSession.Save(...)` | `GameSession` | eltárolja |
| `ExitPortal` | `SceneManager.LoadScene(név)` | a Unity | eldobja a régi jelenetet, betölti az újat |
| az új hős `PlayerSession` scriptje | `Set`, `Set`, `Restore` | `Wallet`, `Embers`, `Inventory` | visszakapják az értékeiket, és szólnak a HUD-nak |

Három dolog élte túl a jelenet cseréjét, háromféleképpen:

| Mi? | Hol él? | Miért ott? |
|---|---|---|
| a tárgyak **adatlapjai** (`ItemData`) | a Project ablakban, assetként | soha nem voltak a jelenet részei (19.2. pont) |
| az érmék, a töltetek, a táska tartalma | a `GameSession` statikus tulajdonságaiban | adat, amelyet objektum nélkül kell megőrizni |
| a zene | a `DontDestroyOnLoad` jelenetben | objektum, amelyből egy kell, mindig ugyanaz |

Érdemes megjegyezni a kérdést is, amely a hármat elválasztja: *adatot* akarok megőrizni, vagy *objektumot*? A kezdők legtöbb jelenetváltási hibája abból jön, hogy objektumot őriznek meg ott, ahol adat is elég volna.

**Ami még hiányzik.** A második pálya kapuja visszavisz az elsőre, mert a játéknak nincs vége: nincs győzelmi képernyő, és nincs főmenü, ahonnan újra lehetne kezdeni. A HUD mindkét jelenetben külön példány. A munkamenet a játék bezárásakor elvész. A következő fejezetek ezt a három hiányt pótolják: előbb a menük, aztán a közös felület, később a mentés fájlba.

**A prefabok.** Két új prefab készült (`RuneShardPickup`, `Portal`), és két régi változott: a `Player` (új component: **Player Session**) és a `HUD` (új elem: `ShardPips`). A `Portal` **Inventory** és **Next Scene** mezője, a `ShardPips` **Inventory** mezője és a `Level02` három felülírása (a láda, a goblin, a fény) a jelenetekben marad.

**A CREDITS.md.** A három új kép saját munka; az új hang a Kenney Digital Audio csomag már szereplő sorához tartozik.

Nézz a Console-ra, mentsd mindkét jelenetet, és commitolj:

```
git add .
git commit -m "Chapter 20: second level, rune shards, exit portal, session data"
git push
```

A kész scriptek megnézhetők a mintaprojektben: [`ShardPips.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.20/Assets/_Project/Scripts/ShardPips.cs), [`ExitPortal.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.20/Assets/_Project/Scripts/ExitPortal.cs), [`GameSession.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.20/Assets/_Project/Scripts/GameSession.cs), [`PlayerSession.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.20/Assets/_Project/Scripts/PlayerSession.cs), [`PersistentMusic.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.20/Assets/_Project/Scripts/PersistentMusic.cs), valamint a módosított [`Inventory.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.20/Assets/_Project/Scripts/Inventory.cs), [`Wallet.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.20/Assets/_Project/Scripts/Wallet.cs) és [`Embers.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.20/Assets/_Project/Scripts/Embers.cs) a `v0.20` címkén.

A fejezet scriptjei a mintaprojektben magyarázó megjegyzésekkel és `[Tooltip]` szövegekkel szerepelnek.

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti állapotot.

1. **Két szilánk is elég.** Az első pálya kapuján írd át a **Required** értékét `2`-re. Mit mutat a HUD, amikor a kapu kinyílik? Mi történik a harmadik szilánkkal, ha a kapu után veszed észre? Mit kellene átírni ahhoz, hogy a jelző is két pöttyből álljon, és hány helyen szerepel most a „három”?
2. **Elgépelt név.** A kapu **Next Scene** mezőjébe írd: `Level2`. Gyűjtsd össze a szilánkokat, és lépj a kapuba. Mit látsz a Console-ban, és mi történt a szilánkokkal? Javítsd ki az `ExitPortal` scriptet úgy, hogy a szilánkok csak akkor fogyjanak el, ha a jelenet létezik. (Segítség: `Application.CanStreamedLevelBeLoaded(név)`.)
3. **Sekély másolat.** Az `Inventory` `Restore` metódusában a `new ItemStack(...)` sort cseréld erre: `_slots[i] = saved[i];`. Érkezz a második pályára két életitallal, sérülj meg, idd meg az egyiket, aztán ugorj a szakadékba. Hány életitalod van az újrakezdés után, és hánynak kellene lennie? Magyarázd el egy rajzzal: hány tömb van, és hány köteg? Ezután állítsd vissza a sort, és rontsd el ugyanígy a `CopySlots` metódust (`copy[i] = _slots[i];`). Most miért **nem** látszik hiba?
4. **Hová tűnt a kulcs?** Az első pályán szerezd meg a kulcsot, de **ne** nyisd ki vele a kaput: menj körbe (a kapu átugorhatatlan, tehát ehhez előbb ki kell kapcsolnod a kapu objektumát). Mi történik a kulccsal a második pályán? Jó ez így? Írd le két mondatban, mit tennél: vesszen el a kulcs a pálya végén, mint a szilánk, vagy legyen a második pályán is zár?
5. **Vissza a kezdetekhez.** A szünetpanel **Restart** gombja újratölti a pályát. Mit kap vissza a hős a második pályán? Készíts a panelre **New Game** gombot, amely a `GameSession.Clear()` hívása után az első pályát tölti be. (A gomb bekötése: 15.8. pont.)
6. **Sebesülten tovább.** Vidd át az életet is: a `GameSession` kapjon `Health` tulajdonságot, a `Health` script `Set` metódust. A manát hagyd ki. Játssz így két kört, és döntsd el: jobb lett a játék, vagy csak nehezebb?
7. **Kapu billentyűre.** A terv szerint a kapuhoz elég hozzáérni. Írd át úgy, hogy a kapu `IInteractable` legyen, és a **W** billentyűre vigyen tovább (19.9. pont). Melyik layerre kell kerülnie, és mit kell átállítani a hős **Player Interact** componentjén? Melyik változat a jobb, ha a kapu mögött még van felfedezni való?
8. **Zene pályánként.** Keress egy második zenét (CC0), és tedd a `Level02` `Music` objektumára. Mi történik most a kapunál? Írd át a `PersistentMusic` scriptet: ha az érkező példány **más** clipet játszana, mint a megmaradt, a régi adja át a helyét az újnak. Mi a dolga ilyenkor az `_instance` mezőnek?
9. **Harmadik pálya.** Készítsd el a `Level03` jelenetet a `Level02` másolatából, saját pályarajzzal, és kösd a második pálya kapuja mögé. Hány helyen kellett a pályák **sorrendjét** megadnod? Hol tárolnád, ha tíz pálya lenne?
10. **A rossz megoldás.** Mentsd a projektet (commit). Tedd a `Player` prefab gyökerére ezt az egysoros scriptet: az `Awake` metódusában `DontDestroyOnLoad(gameObject);`. Vedd le a hősről a **Player Session** componentet, és lépj át a kapun. Írd össze, mi romlott el: hány hős van, kit követ a kamera, mit mutat a HUD? Ezután állítsd vissza a commitot (`git restore .`), és töröld a próbához írt scriptet.

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | Az `Items` mappában ott a `RuneShard` adatlap (*Quest*, 3 egy rekeszben); a `RuneShardPickup` prefab a `Pickup` layeren van. |
| ☐ | Az első pályán három szilánk van: a fennsík szélén, a gomba párkánya mögött és a híd alatt. |
| ☐ | A HUD jobb felső sarkában három szilánk képe áll; annyi világít, ahány szilánk a táskában van. |
| ☐ | A `Portal` prefab a `Pickup` layeren van, a collidere trigger, a `Glow` gyereke kikapcsolva indul. |
| ☐ | Két szilánkkal a kapu sötét, és át lehet sétálni rajta; a harmadiknál megszólal és felizzik. |
| ☐ | A Scene List két sora: `Level01` (0) és `Level02` (1). |
| ☐ | Az első pálya kapuja a `Level02`, a másodiké a `Level01` jelenetet tölti be. |
| ☐ | A második pályán a `CameraBounds` (32, 2), 64 × 22; a `KillZone` (32, -11), 84 × 2; a `GlobalLight2D` színe `FF9CD0`. |
| ☐ | A második pályán a láda és az első goblin mindig szilánkot dob; a harmadik szilánk a völgyben fekszik. |
| ☐ | A kapu után az érmék, a töltetek és a bájitalok megvannak; a szilánkok nincsenek; az élet és a mana teli. |
| ☐ | A második pályán a halál után a hős azzal indul újra, amivel megérkezett. |
| ☐ | A `GameSession` osztályon ott az `[AutoStaticsCleanup]`, és az osztály `partial`; a Play leállítása és újraindítása után az első pálya **üres** táskával indul. |
| ☐ | A zene a kapunál és a halálnál sem kezdődik elölről; a Hierarchyben Play közben látszik a `DontDestroyOnLoad` jelenet. |
| ☐ | El tudod mondani, mi a különbség aközött, hogy egy **objektum** marad meg, és aközött, hogy az **adata**. |
| ☐ | El tudod mondani, miért készít a `Restore` új kötegeket, és mikor lesz szükség arra, hogy a `CopySlots` is ezt tegye. |
| ☐ | A Console üres: nincs benne hiba és figyelmeztetés. |
| ☐ | A fejezet állapota commitolva van, mindkét jelenet mentve. |

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A szilánk képe kulcs maradt | a `RuneShardPickup` **Item** mezője még az `IronKey` | húzd rá a `RuneShard` adatlapot |
| A szilánkot fel lehet venni, de a jelző nem változik | a `ShardPips` **Shard** mezője üres, vagy más adatlapra mutat, mint a felvehető szilánk | mindkét helyen a `RuneShard` legyen |
| `NullReferenceException` a `ShardPips` vagy az `ExitPortal` `OnEnable` metódusában | az **Inventory** mező üres a jelenetben | húzd rá a `Player` objektumot |
| Mindhárom pötty mindig világít | a **Pips** lista üres, vagy az **Empty Color** fehér maradt | 20.3. pont |
| A kapu rögtön izzik | a `Glow` nincs kikapcsolva, és a **Glow** mező üres (a script nem éri el) | kösd be; a `Glow` pipáját vedd ki |
| A kapu három szilánkkal sem izzik | a **Required** nagyobb, mint 3, vagy a kapu **Shard** mezője üres | 20.4. pont |
| A hős nekimegy a kapunak, mint egy falnak | a Box Collider 2D **Is Trigger** mezője nincs bepipálva | pipáld be |
| A tűzgolyó felrobban a kapun | a kapu a `Default` layeren maradt | **Layer:** `Pickup` |
| A kapu elveszi a szilánkokat, de nem történik semmi | a **Next Scene** el van gépelve, vagy a jelenet nincs a Scene Listben | **File > Build Profiles > Scene List > Add Open Scenes** |
| A játék a második pályával indul | a Scene Listben a `Level02` áll elöl; vagy egyszerűen a `Level02` van nyitva a szerkesztőben | húzd a `Level01` sort az elsőnek; a szerkesztő mindig a **nyitott** jelenetet indítja |
| A második pályán a kamera nem megy el a pálya végéig, vagy túlmegy rajta | a `CameraBounds` a régi méretében maradt | (32, 2), 64 × 22 |
| A második pályán a hős a semmibe zuhan, és nem hal meg | a `KillZone` a régi helyén maradt, vagy véletlenül törölted | (32, -11), 84 × 2 |
| A második pályán a fák a levegőben lógnak | a `Decor` a régi pályához készült | töröld a gyerekeit, és díszíts újra |
| A kapu után a táska üres | a hősön nincs **Player Session**; vagy a kapu scriptjéből hiányzik a `session.Save()` sor | 20.7. pont |
| A kapu nem enged tovább, pedig izzik | a `Player` prefabról hiányzik a **Player Session**, ezért a `TryGetComponent` hamisat ad | **Add Component > Player Session** |
| A hős három szilánkkal érkezik, a kapu már nyitva | a `session.Save()` a szilánkok elvétele **előtt** áll | 20.7. pont: előbb elvesz, aztán ment |
| A halál után nem azt kapom vissza, amivel érkeztem: az elhasznált bájital hiányzik | a `Restore` nem készít új kötegeket (`_slots[i] = saved[i];`) | `new ItemStack(...)` a `Restore` metódusban |
| Play után az első pálya az előző játék érméivel indul | a `GameSession` osztályról hiányzik az `[AutoStaticsCleanup]` | 20.8. pont |
| `UAL0012` hiba a Console-ban | az attribútum ott van, de az osztály nem `partial` | `public static partial class GameSession`, illetve `public partial class PersistentMusic` |
| Sárga `UAL0010` sor a Console-ban | egy statikus tagról nincs döntés | 20.8. pont |
| A zene a kapu után kétszer szól, egymásra csúszva | az egyik jelenet `Music` objektumán nincs **Persistent Music** | tedd rá mindkét jelenetben |
| A zene a kapunál elhallgat | a `Music` nem a Hierarchy gyökerében áll | húzd ki a szülője alól: a `DontDestroyOnLoad` csak gyökérobjektummal működik |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.20` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.20).

---

# 21. fejezet: Menük

A Cinderwood eddig úgy indult, hogy a játékos a pálya közepén találta magát, és úgy ért véget, hogy nem ért véget: a második pálya kapuja visszavitt az elsőre. Ebben a fejezetben a játék **keretet** kap. Főmenüvel indul, a hős halála után megkérdezi, hogyan tovább, a második pálya kapuja mögött pedig a győzelem képernyője vár. Közben kiderül, hogy a menü a kisebbik feladat. A nagyobbik az, hogy a játéknak mostantól **állapota** van (megy, áll, véget ért), és ennek az állapotnak egyetlen gazda kell.

**Új fogalmak:** játékállapot (game state), a játék folyamata (game flow), főmenü (main menu), vereség (game over), győzelem (victory), közreműködők listája (credits), átnevezés mint átalakítás (rename refactoring), gomb prefabként, panelváltás, `Application.Quit`, `Application.platform`, formázott szöveg (`{érték:00}`), egész osztás és maradék (`/`, `%`), a UI akciócsoport (`Navigate`, `Submit`, `Cancel`), a felület beépített akciókészlete, induló jelenet.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.20` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.20). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.20 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 21.1 Mit kér a terv?

A terv (GDD) 2.4. pontja lerajzolja, milyen képernyők között jár a játékos:

```
 [Main Menu] --Play--> [Character Select]* --> [Level 1: Whispering Woods]
      ^                                                 |
      |                                               portal
      |                                                 v
   [Credits]                                  [Level 2: The Old Watchtower]
      ^                                                 |
      |                                               portal
      |                                                 v
 [Victory] <-----------beacon lit-----------  [Boss: The Beacon Room]

 Any level:  Esc --> [Pause]      health 0 --> [Game Over] --> retry / menu

 * Character Select is a stretch feature; without it the Wizard is the only hero.
```

A rajzon a pályák nevei és a főellenség a kész játékot mutatják; nekünk két pályánk van, és a rajz **szerkezete** számít: honnan hová lehet eljutni.

A 9.2. pont pedig felsorolja, mi van az egyes képernyőkön:

| Képernyő | A terv szerint | Ebben a fejezetben |
|---|---|---|
| Main Menu | *Play, Options, Credits, Quit* | *Play*, *Credits*, *Quit* |
| Pause | *Resume, Restart from checkpoint, Options, Main Menu* | a meglévő két gomb mellé *Main Menu* |
| Game Over | *"The light fades…", Retry, Main Menu* | elkészül |
| Victory | *time, coins, Credits, Main Menu* | játékidő, érmék, *Main Menu* (a közreműködők listája a főmenüből nyílik) |
| Options, Inventory, Character Select | | később |

Három dolog marad későbbre, és jobb előre tudni róluk.

- **A beállítások (*Options*)** külön téma, a 23. fejezeté: hangerő, képernyő, a billentyűk átkötése. A menüben a helye megvan, a gombja akkor kerül be, amikor lesz mögötte képernyő. Olyan gombot, amely nem csinál semmit, ne tegyél a játékba.
- **A győzelem** a terv szerint a torony jelzőtüzének meggyújtása. Torony még nincs, ezért a győzelem képernyője most a második pálya kapuja mögé kerül. A képernyő kész lesz; hogy mi vezet oda, azt egyetlen mező dönti el.
- **A felület saját jelenete.** A terv azt írja, hogy a HUD és a menük külön jelenetben élnek, a pálya fölé töltve. Ebben a fejezetben a HUD még a pályák része marad, és a fejezet közepén látni fogod, mibe kerül ez: mindent kétszer kell bekötni. Ez a kellemetlenség lesz a közös jelenet indoka, amikor sorra kerül.

A munka sorrendje:

| Lépés | Mi készül? | Új kód? |
|---|---|---|
| 21.2 | a gond: ki állítja meg az időt? | nincs |
| 21.3 | a `PauseController` átalakul: `GameFlow` | egy script átírva, kettő kiegészítve |
| 21.4 | a vereség panelje | nincs |
| 21.5 | a főmenü jelenete | nincs |
| 21.6 | gombok, a `MainMenu` script, az induló jelenet | egy script |
| 21.7 | a közreműködők listája | nincs |
| 21.8 | a győzelem képernyője | egy rövid script |
| 21.9 | menü billentyűzettel és kontrollerrel | nincs |

## 21.2 Ki állítja meg az időt?

Mielőtt bármi újat építenél, számold össze, hány script nyúl ma a játék **egészéhez**: az órához, a bemenethez, a jelenethez.

| Script | Mit tesz? | Mikor? |
|---|---|---|
| `PauseController` | megállítja és elindítja az időt (`Time.timeScale`), ki- és bekapcsolja a `Player` akciócsoportot, újratölti a pályát | **Esc**, a szünetpanel gombjai |
| `PlayerDeath` | újratölti a pályát | a hős halála után másfél másodperccel |
| `ExitPortal` | betölti a következő pályát | a nyitott kapu érintésére |

Három script, és eddig megfértek egymás mellett, mert mindegyik egy pillanat alatt végzett. A vereség panelje más: az **ott marad** a képernyőn, áll alatta az idő, és vár egy gombnyomásra. Gondold végig a kézenfekvő megoldást: a `PlayerDeath` az újratöltés helyett megmutat egy panelt, és megállítja az időt.

1. A hős meghal, megjelenik a *Game Over* panel, az idő áll.
2. A játékos megnyomja az **Esc** billentyűt. A `PauseController` azt látja, hogy nincs szünet, tehát szünetet kapcsol: a szünetpanel **rákerül** a vereség paneljére.
3. A játékos a *Resume* gombra kattint. A `PauseController` elindítja az időt, és visszaadja az irányítást.

A játék megy tovább, a vereség panelje pedig ott áll a képernyőn egy halott hős fölött. Egyik script sem hibás: mindkettő azt tette, amit kértek tőle. A hiba az, hogy **ketten gondolják magukat az idő gazdájának**, és nem tudnak egymásról.

Ezt a helyzetet már láttad kicsiben. A 13. fejezet goblinja is több dolgot csinált (járőrözött, rohamozott, sérült), és akkor lett kezelhető, amikor kimondtuk: a goblin mindig **pontosan egy állapotban** van, és az állapota dönti el, mit tehet. Ugyanez kell most egy szinttel feljebb, magának a játéknak:

| Állapot | Az idő | A hős irányítása | Ami látszik | Merre lehet tovább? |
|---|---|---|---|---|
| `Playing` | megy | van | a HUD | **Esc**: szünet; a hős halála: vereség |
| `Paused` | áll | nincs | a szünetpanel | **Esc** vagy *Resume*: játék; *Restart*; *Main Menu* |
| `GameOver` | áll | nincs | a vereség panelje | *Retry*; *Main Menu* |

A táblázat utolsó oszlopa a lényeg. A `GameOver` sorában nincs **Esc**: vereség után a szünet gombja nem csinál semmit, és ezt nem egy külön `if` mondja ki valahol a kód mélyén, hanem maga a táblázat. Amit a táblázat nem enged meg, az nem történhet meg.

> **Egy gazda.** Ha egy értéket (az időt, a bemenetet, egy panel láthatóságát) több script is állít, előbb-utóbb összevesznek rajta. Jelölj ki **egy** scriptet, amely állíthatja; a többi csak **kérjen** tőle.

## 21.3 A `PauseController`-ből `GameFlow` lesz

A gazda már megvan, csak a neve szűk: a `PauseController` eddig is az időt és a bemenetet kezelte. Nem írunk mellé újat. Átnevezzük, és megtanítjuk a harmadik állapotra.

### Az átnevezés

1. A Project ablakban jelöld ki a `Scripts/PauseController` scriptet, nyomd meg az **F2** billentyűt, és írd át a nevét: `GameFlow`.
2. Nyisd meg, és cseréld le a teljes tartalmát az alábbira.

> **A Unityben nevezd át, ne a fájlkezelőben.** A script mellett van egy `PauseController.cs.meta` fájl, benne a script azonosítója (GUID). A jelenetek ezzel az azonosítóval hivatkoznak a scriptre, nem a nevével. Ha a Project ablakban nevezed át a scriptet, a Unity a `.meta` fájlt is vele viszi: a `GameManager` objektumon a component megmarad, a beállított mezőivel együtt. Ha a fájlkezelőben neveznéd át a `.meta` nélkül, a Unity új scriptnek látná, és a `GameManager` componentje helyén *Missing Script* állna.

```csharp
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

/// <summary>A játék lehetséges állapotai egy pályán.</summary>
public enum GameState
{
    Playing,
    Paused,
    GameOver
}

/// <summary>
/// A játék állapotának gazdája egy pályán: egyedül ő állítja a játék óráját (Time.timeScale),
/// ő kapcsolja a Player akciócsoportot, és ő mutatja meg a szünet és a vereség paneljét.
/// A Pause akcióra szünetet tart, a hős halála után megmutatja a vereség paneljét.
/// A panelek gombjai a Resume, a RestartLevel és a QuitToMenu metódust hívják.
/// Jelenetenként egy GameObjectre való (GameManager).
/// </summary>
public class GameFlow : MonoBehaviour
{
    [Header("Szünet")]
    [Tooltip("A szünet panelje a HUD-on; csak szünet alatt látszik.")]
    [SerializeField] private GameObject _pausePanel;

    [Tooltip("Szünetkor ez a gomb kapja a kijelölést, hogy a panel billentyűzettel és kontrollerrel is kezelhető legyen.")]
    [SerializeField] private Button _firstButton;

    [Header("Vereség")]
    [Tooltip("A hős élete: a Died eseménye indítja a vereséget.")]
    [SerializeField] private Health _playerHealth;

    [Tooltip("A vereség panelje a HUD-on; csak a hős halála után látszik.")]
    [SerializeField] private GameObject _gameOverPanel;

    [Tooltip("A vereség paneljén ez a gomb kapja a kijelölést.")]
    [SerializeField] private Button _gameOverFirstButton;

    [Tooltip("Ennyi másodperc telik el a hős halála és a vereség panelje között (ennyi ideig látszik a halál mozdulata).")]
    [SerializeField] private float _gameOverDelay = 1f;

    [Header("Jelenetek")]
    [Tooltip("A főmenü jelenetének neve, pontosan úgy, ahogy a Scene Listben szerepel.")]
    [SerializeField] private string _menuScene = "MainMenu";

    [Header("Hangok")]
    [Tooltip("A felület hangjait megszólaltató AudioSource (a HUD vásznon van).")]
    [SerializeField] private AudioSource _uiSource;

    [Tooltip("A szünet bekapcsolásakor szól.")]
    [SerializeField] private AudioClip _pauseSound;

    [Tooltip("A játék folytatásakor szól.")]
    [SerializeField] private AudioClip _resumeSound;

    private InputActionMap _playerMap;
    private InputAction _pauseAction;
    private GameState _state = GameState.Playing;

    public GameState State => _state;

    private void Awake()
    {
        _playerMap = InputSystem.actions.FindActionMap("Player");
        _pauseAction = InputSystem.actions.FindAction("Pause");
    }

    private void OnEnable()
    {
        _playerHealth.Died += PlayerHealth_Died;
    }

    private void OnDisable()
    {
        _playerHealth.Died -= PlayerHealth_Died;
    }

    private void Start()
    {
        _pausePanel.SetActive(false);
        _gameOverPanel.SetActive(false);
    }

    private void Update()
    {
        if (_state == GameState.Playing)
        {
            // Szünet és vereség alatt a Time.deltaTime 0, de így a szándék is látszik: csak a játék ideje számít.
            GameSession.AddPlayTime(Time.deltaTime);
        }

        if (_pauseAction.WasPressedThisFrame())
        {
            if (_state == GameState.Playing)
            {
                SetState(GameState.Paused);
            }
            else if (_state == GameState.Paused)
            {
                SetState(GameState.Playing);
            }

            // Vereség után a Pause akció nem csinál semmit: onnan csak a panel gombjai visznek tovább.
        }
    }

    /// <summary>A szünetpanel Resume gombja hívja: folytatja a játékot.</summary>
    public void Resume()
    {
        if (_state == GameState.Paused)
        {
            SetState(GameState.Playing);
        }
    }

    /// <summary>A Restart és a Retry gomb hívja: újratölti a pályát.</summary>
    public void RestartLevel()
    {
        // Az időt és az akciókat nem itt állítjuk vissza: újratöltéskor ez az objektum megszűnik,
        // és az OnDestroy elvégzi.
        Scene current = SceneManager.GetActiveScene();
        SceneManager.LoadScene(current.buildIndex);
    }

    /// <summary>A Main Menu gombok hívják: vissza a főmenübe.</summary>
    public void QuitToMenu()
    {
        SceneManager.LoadScene(_menuScene);
    }

    private void PlayerHealth_Died()
    {
        // Előbb lefut a halál mozdulata, csak utána áll meg a játék.
        Invoke(nameof(ShowGameOver), _gameOverDelay);
    }

    private void ShowGameOver()
    {
        SetState(GameState.GameOver);
    }

    private void SetState(GameState state)
    {
        _state = state;

        _pausePanel.SetActive(_state == GameState.Paused);
        _gameOverPanel.SetActive(_state == GameState.GameOver);

        if (_state == GameState.Playing)
        {
            Time.timeScale = 1f;
            _playerMap.Enable();
            PlaySound(_resumeSound);
        }
        else
        {
            // 0-s időskálánál a fizika és az animáció áll, a Time.deltaTime értéke 0.
            Time.timeScale = 0f;
            _playerMap.Disable();

            // A Pause akció a Player csoport tagja: külön visszakapcsoljuk, különben nem lehetne folytatni.
            _pauseAction.Enable();
        }

        if (_state == GameState.Paused)
        {
            _firstButton.Select();
            PlaySound(_pauseSound);
        }
        else if (_state == GameState.GameOver)
        {
            _gameOverFirstButton.Select();
        }
    }

    private void PlaySound(AudioClip clip)
    {
        if (_uiSource == null || clip == null)
        {
            return;
        }

        // A hang lejátszása nem függ a Time.timeScale értékétől: álló játékidő mellett is megszólal.
        _uiSource.PlayOneShot(clip);
    }

    // Az időskála és az akciók állapota nem a jelenethez tartozik: jelenetváltáskor is megmarad.
    // Ha ez az objektum megszűnik (újratöltjük a pályát, vagy kilépünk a menübe), mindent visszaállítunk.
    private void OnDestroy()
    {
        Time.timeScale = 1f;
        _playerMap.Enable();
    }
}
```

A script nagy része ismerős a 13., a 15. és a 16. fejezetből. Ami változott:

- **`enum GameState`** az osztály **előtt**, ugyanabban a fájlban. A goblin `State` felsorolása a `Goblin` osztály belsejében volt, `private`: csak a goblinra tartozott. A játék állapotára később mások is kíváncsiak lehetnek (a `State` tulajdonságon át), ezért kívül áll, és `public`.
- **A `bool _isPaused` helyén `GameState _state` áll.** Egy `bool` két állapotot tud. Ha a harmadikhoz felvennél mellé egy `_isGameOver` mezőt, a két `bool` négyféle kombinációt adna, és ebből az egyik (szünet **és** vereség egyszerre) éppen az a hiba, amelytől az előbb megijedtünk. Az `enum` értéke mindig pontosan egy.
- **A `SetState` az egyetlen hely, ahol állapot változik.** Itt dől el minden, ami az állapotból következik: melyik panel látszik, megy-e az idő, él-e a `Player` akciócsoport, melyik gomb van kijelölve, szól-e hang. A két `SetActive` sorban nincs elágazás: az összehasonlítás eredménye (`true` vagy `false`) maga a paraméter.
- **Az `Update` csak két átmenetet enged meg:** `Playing` → `Paused` és vissza. Ez a 21.2. pont táblázatának utolsó oszlopa, kódban.
- **A `Resume` megnézi, hogy tényleg szünet van-e.** A *Resume* gomb csak a szünetpanelen van, tehát ma ez a feltétel mindig igaz. Mégis ott van, mert a metódus `public`: bárki meghívhatja, és egy gazda nem bízhat abban, hogy mindenki jókor szól.
- **`PlayerHealth_Died` és `ShowGameOver`.** A script feliratkozik a hős `Died` eseményére, és a 10. fejezet `Invoke` hívásával egy másodpercet vár: ennyi idő alatt lefut a halál mozdulata. Ha rögtön megállítaná az időt, a hős állva merevedne meg.
- **`GameSession.AddPlayTime`.** A győzelem képernyője játékidőt mutat majd; valakinek mérnie kell. Az méri, aki tudja, mikor megy a játék.
- **A `QuitToMenu` egyetlen sor,** és az időt nem állítja vissza. Nem is kell: a jelenetváltáskor a `GameManager` megszűnik, és az `OnDestroy` rendet tesz maga után, ahogy a 13. fejezet óta mindig.

### A halál már nem tölt újra

A `PlayerDeath` scriptből kikerül, ami nem az ő dolga. Töröld a `_restartDelay` mezőt, a `RestartLevel` metódust, az `Invoke` sort és a `using UnityEngine.SceneManagement;` sort. A `Health_Died` vége ennyi marad:

```csharp
        // A halál mozdulata az Actions rétegen fut, és az utolsó képkockáján megáll (a clip nem ismétlődik).
        _animator.SetTrigger("Die");
    }
}
```

A fejléc megjegyzését is igazítsd: a script elveszi az irányítást, és elindítja a halál animációját; hogy utána mi történik a játékkal, arról a `GameFlow` dönt.

A 16. fejezetben a **Restart Delay** `1.5` lett, hogy a halál hangja végigszóljon az újratöltés előtt. Erre a fogásra már nincs szükség: a jelenet nem töltődik újra magától, a hang pedig a megállított idő alatt is szól tovább (az időskála a hangot nem állítja meg), a vereség panelje alatt ér véget.

Figyeld meg, mi történt. A `PlayerDeath` eddig két dolgot tudott: mi történik a **hőssel**, és mi történik a **játékkal**. Az első az övé maradt, a második átkerült ahhoz, akire tartozik. A két script ugyanarra az eseményre (`Died`) figyel, és nem tud egymásról.

### A játékidő

A `GameSession` osztályba, a `Slots` tulajdonság után:

```csharp
    /// <summary>A játékkal töltött idő másodpercben, a szünetek nélkül. A GameFlow növeli.</summary>
    public static float PlayTime { get; private set; }
```

a `Clear` metódus elé:

```csharp
    public static void AddPlayTime(float seconds)
    {
        PlayTime += seconds;
    }
```

a `Clear` metódusba pedig egy új sor kerül: `PlayTime = 0f;`.

A `PlayTime` kívülről csak olvasható (`private set`), növelni a metódussal lehet. Az új tulajdonság statikus tag, de az osztályon már ott az `[AutoStaticsCleanup]` (20.8. pont): a Console üres marad.

Mentsd mind a három scriptet. A Console-nak üresnek kell lennie, de **még ne indítsd el a játékot:** a `GameFlow` három új mezője üres, az `OnEnable` hibát dobna.

## 21.4 A vereség panelje

A panel a HUD része lesz, a szünetpanel testvére. A szünetpanel már megvan, és majdnem pontosan az kell: másoljuk.

### A HUD prefabban

1. Nyisd meg a `HUD` prefabot.
2. A `PausePanel` alatt jelöld ki a `RestartButton` objektumot, és másold le (**Ctrl+D**). A másolat neve `MainMenuButton`, a **Pos Y** `-160`, a gyerekének szövege `Main Menu`.
3. Jelöld ki a `PausePanel` objektumot, és másold le. A másolat neve `GameOverPanel`.
4. A `GameOverPanel` gyerekei:

| Objektum | Mi történjen vele? |
|---|---|
| `Title` | a szövege `The light fades...`, a **Width** `900` |
| `ResumeButton` | a neve legyen `RetryButton`, a szövege `Retry` |
| `RestartButton` | töröld |
| `MainMenuButton` | **Pos Y** `-70` |

5. Lépj ki a prefabból.

A gombok **On Click ()** listájának második sora (a kattanás, 16.9. pont) a másolással együtt jött, azzal nincs dolgod. Az első sor a prefabban üres: azt most is a jelenet köti be.

<p class="figure"><img class="shot" src="img/ch21-hud-panels.png" alt="A HUD prefab Hierarchyje: a PausePanel alatt Title, ResumeButton, RestartButton, MainMenuButton; a GameOverPanel alatt Title, RetryButton, MainMenuButton" width="400"></p>

A két panel a `HUD` prefabban

### A jelenetben

6. A `Level01` jelenetben jelöld ki a `GameManager` objektumot. A componentje már **Game Flow** néven szerepel, és a régi mezői (Pause Panel, First Button, a három hangmező) megtartották az értéküket: az átnevezés nem bántotta őket. Kösd be az újakat:

| Mező | Mit húzz rá? |
|---|---|
| **Player Health** | a `Player` objektumot |
| **Game Over Panel** | a `HUD/GameOverPanel` objektumot |
| **Game Over First Button** | a `HUD/GameOverPanel/RetryButton` objektumot |

7. A három új gomb **On Click ()** listájának **első** sorába húzd be a `GameManager` objektumot, és válassz függvényt:

| Gomb | Függvény |
|---|---|
| `PausePanel/MainMenuButton` | **GameFlow > QuitToMenu ()** |
| `GameOverPanel/RetryButton` | **GameFlow > RestartLevel ()** |
| `GameOverPanel/MainMenuButton` | **GameFlow > QuitToMenu ()** |

A két régi gombhoz nem kell nyúlnod: a `ResumeButton` sora most **GameFlow.Resume**, a `RestartButton` sora **GameFlow.RestartLevel**. A kötés az objektumra és a metódus nevére szól, és egyik sem változott.

<p class="figure"><img class="shot" src="img/ch21-gameflow-inspector.png" alt="Az Inspector a GameManager objektummal: Game Flow (Script), alatta négy csoport: Szünet (Pause Panel, First Button), Vereség (Player Health: Player, Game Over Panel, Game Over First Button: RetryButton, Game Over Delay: 1), Jelenetek (Menu Scene: MainMenu), Hangok (Ui Source, Pause Sound, Resume Sound)" width="400"></p>

A `[Header]` attribútum csoportokra bontja az Inspector mezőit: tíz mezőnél már megéri

### Próba

Play, és sétálj bele egy tüskébe annyiszor, hogy a hős meghaljon (vagy ugorj a szakadékba).

<p class="figure"><img class="shot" src="img/ch21-game-over.jpg" alt="Két kép a Game nézetről. Bal oldalt a szünetpanel: Paused felirat, alatta a narancssárga Resume, a fehér Restart és a fehér Main Menu gomb. Jobb oldalt a vereség panelje: The light fades... felirat, alatta a narancssárga Retry és a fehér Main Menu gomb; a hős a földön térdel, az életcsíkja üres" width="747"></p>

A két panel: balra a szünet az új *Main Menu* gombbal, jobbra a vereség

| Mit csinálsz? | Mi történik? |
|---|---|
| meghalsz | a hős összeesik, egy másodperc múlva megjelenik a panel, a *Retry* narancssárga |
| **Esc** | semmi: vereség után nincs szünet |
| *Retry* | a pálya elölről indul, a játék megy, a hős mozog |
| **Esc**, aztán *Main Menu* | hibaüzenet a Console-ban |

Az utolsó sor hibája ismerős az előző fejezetből:

```
Scene 'MainMenu' couldn't be loaded because it has not been added to the active build profile
or shared scene list or the AssetBundle has not been loaded.
```

A gomb jó, csak még nincs hová vinnie. Előbb azonban a második pálya.

### Ugyanez még egyszer

8. Nyisd meg a `Level02` jelenetet, és ismételd meg a 6. és a 7. lépést: három mező a `GameManager` objektumon, három gomb első sora.

A `HUD` prefab változása (az új gomb, az új panel) magától megjelent a második pályán is. A **kötések** viszont nem: azok a jelenethez tartoznak, mert a jelenet objektumaira mutatnak (`GameManager`, `Player`), és a prefab nem láthat ki a saját falai közül (15.9. pont).

> **Kétszer ugyanaz a munka.** Két pályánál ez hat mező és hat gombsor. Tíz pályánál harminc, és elég egyet elfelejteni. Ez annak az ára, hogy a HUD minden pályán **külön példány**. A terv megoldása az, hogy a felület egyetlen példányban, saját jelenetben él, és a pályák mellé töltődik; ezt a következő fejezet építi meg. Most jegyezd meg az érzést: amikor ugyanazt a kötést másodszor húzod be, a szerkezet szól, hogy valami nincs jó helyen.

## 21.5 A főmenü jelenete

A főmenü külön jelenet: nincs benne pálya, hős és HUD, csak egy vászon.

1. **File > New Scene**, **Lit 2D (URP)** sablon, **Create**. Mentsd el `MainMenu` néven az `Assets/_Project/Scenes` mappába, és az 1. fejezet szabálya szerint nevezd át a két objektumot: `MainCamera`, `GlobalLight2D`.
2. **GameObject > UI (Canvas) > Canvas.** A vászon neve legyen `MenuCanvas`. Az `EventSystem` vele együtt megjelent.
3. A **Canvas Scaler** componenten ugyanaz kell, mint a HUD-on (15.2. pont): *Scale With Screen Size*, 1920 × 1080, **Match** `0.5`.

### A háttér

A menü mögé az erdő kerül: ugyanaz a hat kép, amelyből a pálya háttere áll (2.4. pont), és mögéjük egy hetedik. A pályán a legtávolabbi fák mögött a kamera háttérszíne látszik; a vásznon ezt is kép adja, a csomag `BACKGROUND` nevű, egyszínű képe. A képek 512 × 288 képpontosak, az arányuk 16:9, tehát éppen kitöltik a vásznat.

4. Jobb gomb a `MenuCanvas` objektumon: **Create Empty**, a neve `Backdrop`. A Rect Transformon kattints az **Anchor Presets** négyzetre, és **Alt** nyomva tartásával válaszd a jobb alsó *stretch / stretch* mezőt (15.3. pont): a `Backdrop` kitölti a vásznat.
5. Jobb gomb a `Backdrop` objektumon: **UI (Canvas) > Image**. Ez is legyen *stretch / stretch*; a a neve `Background`, a **Source Image** a `BACKGROUND` kép, a **Raycast Target** pipáját vedd ki.
6. Másold le hatszor (**Ctrl+D**), és cseréld a neveket és a képeket, ebben a sorrendben:

| A Hierarchyben (fentről lefelé) | Source Image |
|---|---|
| `Background` | `BACKGROUND` |
| `Woods4` | `WOODS - Fourth` |
| `Woods3` | `WOODS - Third` |
| `Woods2` | `WOODS - Second` |
| `Vines` | `VINES - Second` |
| `Woods1` | `WOODS - First` |
| `Bushes` | `BUSH - BACKGROUND` |

A vásznon nincs Sorting Layer és Order in Layer: az rajzolódik később, ami a Hierarchyben **lejjebb** áll. A `Backdrop` gyerekeinek sorrendje ezért maga a rétegrend.

7. Jobb gomb a `MenuCanvas` objektumon: **UI (Canvas) > Image**, a neve `Shade`. *Stretch / stretch*, **Color** `000000`, **A** `115`, a **Raycast Target** pipáját vedd ki. Ez a sötét fátyol teszi olvashatóvá a feliratokat a mozgalmas háttér előtt.
8. Jobb gomb a `MenuCanvas` objektumon: **Create Empty**, a neve `MainPanel`, *stretch / stretch*. Ő tartja majd mindazt, ami a főmenühöz tartozik: a címet és a gombokat.
9. Jobb gomb a `MainPanel` objektumon: **UI (Canvas) > Text - TextMeshPro**, a neve `Title`.

| Mező | Érték |
|---|---|
| **Pos X, Pos Y** | `0`, `300` |
| **Width, Height** | `1200`, `160` |
| a szövegdoboz | `Cinderwood` |
| **Font Style** | **B** |
| **Font Size** | `120` |
| **Alignment** | vízszintesen és függőlegesen is középre |

### A zene

10. Nyisd meg a `Level01` jelenetet, jelöld ki a `Music` objektumot, **Ctrl+C**; nyisd meg újra a `MainMenu` jelenetet, kattints a Hierarchy üres részére, **Ctrl+V**.

A `Music` a `PersistentMusic` scripttel együtt érkezett (20.9. pont). A zene mostantól a menüben indul, és megszakítás nélkül szól tovább, amikor a játékos a *Play* gombra kattint: a pálya saját `Music` objektuma megszünteti magát, mert már van egy.

## 21.6 Gombok, a `MainMenu` script, az induló jelenet

### A gomb mint prefab

A szünetpanel gombjait másolással sokszoroztuk. Az egy jeleneten (egy prefabon) belül jó volt. A főmenü másik jelenet, a győzelem képernyője megint másik: ha mindegyikben újra összeraknád a gombot, a negyedik biztosan más árnyalatú lenne, mint az első. A gombból **prefab** lesz.

1. Nyisd meg a `HUD` prefabot, jelöld ki a `ResumeButton` objektumot, **Ctrl+C**. Lépj ki a prefabból.
2. A `MainMenu` jelenetben kattints jobb gombbal a `MenuCanvas` objektumra, és válaszd a **Paste As Child** pontot. A gomb megjelent a vászon közepe táján.
3. A neve legyen `MenuButton`, a gyerekének szövege `Button`. Az **On Click ()** lista mindkét sorát töröld (jelöld ki a sort, és kattints a lista alatti **−** jelre): a gombnak prefabként még nincs dolga.
4. Húzd a `MenuButton` objektumot a `Prefabs` mappába, aztán a jelenetbeli példányt töröld.

A prefab őrzi mindazt, amitől a gomb **a mi gombunk**: a méretét (320 × 70), a narancssárga *Selected Color* színt, a 36-os betűt. Azt, hogy **mit csinál**, minden példány maga mondja meg.

5. Húzd a `MenuButton` prefabot a Hierarchyben a `MainPanel` objektumra, háromszor:

| A példány neve | Pos Y | A felirata |
|---|---|---|
| `PlayButton` | `40` | `Play` |
| `CreditsButton` | `-50` | `Credits` |
| `QuitButton` | `-140` | `Quit` |

A **Pos X** mindegyiknél `0`.

### A script

Új **MonoBehaviour Script**, a neve `MainMenu`:

```csharp
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

/// <summary>
/// A főmenü: új játékot indít, megmutatja a közreműködők listáját, és kilép a játékból.
/// A gombok a Play, a ShowCredits, a ShowMain és a Quit metódust hívják.
/// A MainMenu jelenet vásznára való.
/// </summary>
public class MainMenu : MonoBehaviour
{
    [Tooltip("Az első pálya jelenetének neve, pontosan úgy, ahogy a Scene Listben szerepel.")]
    [SerializeField] private string _firstLevel = "Level01";

    [Tooltip("A főmenü gombjait tartó panel.")]
    [SerializeField] private GameObject _mainPanel;

    [Tooltip("A közreműködők listáját tartó panel.")]
    [SerializeField] private GameObject _creditsPanel;

    [Tooltip("A főpanelen ez a gomb kapja a kijelölést (Play).")]
    [SerializeField] private Button _firstButton;

    [Tooltip("A Credits panelen ez a gomb kapja a kijelölést (Back).")]
    [SerializeField] private Button _creditsBackButton;

    [Tooltip("A Quit gomb: a böngészőben futó játékból nem lehet kilépni, ott elrejtjük.")]
    [SerializeField] private GameObject _quitButton;

    private InputAction _cancelAction;

    private void Awake()
    {
        _cancelAction = InputSystem.actions.FindAction("UI/Cancel");
    }

    private void Start()
    {
        if (Application.platform == RuntimePlatform.WebGLPlayer)
        {
            _quitButton.SetActive(false);
        }

        ShowMain();
    }

    private void Update()
    {
        // A Cancel akció (Esc, a kontrolleren a jobb oldali gomb) a Credits panelről visszavisz.
        if (_creditsPanel.activeSelf && _cancelAction.WasPressedThisFrame())
        {
            ShowMain();
        }
    }

    /// <summary>A Play gomb hívja: tiszta lappal indítja az első pályát.</summary>
    public void Play()
    {
        GameSession.Clear();
        SceneManager.LoadScene(_firstLevel);
    }

    /// <summary>A Credits gomb hívja.</summary>
    public void ShowCredits()
    {
        _mainPanel.SetActive(false);
        _creditsPanel.SetActive(true);
        _creditsBackButton.Select();
    }

    /// <summary>A Credits panel Back gombja hívja; induláskor is ez állítja be a paneleket.</summary>
    public void ShowMain()
    {
        _creditsPanel.SetActive(false);
        _mainPanel.SetActive(true);
        _firstButton.Select();
    }

    /// <summary>A Quit gomb hívja. A szerkesztőben nem történik semmi: csak a kész játék tud kilépni.</summary>
    public void Quit()
    {
        Application.Quit();
    }
}
```

- **`Play`: előbb `GameSession.Clear()`, aztán a pálya.** Aki a szünetpanelről tér vissza a menübe, annak a munkamenetében ott maradt az előző játék: az érméi, a táskája, a játékideje. Az új játék tiszta lappal indul. (Az előző fejezet 5. feladata ugyanezt kérte egy gombtól.)
- **`ShowMain` és `ShowCredits`.** A menü két panelből áll, és mindig pontosan az egyik látszik. A két metódus egymás tükörképe: az egyiket elrejti, a másikat megmutatja, és kijelöli rajta az első gombot. A `Start` is a `ShowMain` metódust hívja, így a jelenet akkor is jól indul, ha a szerkesztőben véletlenül a Credits panelt hagytad bekapcsolva.
- **`Application.Quit()`** bezárja a játékot. A szerkesztőben **nem történik semmi**: a szerkesztőt nem akarjuk bezárni. Hogy a gomb működik, azt a kész játékban látod majd (28. fejezet).
- **`Application.platform`** megmondja, min fut a játék. A böngészőben futó játék (Web build) nem tudja bezárni a böngésző lapját, ott a *Quit* gomb megtévesztő volna; a terv is azt kéri, hogy tűnjön el.
- **`"UI/Cancel"`.** Az akció neve előtt az akciócsoporté áll: a `Cancel` a `UI` csoport tagja. Róla a 21.9. pont szól.

### Bekötés

6. A `MenuCanvas` objektumra: **Add Component > Main Menu**, és **Add Component > Audio Source** (**Output:** `Sfx`, a **Play On Awake** pipáját vedd ki, **Volume** `0.7`: ugyanaz, mint a HUD-on).
7. A **Main Menu** mezői: **Main Panel:** `MainPanel`; **First Button:** `PlayButton`; **Quit Button:** `QuitButton`. (A két Credits mező a következő pontban kap értéket.)

<p class="figure"><img class="shot" src="img/ch21-mainmenu-inspector.png" alt="Az Inspector a MenuCanvas objektummal: Rect Transform, Canvas, Canvas Scaler, Graphic Raycaster, Audio Source, Main Menu (Script); a script mezői: First Level: Level01, Main Panel: MainPanel, Credits Panel: CreditsPanel, First Button: PlayButton (Button), Credits Back Button: BackButton (Button), Quit Button: QuitButton" width="400"></p>

A `MenuCanvas` a fejezet végi állapotban (a két Credits mező a 21.7. pontban telik meg)

8. A három gomb **On Click ()** listája két-két sort kap. Mindkét sorba a `MenuCanvas` objektumot húzd:

| Gomb | Első sor | Második sor |
|---|---|---|
| `PlayButton` | **MainMenu > Play ()** | **AudioSource > PlayOneShot (AudioClip)**, `select_001` |
| `CreditsButton` | **MainMenu > ShowCredits ()** | ugyanaz |
| `QuitButton` | **MainMenu > Quit ()** | ugyanaz |

<p class="figure"><img class="shot" src="img/ch21-onclick.png" alt="A PlayButton Inspectora: fölül a Prefab sor (MenuButton); a Button componenten a Selected Color narancssárga, a Navigation Automatic; az On Click listában két sor: Runtime Only, MenuCanvas, MainMenu.Play; és Runtime Only, MenuCanvas, AudioSource.PlayOneShot, select_001" width="400"></p>

A `PlayButton` a `MenuButton` prefab példánya (kék kocka, **Prefab** sor); a két **On Click ()** sor már a példányé: a gomb elindítja a játékot, és kattan

### Az induló jelenet

9. **File > Build Profiles > Scene List.** Nyitott `MainMenu` jelenet mellett kattints az **Add Open Scenes** gombra, aztán húzd a `MainMenu` sort a lista **tetejére**.

A kész játék mindig a **0-s** sorszámú jelenettel indul. Eddig mindegy volt, mi áll elöl; mostantól a főmenünek kell.

A szerkesztőben a Play gomb ettől függetlenül továbbra is azt a jelenetet indítja, amelyik **nyitva van**. Ez így kényelmes: ha a második pályán dolgozol, nem kell minden próbához a menün és az első pályán átverekedned magad. A hős, a HUD és a `GameFlow` minden pályán ott van, a pálya a menü nélkül is működik.

**Még ne indítsd el a játékot.** A script két Credits mezője üres, és a `Start` rögtön a `ShowMain` metódust hívja, amely az üres `_creditsPanel` mezőhöz nyúlna. Előbb elkészül a panel.

## 21.7 A közreműködők listája

A Cinderwood mások munkájából épül: a hős, a goblin, az erdő, a hangok és a zene mind letöltött csomag. A legtöbbjük CC0 licencű, ezekért nem jár kötelező köszönet. A fák egyik csomagja viszont **CC BY 3.0** (17.9. pont): azt csak úgy használhatod, ha a játékban megnevezed a szerzőjét. A *Credits* képernyő tehát nem udvariasság, hanem a licenc feltétele; és ha már ott van, azokat is felsoroljuk, akiket nem volna kötelező.

> **Mit kér a CC BY?** A mű címét, a szerző nevét, a forrást és a licenc nevét, olyan helyen, ahol a játékos megtalálja. A részletes lista (linkekkel) a projekt `CREDITS.md` fájljában van; a játékbeli képernyő ennek a rövid változata.

1. Jobb gomb a `MenuCanvas` objektumon: **UI (Canvas) > Panel**, a neve `CreditsPanel`. **Color** `000000`, **A** `217`: majdnem teljesen eltakarja a menüt.
2. A `CreditsPanel` gyerekei:

| Objektum | Honnan? | Beállítás |
|---|---|---|
| `Title` | **Text - TextMeshPro** | szöveg `Credits`; **Pos Y** `420`; 600 × 100; **B**, 72-es betű, középre |
| `Body` | **Text - TextMeshPro** | **Pos Y** `10`; 1500 × 680; 28-as betű; vízszintesen középre, függőlegesen **felülre** igazítva |
| `BackButton` | a `MenuButton` prefab | **Pos Y** `-440`; felirat `Back` |

3. A `Body` szövege (a mintaprojektben megtalálod, onnan kimásolhatod):

```
Cinderwood is the sample game of the course notes
"Unity 2D játékfejlesztés".

ART
Woods Tileset and Background by karsiori (CC0)
Wizard Pack by LuizMelo (CC0)
Monsters Creatures Fantasy by LuizMelo (CC0)
Sideview Trees Platformer (Tree Set #1) by hernandack (CC BY 3.0)
opengameart.org/content/sideview-trees-platformer
Enviroment decorations by CDmir (CC0)
Wooded Crate by GrumpyDiamond (CC0)
Icons, items, gate, portal, teleport stone, goblin hut: own work

AUDIO
RPG Audio, Digital Audio, Interface Sounds by Kenney (CC0)
Calm Track by pmiller (CC0)

FONT
Liberation Sans (SIL Open Font License 1.1)

Sources and links: CREDITS.md in the project repository.
```

A saját játékodban ide a **te** forrásaid kerülnek. Vezesd a listát attól a naptól, hogy az első csomagot letöltöd: utólag kideríteni, honnan való egy hang, sokkal nehezebb.

4. A `BackButton` **On Click ()** listája: **MainMenu > ShowMain ()**, és a kattanás, ahogy a többi gombon.
5. A `MenuCanvas` **Main Menu** componentjén: **Credits Panel:** `CreditsPanel`; **Credits Back Button:** `BackButton`.

A `CreditsPanel` a `MenuCanvas` **utolsó** gyereke, ezért mindenre rákerül. Most látszik, miért lett a főmenü címe a `MainPanel` gyereke: a Credits panel nem teljesen átlátszatlan, és ha a cím közvetlenül a vásznon állna, átderengene a lista mögött. Így a `MainPanel` kikapcsolásával a cím is eltűnik. Hogy a szerkesztőben melyik panel van bekapcsolva, az mindegy: a `Start` rendet tesz.

### Próba

Play a `MainMenu` jelenetben.

<p class="figure"><img class="shot" src="img/ch21-menu-main.jpg" alt="A Game nézet a főmenüvel: a háttérben az erdő rétegei sötét fátyol alatt, fölül a Cinderwood felirat, alatta három gomb: a narancssárga Play, a fehér Credits és a fehér Quit" width="747"></p>

| Mit csinálsz? | Mi történik? |
|---|---|
| **le nyíl**, **fel nyíl** | a kijelölés lépked a három gomb között |
| **Enter** vagy kattintás a *Quit* gombon | semmi (a szerkesztőben) |
| *Credits* | megjelenik a lista, a *Back* gomb narancssárga |
| *Back* vagy **Esc** | vissza a főmenübe, megint a *Play* narancssárga |
| *Play* | az első pálya indul, a zene megy tovább |
| a pályán **Esc**, *Main Menu* | vissza a főmenübe |
| a pályán halál, *Main Menu* | vissza a főmenübe |
| a főmenüben megint *Play* | a hős nulla érmével, üres táskával indul |

<p class="figure"><img class="shot" src="img/ch21-menu-credits.jpg" alt="A Game nézet a Credits panellel: sötét háttér előtt a Credits cím, alatta a közreműködők listája három csoportban (ART, AUDIO, FONT), legalul a narancssárga Back gomb" width="747"></p>

<p class="figure"><img class="shot" src="img/ch21-hierarchy-menu.png" alt="A Hierarchy ablak a MainMenu jelenettel: MainCamera, GlobalLight2D, MenuCanvas (alatta Backdrop a hét háttérképpel: Background, Woods4, Woods3, Woods2, Vines, Woods1, Bushes; Shade; MainPanel a Title objektummal és a három kék gombbal; CreditsPanel a Title, a Body és a kék BackButton objektummal), EventSystem, Music" width="400"></p>

A kész `MainMenu` jelenet. A négy gomb kék: a `MenuButton` prefab példányai. (A `MainCamera`, a `GlobalLight2D` és a `Music` mellett áthúzott szem áll: a Scene nézetben el vannak rejtve, ahogy a pályákon.)

## 21.8 A győzelem

A győzelem képernyője a főmenü testvére: ugyanaz a háttér, ugyanaz a cím helye, ugyanaz a gomb. Megint másolunk.

1. Mentsd a jelenetet. A Project ablakban jelöld ki a `Scenes/MainMenu` jelenetet, **Ctrl+D**, a másolat neve legyen `Victory`. Nyisd meg.
2. A `MenuCanvas` neve legyen `VictoryCanvas`. Húzd ki a `Title` objektumot a `MainPanel` alól a `VictoryCanvas` objektumra, a `Shade` alá. Utána töröld a `MainPanel` és a `CreditsPanel` objektumot, és vedd le a vászonról a **Main Menu** componentet (jobb gomb a nevén, **Remove Component**).
3. A `Title` szövege legyen `Victory`. A `Shade` színében az **A** legyen `153`: itt szöveget kell olvasni a háttér előtt, sötétebb fátyol kell.
4. A `VictoryCanvas` új gyerekei:

| Objektum | Honnan? | Beállítás |
|---|---|---|
| `TimeLabel` | **Text - TextMeshPro** | szöveg `Time  00:00`; **Pos Y** `110`; 800 × 80; 56-os betű, középre |
| `CoinsLabel` | a `TimeLabel` másolata | szöveg `Coins  0`; **Pos Y** `30` |
| `MainMenuButton` | a `MenuButton` prefab | **Pos Y** `-140`; felirat `Main Menu` |

Új **MonoBehaviour Script**, a neve `VictoryScreen`:

```csharp
using TMPro;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

/// <summary>
/// A győzelem képernyője: kiírja a munkamenet adatait (játékidő, érmék), és visszavisz a főmenübe.
/// A Victory jelenet vásznára való.
/// </summary>
public class VictoryScreen : MonoBehaviour
{
    [Tooltip("A játékidőt kiíró szöveg.")]
    [SerializeField] private TMP_Text _timeLabel;

    [Tooltip("Az érmék számát kiíró szöveg.")]
    [SerializeField] private TMP_Text _coinsLabel;

    [Tooltip("Ez a gomb kapja a kijelölést (Main Menu).")]
    [SerializeField] private Button _firstButton;

    [Tooltip("A főmenü jelenetének neve, pontosan úgy, ahogy a Scene Listben szerepel.")]
    [SerializeField] private string _menuScene = "MainMenu";

    private void Start()
    {
        int totalSeconds = Mathf.FloorToInt(GameSession.PlayTime);
        int minutes = totalSeconds / 60;
        int seconds = totalSeconds % 60;

        // A :00 formátum két számjegyre egészít ki: 3 perc 7 másodperc így 03:07.
        _timeLabel.text = $"Time  {minutes:00}:{seconds:00}";
        _coinsLabel.text = $"Coins  {GameSession.Coins}";

        _firstButton.Select();
    }

    /// <summary>A Main Menu gomb hívja.</summary>
    public void QuitToMenu()
    {
        SceneManager.LoadScene(_menuScene);
    }
}
```

- **Ebben a jelenetben nincs hős.** Nem is kell: a képernyő a `GameSession` osztályból olvas, az pedig nem tartozik egyik jelenethez sem. Az előző fejezetben azért építettük, hogy a hős megkapja a régi adatait; most ugyanaz az osztály egy olyan jelenetet szolgál ki, amelyben senki nincs, aki emlékezhetne.
- **`/` és `%`: egész osztás és maradék.** A játékidő másodpercben van, törtszámként. A `Mathf.FloorToInt` levágja a törtrészt: 187,6 másodpercből 187 lesz. `187 / 60` értéke `3`, mert két egész szám osztása egész (ez a 19. fejezetben még csapda volt, itt éppen erre van szükség); `187 % 60` értéke `7`, ez a maradék. 187 másodperc tehát 3 perc 7 másodperc.
- **`{minutes:00}`.** A kapcsos zárójelben a kettőspont után **formátum** áll. A `00` azt kéri, hogy a szám legalább két számjegyű legyen, és ha rövidebb, nullával egészüljön ki: a `7`-ből `07` lesz. E nélkül az idő `3:7` formában jelenne meg.
- **Az érmék száma a kapunál mentett érték.** A `GameSession.Coins` akkor frissül, amikor a hős átlép egy kapun (`PlayerSession.Save`, 20.7. pont); a győzelemhez vezető kapu is ment, mielőtt jelenetet vált.
- **A két szám nem ugyanúgy bánik a kudarccal.** Halál után a *Retry* az érméket az érkezési állapotra állítja vissza, a játékidőt viszont nem: abba a sikertelen próbálkozások is beleszámítanak. Így van rendjén: az érme a hősé, az idő a játékosé.

5. A `VictoryCanvas` objektumra **Add Component > Victory Screen:** **Time Label:** `TimeLabel`; **Coins Label:** `CoinsLabel`; **First Button:** `MainMenuButton`.
6. A `MainMenuButton` **On Click ()** listája: a `VictoryCanvas` objektummal **VictoryScreen > QuitToMenu ()**, és a kattanás.

<p class="figure"><img class="shot" src="img/ch21-hierarchy-victory.png" alt="A Hierarchy ablak a Victory jelenettel: MainCamera, GlobalLight2D, VictoryCanvas (alatta Backdrop a hét háttérképpel, Shade, Title, TimeLabel, CoinsLabel és a kék MainMenuButton), EventSystem, Music" width="400"></p>

A kész `Victory` jelenet

7. **File > Build Profiles > Scene List > Add Open Scenes.** A lista:

| Sorszám | Jelenet |
|---|---|
| 0 | `MainMenu` |
| 1 | `Level01` |
| 2 | `Level02` |
| 3 | `Victory` |

<p class="figure"><img class="shot" src="img/ch21-scene-list.png" alt="A Build Profiles ablak Scene List része négy sorral: _Project/Scenes/MainMenu 0, _Project/Scenes/Level01 1, _Project/Scenes/Level02 2, _Project/Scenes/Victory 3" width="560"></p>

8. Nyisd meg a `Level02` jelenetet, és a `Portal` **Next Scene** mezőjébe írd: `Victory`.

Ennyi kellett ahhoz, hogy a játéknak vége legyen: egy szó egy mezőben. Az `ExitPortal` script nem tud a győzelemről, ő csak a következő jelenet nevét ismeri. Amikor elkészül a torony, a `Level02` kapuja a toronyba visz majd, a győzelem pedig oda kerül, ahová a terv szánta.

Játszd végig a `MainMenu` jelenetből indulva.

<p class="figure"><img class="shot" src="img/ch21-victory.jpg" alt="A Game nézet a győzelem képernyőjével: az erdő sötétített háttere előtt a Victory felirat, alatta Time 03:07 és Coins 23, legalul a narancssárga Main Menu gomb" width="747"></p>

A győzelem képernyője: a játékidő a két pályán töltött idő, a szünetek és a menü nélkül

## 21.9 Menü billentyűzettel és kontrollerrel

A 15. fejezet azt ígérte, hogy a kontrolleres menükezelés ebben a fejezetben kerül sorra. Valójában már majdnem kész van: azzal, hogy minden képernyőn **kijelöltél** egy gombot (`Select()`), megtetted, amit a kódnak tennie kell. A többit az `EventSystem` végzi.

Jelöld ki a `MainMenu` jelenetben az `EventSystem` objektumot, és nézd meg az **Input System UI Input Module** componentet.

<p class="figure"><img class="shot" src="img/ch21-eventsystem.png" alt="Az EventSystem Inspectora: Event System és Input System UI Input Module. A modul mezői: Move Repeat Delay 0.5, Move Repeat Rate 0.1, Deselect On Background Click (a felirat vége levágva, a jelölőnégyzet üres), Actions Asset: DefaultInputActions, Point: UI/Point, Left Click: UI/Click, Move: UI/Navigate, Submit: UI/Submit, Cancel: UI/Cancel" width="400"></p>

① az akciókészlet, amelyből a felület dolgozik · ② a három akció, amelyről ez a pont szól · ③ a jelölőnégyzet, amelyet mindjárt kikapcsolunk (a képen már üres; a felirata a keskeny Inspectorban nem fér ki: **Deselect On Background Click**)

Az **Actions Asset** mezőben a `DefaultInputActions` áll. Ez nem a projekt akciókészlete (`InputSystem_Actions`), hanem az Input System csomag saját, beépített készlete: a 15.2. pont ezt úgy mondta, hogy a felületnek „saját akciókészlete van”. Van benne egy `UI` nevű akciócsoport, és a component alsó sorai megmutatják, melyik akcióját mire használja a felület:

| Akció | Billentyűzet | Kontroller | Mit csinál a felületen? |
|---|---|---|---|
| `Navigate` | nyilak, **W A S D** | a karok, D-pad | a kijelölést a szomszédos elemre viszi |
| `Submit` | **Enter** | alsó gomb | megnyomja a kijelölt gombot |
| `Cancel` | **Esc** | jobb oldali gomb | „vissza”: a felület maga nem kezd vele semmit, nekünk kell |
| `Point`, `Click` | egér | | mutatás és kattintás |

A projekt saját akciókészletében is van `UI` csoport, ugyanezekkel az akciókkal és kötésekkel (**Edit > Project Settings > Input System Package > Input Actions**, bal oldalt a `UI` sor): a sablon hozta, és a kettő kötésről kötésre egyezik. Ott meg is nézheted őket. A `Submit` és a `Cancel` kötése szokatlan alakú: `*/{Submit}` és `*/{Cancel}`. Ezek nem egy konkrét gombot neveznek meg, hanem egy **szerepet** („megerősítés”, „vissza”), amelyet minden eszköz a maga gombjával tölt be: a billentyűzet az **Enter** és az **Esc** billentyűvel, a kontroller az alsó és a jobb oldali gombjával.

Három dolgot érdemes megérteni ebből.

**A felület nem a `Player` csoportból dolgozik.** Amikor a `GameFlow` szünetben kikapcsolja a `Player` csoportot, a hős megáll, de a menü tovább működik: a felület akciói másik készletben élnek, és azokat senki nem kapcsolta ki. Ezért lehetett a 15. fejezet óta álló idő mellett is gombot nyomni.

**A `Cancel` az egyetlen, amelyhez kód kellett.** A `Navigate` és a `Submit` a gombokra tartozik, azokat az `EventSystem` elintézi. Hogy a „vissza” egy adott képernyőn mit jelent, azt csak mi tudhatjuk: a `MainMenu` script `Update` metódusa ezért figyeli a `Cancel` akciót, és a Credits panelről visszalép. A script a **projekt** készletéből kéri el az akciót (`InputSystem.actions.FindAction("UI/Cancel")`), nem a beépítettből; a kötésük ugyanaz, tehát ugyanarra a gombra figyelnek. (Ha egyszer átírod a projekt `UI` csoportjának kötéseit, a gombok nem követik: ők a beépített készletet figyelik, amíg az **Actions Asset** mezőbe be nem húzod a projektét.)

**Egy billentyű, több akció.** A pályán az **Esc** a `Player` csoport `Pause` akcióját nyomja meg, a főmenüben a `UI` csoport `Cancel` akcióját. Mindkettő mindig megtörténik, amikor a billentyűt lenyomod; hogy lesz-e belőle valami, az attól függ, figyel-e rá valaki az adott képernyőn.

### A kijelölés ne vesszen el

Indítsd el a `MainMenu` jelenetet, kattints az egérrel a **háttérre** (ne gombra), aztán nyomd meg a le nyilat. Nem történik semmi: a kattintás megszüntette a kijelölést, és a `Navigate` akciónak nincs honnan elindulnia. Aki egérrel és billentyűzettel felváltva játszik, annak a menü így „beragad”; kontrollerrel pedig egyáltalán nem lehet visszaszerezni a kijelölést.

Ezt a viselkedést a képen ③ számmal jelölt jelölőnégyzet kéri.

1. Állítsd le a játékot. Az `EventSystem` objektumon, az **Input System UI Input Module** componenten vedd ki a **Deselect On Background Click** pipáját.
2. Tedd meg ugyanezt a másik három jelenetben is (`Level01`, `Level02`, `Victory`), és mentsd őket.

Próbáld ki újra: a háttérre kattintás után a *Play* narancssárga marad, a le nyíl a *Credits* gombra lép, és a gombok egérrel ugyanúgy kattinthatók. A pályán a szünet és a vereség panelje is ettől lesz megbízható: akárhová kattint a játékos, az **Enter** utána is a kijelölt gombot nyomja meg.

Ez megint négy jelenetben ugyanaz a mozdulat volt. Tudod már, mit jelez.

Kontrollerrel a jegyzet írásakor nem próbáltam ki a menüt; ha van kéznél, próbáld végig az összes képernyőt.

## 21.10 A teljes kép és a commit

Ki mit állít, és ki kit kér meg?

| Ki szól? | Mivel? | Kinek? | Mi történik? |
|---|---|---|---|
| a játékos (**Esc**) | `Pause` akció | `GameFlow` | szünet be, szünet ki |
| `Health` (a hősön) | `Died` | `PlayerDeath` | a hős irányítása megszűnik, lefut a halál mozdulata |
| `Health` (a hősön) | `Died` | `GameFlow` | egy másodperc múlva `GameOver` |
| a panelek gombjai | **On Click ()** | `GameFlow` | folytatás, újratöltés, főmenü |
| `GameFlow` | `AddPlayTime` | `GameSession` | nő a játékidő |
| a főmenü gombjai | **On Click ()** | `MainMenu` | új játék, Credits, kilépés |
| `ExitPortal` (a `Level02` kapuja) | `LoadScene("Victory")` | a Unity | a győzelem jelenete töltődik be |
| `VictoryScreen` | olvas | `GameSession` | játékidő és érmék a képernyőn |

A jelenetek és ami bennük van:

| Jelenet | Tartalma | Ki tölti be? |
|---|---|---|
| `MainMenu` | vászon, zene | a játék indulása; a `GameFlow` és a `VictoryScreen` (*Main Menu* gombok) |
| `Level01` | pálya, hős, HUD, `GameManager` | a `MainMenu` (*Play*); saját maga (*Retry*, *Restart*) |
| `Level02` | pálya, hős, HUD, `GameManager` | az első pálya kapuja; saját maga |
| `Victory` | vászon, zene | a második pálya kapuja |

**A prefabok.** Új a `MenuButton`; a `HUD` új panelt és új gombot kapott (ezek a prefabban vannak), a kötéseik a két pálya jelenetében.

**A CREDITS.md** nem változott: ebben a fejezetben nem került új csomag a projektbe. A játékbeli *Credits* képernyő és a fájl mostantól együtt jár: ha új forrást használsz, mindkettőbe írd be.

Nézz a Console-ra (nincs benne hiba és figyelmeztetés), mentsd mind a négy jelenetet, és commitolj:

```
git add .
git commit -m "Chapter 21: game flow, main menu, credits, game over, victory"
git push
```

A kész scriptek megnézhetők a mintaprojektben: [`GameFlow.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.21/Assets/_Project/Scripts/GameFlow.cs), [`MainMenu.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.21/Assets/_Project/Scripts/MainMenu.cs), [`VictoryScreen.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.21/Assets/_Project/Scripts/VictoryScreen.cs), valamint a módosított [`PlayerDeath.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.21/Assets/_Project/Scripts/PlayerDeath.cs) és [`GameSession.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.21/Assets/_Project/Scripts/GameSession.cs) a `v0.21` címkén.

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti állapotot.

1. **Szünet a halál pillanatában.** Halj meg, és **mielőtt** a vereség panelje megjelenne, nyomd meg az **Esc** billentyűt. Mi látszik? Várj öt másodpercet, aztán folytasd a játékot. Mikor jelenik meg a vereség panelje, és miért nem előbb? (Segítség: az `Invoke` a játék idejét méri.)
2. **Két `bool`.** Írd fel papíron a `GameFlow` állapotait két `bool` mezővel (`_isPaused`, `_isGameOver`). Hány kombináció van, és melyiknek nincs értelme? Hány lenne három `bool` mezővel, ha a győzelem is a pályán belüli állapot volna?
3. **Az elveszett kijelölés kódból.** A `MainMenu` jelenetben tedd vissza a **Deselect On Background Click** pipát, és oldd meg ugyanazt a `MainMenu` scriptben: ha nincs kijelölt elem, és a játékos megnyomja a `Navigate` akciót, a látható panel első gombja kapja a kijelölést. (Segítség: `EventSystem.current.currentSelectedGameObject`.) Melyik megoldás a jobb, és mikor kellene mégis a kód?
4. **Kilépés a szerkesztőben is.** A *Quit* gomb a szerkesztőben nem csinál semmit, ezért nem lehet kipróbálni. Egészítsd ki a `Quit` metódust úgy, hogy a szerkesztőben a Play módot állítsa le: `UnityEditor.EditorApplication.isPlaying = false;`. Ezt a sort `#if UNITY_EDITOR` és `#endif` közé kell tenned. Mi történik a kész játék fordításakor, ha kihagyod a két sort, és miért?
5. **Folytatás.** Készíts *Continue* gombot a főmenübe a *Play* fölé. Csak akkor lehessen megnyomni, ha van megőrzött adat (`GameSession.HasData`; a gomb **Interactable** mezője kódból: `button.interactable`). Hová vigyen? A `GameSession` nem tudja, melyik pályán járt a hős: egészítsd ki egy `Level` tulajdonsággal, amelyet a `Save` kap meg. Gondold végig azt is, mi legyen a gombbal a győzelem után: a második pálya kapuja is ment, tehát megőrzött adat akkor is van, amikor a játék már véget ért. (Ez a mentés fejezetének előszobája.)
6. **Hányadik próbálkozás?** Számold a hős halálait a `GameSession` osztályban, és írd ki a győzelem képernyőjére (`Deaths  3`). Ki szóljon a `GameSession` osztálynak: a `PlayerDeath` vagy a `GameFlow`? Indokold.
7. **Idő a HUD-on.** Írd ki a játékidőt a HUD-ra, az érmeszámláló fölé. Honnan vegye a script az értéket, és milyen gyakran frissüljön? Emeld ki a `VictoryScreen` három sorát (percek, másodpercek, formázás) egy közös helyre, hogy ne legyen kétszer leírva. Hová tennéd?
8. **Úszó panel.** A vereség panelje hirtelen jelenik meg. Tegyél rá **Canvas Group** componentet, és írj scriptet, amely fél másodperc alatt 0-ról 1-re viszi az **Alpha** értékét. A `Time.deltaTime` álló időnél 0: mi kell helyette? (Segítség: `Time.unscaledDeltaTime`.)
9. **Biztos kilépsz?** A szünetpanel *Main Menu* gombja kérdés nélkül eldobja a játékot. Készíts megerősítő panelt (*Leave the game? Yes / No*). Új állapot kell hozzá a `GameFlow` scriptben, vagy elég egy panel a `Paused` állapoton belül? Mit csináljon ilyenkor az **Esc**?
10. **Hányszor kötötted be?** Számold össze, hány mezőt és gombsort kellett a `Level02` jelenetben újra bekötni ebben a fejezetben. Írd le három mondatban, mi változna, ha a HUD és a `GameManager` egy **harmadik**, közös jelenetben élne, amely minden pálya mellé betöltődik: mit nem kellene többé pályánként bekötni, és mi lenne az új gond? (Gondolj a `Player Health` mezőre: a hős a pálya jelenetében marad.)

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | A `Scripts` mappában nincs `PauseController`, van `GameFlow`; a `GameManager` componentje mindkét pályán **Game Flow**, a régi mezői megmaradtak. |
| ☐ | A `PlayerDeath` scriptben nincs `LoadScene` és `Invoke`. |
| ☐ | A `HUD` prefabban a `PausePanel` három gombot, a `GameOverPanel` két gombot tartalmaz. |
| ☐ | Mindkét pályán be van kötve a **Player Health**, a **Game Over Panel** és a **Game Over First Button**, és mind az öt gomb első **On Click ()** sora. |
| ☐ | A hős halála után egy másodperccel megjelenik a vereség panelje; az **Esc** ilyenkor nem csinál semmit. |
| ☐ | A *Retry* után a pálya elölről indul, az idő megy, a hős mozog. |
| ☐ | A `MainMenu` jelenetben a vászon alatt `Backdrop`, `Shade`, `MainPanel`, `CreditsPanel` áll, ebben a sorrendben; a `Title` a `MainPanel` gyereke. |
| ☐ | A `MenuButton` prefab **On Click ()** listája üres; a jelenetekben minden példánynak két sora van. |
| ☐ | A főmenü indulásakor a *Play* narancssárga; a *Credits* panelen a *Back*. Az **Esc** a panelről visszavisz. |
| ☐ | A *Play* mindig tiszta lappal indít: nulla érme, üres táska. |
| ☐ | A **Deselect On Background Click** pipa mind a négy jelenet `EventSystem` objektumán ki van véve; a háttérre kattintás után a nyilak tovább lépkednek. |
| ☐ | A zene a menüben indul, és a *Play* után megszakítás nélkül szól tovább. |
| ☐ | A Scene List négy sora: `MainMenu` (0), `Level01` (1), `Level02` (2), `Victory` (3). |
| ☐ | A `Level02` kapuja a `Victory` jelenetet tölti be; a képernyőn az idő `00:00` formájú, az érmék száma egyezik azzal, amennyivel a kapun átléptél. |
| ☐ | El tudod mondani, miért `enum` és nem két `bool` a játék állapota. |
| ☐ | El tudod mondani, miért kell a Credits képernyő. |
| ☐ | A Console üres: nincs benne hiba és figyelmeztetés. |
| ☐ | A fejezet állapota commitolva van, mind a négy jelenet mentve. |

## Ha valami nem megy

Ebben a fejezetben sok mezőt kellett bekötni, ezért a tábla elején az üresen maradt mezők állnak. A hibaüzenet kétféle lehet. Ha a mező a Unity saját típusára mutat (például `GameObject`), az üzenet megnevezi a mezőt: `UnassignedReferenceException`. Ha scriptre mutat (`Health`, `Button`: a gomb is script), sima `NullReferenceException` érkezik, mezőnév nélkül; ilyenkor az üzenet alatti sor mondja meg, melyik script hányadik sorában történt a baj.

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A `GameManager` componentje helyén *Missing Script* áll | a scriptet nem a Unityben nevezted át, és a `.meta` fájl nem ment vele | **Add Component > Game Flow**, és kösd be újra a mezőket (15.8. és 16.9. pont) |
| `NullReferenceException` a `GameFlow` `OnEnable` metódusában | a **Player Health** mező üres | húzd rá a `Player` objektumot (mindkét pályán) |
| `UnassignedReferenceException`: *The variable _gameOverPanel of GameFlow has not been assigned* | a **Game Over Panel** mező üres | húzd rá a `HUD/GameOverPanel` objektumot (mindkét pályán) |
| A hős meghal, és nem történik semmi | a **Player Health** mezőben nem a hős, hanem egy goblin `Health` componentje van | a `Player` objektum kell |
| A vereség panelje a játék elejétől látszik | a `GameFlow` **Game Over Panel** mezőjében a `PausePanel` van | a `GameOverPanel` kell |
| A *Retry* vagy a *Main Menu* gombra semmi nem történik | az **On Click ()** első sora üres (*None (Object)*, *No Function*) | húzd be a `GameManager` objektumot, és válassz függvényt; a másik pályán is |
| A második pályán a gombok nem működnek, az elsőn igen | a kötések jelenetenként külön élnek | 21.4. pont, 8. lépés |
| A vereség után a hős állva merevedik meg | a **Game Over Delay** `0` | `1` |
| A *Main Menu* gombra piros sor: *Scene 'MainMenu' couldn't be loaded* | a jelenet nincs a Scene Listben, vagy a **Menu Scene** mező el van gépelve | **File > Build Profiles > Scene List** |
| A főmenüben a gombok nem reagálnak | a jelenetben nincs `EventSystem` | **GameObject > UI (Canvas) > Event System** |
| A főmenü gombjaira kattintva a háttér „elnyeli” a kattintást | a `Shade` vagy a háttérképek **Raycast Target** pipája bent maradt, és a gombok **fölöttük** állnak a Hierarchyben | vedd ki a pipát; a `MainPanel` a `Shade` **alatt** legyen a listában |
| A menü elemei rossz sorrendben takarják egymást | a vásznon a Hierarchy sorrendje a rétegrend | 21.5. pont: ami lejjebb áll, az rajzolódik később |
| `UnassignedReferenceException`: *The variable _creditsPanel of MainMenu has not been assigned*, és a hiba képkockánként ismétlődik | a **Credits Panel** (vagy a **Main Panel**) mező üres | 21.6. és 21.7. pont |
| `NullReferenceException` a `MainMenu` `ShowMain` metódusában, induláskor | a **First Button** mező üres | húzd rá a `PlayButton` objektumot |
| A *Credits* gombra `NullReferenceException` a `ShowCredits` metódusban; a lista megjelenik, de a *Back* nincs kijelölve | a **Credits Back Button** mező üres | húzd rá a `BackButton` objektumot |
| `NullReferenceException` a `MainMenu` `Update` metódusában | nincs `UI/Cancel` akció a projekt akciókészletében (átnevezted vagy törölted) | Input Actions Editor: `UI` csoport, `Cancel` akció |
| A háttérre kattintás után a nyilak nem lépnek a gombok között | a **Deselect On Background Click** be van pipálva az adott jelenet `EventSystem` objektumán | 21.9. pont |
| A *Play* után a hős a régi érméivel indul | a `Play` metódusból hiányzik a `GameSession.Clear()` | 21.6. pont |
| A menüben nincs zene | a `MainMenu` jelenetben nincs `Music` objektum | másold át a `Level01` jelenetből |
| A menüből indítva a pályán kétszer szól a zene | a menü `Music` objektumán nincs **Persistent Music** | a `Level01` `Music` objektumát másold, ne újat készíts |
| A győzelem képernyőjén `Time  3:7` áll | a formátum hiányzik | `{minutes:00}:{seconds:00}` |
| A győzelem képernyőjén mindig `00:00` és `0` áll | a `Victory` jelenetet közvetlenül indítottad a szerkesztőben: nincs munkamenet | a `MainMenu` jelenetből játszd végig |
| A kész játék a pályával indul, nem a menüvel | a Scene Listben nem a `MainMenu` áll a 0-s helyen | húzd a lista tetejére |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.21` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.21).

---

# 22. fejezet: Közös felület és táska

Az előző fejezet egy panasszal állt meg: ugyanazokat a mezőket és gombokat kétszer kellett bekötni, mert minden pályának saját HUD-ja van. Ebben a fejezetben a felület **kiköltözik a pályákból**. Egyetlen példányban, saját jelenetben él majd, és a játék a pálya mellé tölti be. A dolog nehezebbik fele nem a költözés, hanem az, ami miatt eddig nem lehetett: a HUD-nak a hősre van szüksége, a hős pedig a pályán marad. Meg kell tanítanunk a felületet arra, hogy a hőst **futás közben** kapja meg.

A költözésnek azonnal lesz haszna is. A 19. fejezet óta a hős táskája nyolcrekeszes, de csak négyet láttál belőle. Most elkészül a táska panelje, és mivel a felület már közös, **egyszer** kell megépíteni, minden pályára.

**Új fogalmak:** kötés futás közben (runtime binding), interface mint közös kérés, több jelenet egyszerre (additive scene loading), közös felület (UI scene), aktív jelenet (active scene), jelenetek közötti hivatkozás (cross-scene reference), több jelenet a Hierarchyben, futás közben létrehozott felületelem, **Grid Layout Group**, `ISelectHandler`, a kijelölés visszaadása, rekeszek cseréje, `[TextArea]`, `const`.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.21` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.21). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.21 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 22.1 Mit kér a terv?

A terv (GDD) 9.2. pontja egyetlen mondatban mondja ki a fejezet első felét:

> *The HUD and all menus live in their own UI scene, loaded on top of the level scene, so levels contain no UI objects.*

A felület tehát saját jelenetben él, a pálya **fölé** töltve, és a pályákban nincs felületelem. A második felét, a táskát a terv két helyen írja le:

| Hol? | Mit kér? | Ebben a fejezetben |
|---|---|---|
| 3.5. pont | nyolc rekesz; a panel az *Inventory* gombra nyílik, és megállítja a játékot; az első négy rekesz a gyorssáv | elkészül |
| 7. pont (irányítás) | *Inventory*: **Tab** vagy **I**, kontrolleren **Select** | elkészül |
| 9.2. pont | *8 slots, item name and description, Use, Close* | elkészül, és egy ráadás: a rekeszek tartalma felcserélhető |

A ráadás a gyorssáv miatt kell. A sávot az első négy rekesz adja, és ami ötödikként került a táskába, az eddig nem volt elérhető a számgombokkal. Ha a rekeszek cserélhetők, a játékos maga dönti el, mi legyen kéznél.

A munka sorrendje:

| Lépés | Mi készül? | Új kód? |
|---|---|---|
| 22.2 | számvetés: mit kell pályánként bekötni, és miért | nincs |
| 22.3 | a HUD futás közben kapja meg a hőst | két rövid script, kilenc átírva |
| 22.4 | a `UI` jelenet: a felület kiköltözik | nincs |
| 22.5 | a pályák betöltik maguk mellé | egy rövid script |
| 22.6 | a táska új képességei: csere, leírás, használat a panelről | három script kiegészítve |
| 22.7 | egy rekesz és a panel | két script |
| 22.8 | a `GameFlow` negyedik állapota | egy script kiegészítve |
| 22.9 | próba | nincs |

A 22.3. pont a legkényesebb: nyolc HUD-script mezőjét törlöd, és amíg a végére nem érsz, a játék nem indul el. Ezért a fejezetet **ne a pont közepén hagyd abba**, és commitolj előtte.

## 22.2 Huszonöt kötés

Nyisd meg a `Level02` jelenetet, és számold össze, hány olyan hivatkozás van a felületen és a `GameManager` objektumon, amelyet **ennél a pályánál külön** kellett behúzni:

| Mi? | Hány? | Hová mutat? |
|---|---|---|
| életcsík, manacsík, töltetek, szilánkok, érmeszámláló, sebzésjelző | 6 | a hősre |
| a gyorssáv négy rekesze | 4 | a hősre |
| a képességsáv három ikonja | 3 | a hősre |
| a `GameFlow` mezői (a hangfájlokon kívül) | 6 | egy a hősre, öt a HUD-ra |
| a panelek gombjainak **On Click ()** sorai | 6 | a `GameManager` objektumra |
| **összesen** | **25** | |

Huszonöt pályánként, két pályán ötven. A számnál is érdekesebb az utolsó oszlop, mert két csoportra bomlik:

- **Tizenegy** kötés a felület és a `GameManager` **között** húzódik. Ezek csak azért ismétlődnek, mert a két objektum pályánként újra létezik. Ha a kettő együtt költözik, a kötéseik is velük mennek, és egyetlenegyszer élnek.
- **Tizennégy** kötés a **hősre** mutat. A hős minden pályán másik objektum, és ott is marad, ahol van.

A tizenegy tehát magától megoldódik. A tizennéggyel az a baj, hogy az Inspectorban többé be sem húzhatók. Egy mező csak a **saját jelenetének** objektumaira és a Project ablak fájljaira mutathat; másik jelenet objektumára nem, mert az a jelenet lehet, hogy be sincs töltve. A Unity ezt nem engedi elmenteni.

Marad tehát a fordított irány. Nem mi mondjuk meg előre a HUD-nak, hol a hős, hanem **induláskor megkapja**, amikor a hős már biztosan ott van.

> **Két kérdés minden hivatkozásnál.** *Mikor derül ki, mire mutat?* Ha már szerkesztés közben tudod, húzd be az Inspectorban: látszik, ellenőrizhető, nem kell hozzá kód. Ha csak futás közben derül ki (másik jelenetből jön, menet közben születik, a játékos választja), akkor kódból kell átadni. *Ki adja át?* Lehetőleg egyvalaki, egy helyen.

## 22.3 A HUD megkapja a hőst

### Mit kérhet közösen tizennégy különböző dolog?

A `HealthBar` a hős `Health` componentjét kéri, a `CoinCounter` a `Wallet` componentet, az `ItemSlotView` az `Inventory` componentet. Első ránézésre mind mást akar. Valójában mindegyik ugyanazt kéri: *„szólj, ha megvan a hős, a többit kikeresem magamnak”*. Az ilyen közös kérésre való az **interface** (11. és 19. fejezet).

Új script (**Empty C# Script**), a neve `IPlayerBindable`:

```csharp
using UnityEngine;

/// <summary>
/// Aki ezt megvalósítja, annak a hősre van szüksége, de egy másik jelenetben él, ezért az Inspectorban nem lehet
/// ráhúzni semmit. A hőst futás közben kapja meg: a PlayerBinder keresi meg, és ő hívja a Bind metódust.
/// </summary>
public interface IPlayerBindable
{
    /// <summary>Megkapja a hőst. Itt kell eltenni a szükséges componentjeit, és feliratkozni az eseményeikre.</summary>
    void Bind(GameObject player);
}
```

- **Az interface nem mondja meg, mit kezdjen vele a megvalósító.** Csak annyit ír elő, hogy van egy `Bind` metódusa, amely megkapja a hőst.
- **`GameObject player`, és nem `Health` vagy `Wallet`:** így egyetlen metódus elég mindenkinek. A hősből mindenki a saját componentjét kéri el.

### Aki összeköti őket

Kell valaki, aki induláskor megkeresi a hőst, és végigjárja az érdeklődőket. A neve legyen `PlayerBinder`:

```csharp
using UnityEngine;

/// <summary>
/// Összeköti a felületet a hőssel: induláskor megkeresi a hőst, és odaadja mindenkinek, aki kér belőle
/// (IPlayerBindable) ebben a jelenetben. Így a HUD egyetlen eleme sem tudja, melyik pályán van, és hogyan kell a hőst megtalálni.
/// Jelenetenként egy GameObjectre való (GameManager).
/// </summary>
public class PlayerBinder : MonoBehaviour
{
    // Start, és nem Awake: addigra a felület minden elemének lefutott az Awake metódusa.
    private void Start()
    {
        GameObject player = GameObject.FindWithTag("Player");

        if (player == null)
        {
            Debug.LogError("A PlayerBinder nem talál Player címkéjű GameObjectet: a HUD üres marad.", this);
            return;
        }

        // Csak ennek a jelenetnek a gyökereit járjuk be, a pályáét nem.
        foreach (GameObject root in gameObject.scene.GetRootGameObjects())
        {
            // A true miatt a kikapcsolt objektumokat is megtalálja: a panelek a játék elején nem látszanak.
            foreach (IPlayerBindable bindable in root.GetComponentsInChildren<IPlayerBindable>(true))
            {
                bindable.Bind(player);
            }
        }
    }
}
```

- **`FindWithTag("Player")`:** a hős `Player` címkéjét a 10. fejezet óta használjuk. A keresés minden betöltött jelenetet átnéz, ezért akkor is megtalálja a hőst, amikor az már másik jelenetben él. Lassú művelet, de betöltésenként egyszer fut.
- **`Debug.LogError` és `return`:** ha nincs hős, a HUD nem működhet. Jobb egy mondat, amely megmondja, mi hiányzik, mint tizennégy `NullReferenceException`.
- **`gameObject.scene.GetRootGameObjects()`:** a saját jelenetünk legfelső szintű objektumai. A `gameObject.scene` az a jelenet, amelyben ez az objektum él. Ez most még a pálya; a fejezet végére csak a felület jelenete lesz, és akkor a bejárás már nem megy végig feleslegesen a pálya több száz objektumán.
- **`GetComponentsInChildren<IPlayerBindable>(true)`:** a `GetComponentsInChildren` interface-szel is működik: mindenkit visszaad, aki megvalósítja. A `true` a kikapcsolt objektumokat is beleveszi, és ez fontos lesz: a táskapanel a játék elején nem látszik.
- **`Start`, és nem `Awake`:** ekkor már minden `Awake` lefutott, vagyis a HUD elemei és a hős componentjei is készen állnak (6. és 15. fejezet).

> **Miért nem keresi meg minden elem magának a hőst?** Tizennégy `FindWithTag` is működne. De akkor tizennégy script tudná, hogyan kell a hőst megtalálni, és ha ez egyszer változik (több hős, választható karakter), tizennégy helyen kellene átírni. Így egyetlen helyen kell.

### A `ManaBar`: a minta

Mind a nyolc HUD-script ugyanazt a három változást kapja. A legegyszerűbbön látszik a legjobban:

```csharp
using UnityEngine;
using UnityEngine.UI;

/// <summary>
/// Manacsík: a hős manáját mutatja egy kitöltődő képpel (Image, Image Type: Filled).
/// Ugyanúgy működik, mint az életcsík: a Mana ManaChanged eseményére rajzolja újra magát.
/// A HUD ManaBar objektumára való.
/// </summary>
public class ManaBar : MonoBehaviour, IPlayerBindable
{
    [Tooltip("A kitöltés képe (Image Type: Filled).")]
    [SerializeField] private Image _fill;

    private Mana _mana;

    public void Bind(GameObject player)
    {
        _mana = player.GetComponent<Mana>();
        _mana.ManaChanged += Mana_ManaChanged;
        Refresh();
    }

    private void OnDestroy()
    {
        if (_mana != null)
        {
            _mana.ManaChanged -= Mana_ManaChanged;
        }
    }

    private void Mana_ManaChanged()
    {
        Refresh();
    }

    private void Refresh()
    {
        _fill.fillAmount = _mana.CurrentMana / _mana.MaxMana;
    }
}
```

A régihez képest:

1. **Az osztály mellé odakerült az interface:** `MonoBehaviour, IPlayerBindable`.
2. **A hősre mutató mező már nem `[SerializeField]`.** Sima privát mező lett, az Inspectorból eltűnik, és a `Bind` tölti ki.
3. **A feliratkozás átköltözött.** Eddig az `OnEnable` iratkozott fel, és az `OnDisable` le. Az `OnEnable` idejében most még nincs mire feliratkozni, ezért a `Bind` végzi, a párja pedig az `OnDestroy`. A `Bind` a végén rögtön ki is rajzolja a kezdőállapotot: a `Start` metódusra nincs többé szükség.

Az `OnDestroy` elején az `if` azért kell, mert előfordulhat, hogy `Bind` nem is volt (nincs hős a jelenetben).

### A többi hét

A minta szerint írd át őket. A táblázat megmondja, melyik mező tűnik el az Inspectorból, és melyik eseményre kell feliratkozni; a `Bind` mindegyiknél `player.GetComponent<...>()` hívással kezdődik, feliratkozik, és a végén `Refresh();`.

| Script | A hőstől kért component | Esemény |
|---|---|---|
| `EmberPips` | `Embers` | `EmbersChanged` |
| `ShardPips` | `Inventory` | `Changed` |
| `CoinCounter` | `Wallet` | `CoinsChanged` |
| `ItemSlotView` | `Inventory` | `Changed` |
| `DamageFlash` | `Health` | `Damaged` **és** `Died`; `Refresh` nincs |
| `HealthBar` | `Health` | `HealthChanged`; van benne egy csavar, lásd lent |
| `AbilityIcon` | `Ability`, de nem `GetComponent` hívással | `Denied`; lásd lent |

A `CoinCounter` így fest a végén, a másik három sima eset ugyanilyen:

```csharp
public class CoinCounter : MonoBehaviour, IPlayerBindable
{
    [Tooltip("A számot mutató szöveg.")]
    [SerializeField] private TMP_Text _label;

    private Wallet _wallet;

    public void Bind(GameObject player)
    {
        _wallet = player.GetComponent<Wallet>();
        _wallet.CoinsChanged += Wallet_CoinsChanged;
        Refresh();
    }

    private void OnDestroy()
    {
        if (_wallet != null)
        {
            _wallet.CoinsChanged -= Wallet_CoinsChanged;
        }
    }

    private void Wallet_CoinsChanged()
    {
        Refresh();
    }

    private void Refresh()
    {
        _label.text = _wallet.Coins.ToString();
    }
}
```

**A `HealthBar` csavarja.** Ugyanezt a scriptet használja a HUD életcsíkja és az ellenségek feje fölött lebegő csík. Az ellenségnek a **saját** életét kell mutatnia, nem a hősét, és azt nem is kell senkinek átadnia, hiszen a csík a gazdája gyereke:

```csharp
    private Health _health;

    private void Awake()
    {
        // Az ellenség csíkja a gazdája gyereke, ezért magától megtalálja.
        // A HUD csíkja fölött nincs Health: az a hőst a Bind metóduson át kapja meg.
        Health owner = GetComponentInParent<Health>();

        if (owner != null)
        {
            SetHealth(owner);
        }
    }

    // A Health az Awake metódusában állítja be a kezdőértéket; a Start mindig az Awake-ek után fut,
    // ezért itt már biztosan a jó számot olvassuk ki.
    private void Start()
    {
        if (_health != null)
        {
            Refresh();
        }
    }

    public void Bind(GameObject player)
    {
        // Akinek már van gazdája (az ellenségek csíkja), annak nem a hős élete kell.
        if (_health != null)
        {
            return;
        }

        SetHealth(player.GetComponent<Health>());
        Refresh();
    }

    private void OnDestroy()
    {
        if (_health != null)
        {
            _health.HealthChanged -= Health_HealthChanged;
        }
    }

    private void SetHealth(Health health)
    {
        _health = health;
        _health.HealthChanged += Health_HealthChanged;
    }
```

- **Az `Awake` felfelé keres:** ha a csík fölött van `Health`, az a gazdája. Ezt eddig is tudta (a **Health** mezőt az ellenségeknél üresen hagytad, 15.7. pont), csak most nincs mező, amelyet előbb meg kellene nézni.
- **A HUD fölött nincs `Health`:** ott az `Awake` nem talál semmit, és a csík vár a `Bind` hívásra.
- **A `Bind` elején az `if`:** az ellenség csíkja is `HealthBar`, tehát a `PlayerBinder` őt is megtalálja, ha egy jelenetben vannak. Akinek már van gazdája, az nem kéri a hőst. E nélkül minden goblin feje fölött a **hős** élete látszana.
- **`SetHealth`:** a két út közös vége. Aki megkapta a `Health` hivatkozást, az feliratkozik.
- **A `Start` itt megmarad,** az ellenségek miatt: ők nem kapnak `Bind` hívást, és a kezdőállapotot nekik is ki kell rajzolni.

**Az `AbilityIcon`.** A hősön három képesség van, három gyerekobjektumon, tehát a `GetComponent` nem elég: meg kell mondani, melyik. Eddig a behúzott hivatkozás mondta meg, most egy sorszám:

```csharp
    [Tooltip("A hős hányadik képességét mutatja. A sorszám 0-tól indul, a sorrend a képességek sorrendje a Player prefab Hierarchyjében.")]
    [SerializeField] private int _abilityIndex;

    // ...

    private Ability _ability;

    public void Bind(GameObject player)
    {
        // A GetComponentsInChildren fentről lefelé járja be a hierarchiát, ezért a sorrend mindig ugyanaz.
        Ability[] abilities = player.GetComponentsInChildren<Ability>();
        _ability = abilities[_abilityIndex];
        _ability.Denied += Ability_Denied;
    }

    private void OnDestroy()
    {
        if (_ability != null)
        {
            _ability.Denied -= Ability_Denied;
        }
    }
```

A `GetComponentsInChildren` mindig fentről lefelé járja be a hierarchiát, ezért a tömb sorrendje ugyanaz, mint a képességeké a `Player` prefab Hierarchyjében: `0` a botcsapás, `1` a tűzgolyó, `2` a parázsrobbanás. Az `Update` elejére egy vizsgálat kerül, mert az első képkockákban még lehet, hogy nincs hős:

```csharp
    private void Update()
    {
        if (_ability == null)
        {
            return;
        }

        _cooldownOverlay.fillAmount = _ability.CooldownFraction;
        // ...
```

A teljes scriptek a fejezet végén lévő linkeken megnézhetők.

### A `GameFlow` is a hősre vár

A `GameFlow` a hős `Died` eseményére indítja a vereséget. Ugyanaz a kérés, ugyanaz a megoldás:

1. Az osztály: `public class GameFlow : MonoBehaviour, IPlayerBindable`.
2. A `_playerHealth` mezőt vedd ki a `[Header("Vereség")]` csoportból a `[Tooltip]` sorával együtt, és vedd fel lent, a többi privát mező mellé: `private Health _playerHealth;`.
3. Az `OnEnable` és az `OnDisable` metódust töröld. Helyettük:

```csharp
    public void Bind(GameObject player)
    {
        _playerHealth = player.GetComponent<Health>();
        _playerHealth.Died += PlayerHealth_Died;
    }
```

4. Az `OnDestroy` végére kerüljön oda a leiratkozás:

```csharp
    private void OnDestroy()
    {
        Time.timeScale = 1f;
        _playerMap.Enable();

        if (_playerHealth != null)
        {
            _playerHealth.Died -= PlayerHealth_Died;
        }
    }
```

### Beállítás és próba, még egy jelenetben

Mentsd a scripteket, és nézd meg a Console-t: ha hibát ír, valamelyik scriptben bent maradt egy hivatkozás a törölt mezőre.

1. Nyisd meg a `HUD` prefabot. A `StaffStrikeIcon`, a `FireboltIcon` és az `EmberBurstIcon` **Ability Index** mezője legyen sorban `0`, `1`, `2`. Lépj ki a prefabból.
2. A `Level01` jelenetben a `GameManager` objektumra: **Add Component > Player Binder**.
3. Play.

A HUD ugyanazt mutatja, mint eddig: fogy az élet, telik a mana, forog a várakozás az ikonokon, számol az érme. **Nem látszik semmi különbség, és ez a jó eredmény.** A viselkedés maradt, a tizennégy behúzott hivatkozás eltűnt; ez is refaktorálás, mint a 21.3. pontban.

> **Mi lett a régi kötésekkel?** A jelenet fájljában ott maradtak: a Unity nem törli azonnal annak a mezőnek az értékét, amelyet a script már nem ismer. Ártalmatlan maradék, a jelenet következő mentésekor vagy a prefabpéldány takarításakor tűnik el.

A `Level02` jelenetben most nincs `PlayerBinder`. Ha elindítod, a Console **hallgat**, a HUD viszont az alapértékein áll: teli csíkok, nulla érme, és semmi nem mozdul. Az ilyen néma hiba a legnehezebben észrevehető, ezért jegyezd meg, hogyan néz ki. Nem javítjuk ki: a `Level02` jelenetből az egész felület el fog tűnni.

Mentsd a jelenetet. Ez jó hely egy commitnak: a játék egy pályán működik, és a java most jön.

## 22.4 A `UI` jelenet

A Unity egyszerre több jelenetet is nyitva tud tartani, a szerkesztőben és a futó játékban is. Mindegyiknek saját gyökérobjektumai vannak, de közös a tér, a fizika és a kamera: a képernyőn egyetlen kép látszik belőlük. Ezt hívják **additív** betöltésnek: az új jelenet nem leváltja a régit, hanem **hozzáadódik**.

1. Legyen nyitva a `Level01`.
2. **File > New Scene** (**Ctrl+N**). A sablonok közül most az **Empty** kell: a felület jelenetében nem lesz kamera és fény, mert a pályának már van. Pipáld be a **Load additively** négyzetet, és **Create**.

<p class="figure"><img class="shot" src="img/ch22-new-scene.png" alt="A New Scene ablak: a bal oldali listában hét sablon (Lit 2D, Basic, Indoors, Outdoors, Empty, Basic 2D, Basic 3D), az Empty kijelölve; jobb oldalt a leírása: Just an empty scene, no Game Objects; bal alsó sarokban a bepipált Load additively, jobb oldalt a Create és a Cancel gomb" width="620"></p>

Az **Empty** sablon, és bal alul a **Load additively** négyzet

A Hierarchyben most két jelenet áll egymás alatt: a `Level01` és egy *Untitled* nevű, üres.

3. Jelöld ki a `Level01` három gyökérobjektumát (**Ctrl** lenyomva): `HUD`, `GameManager`, `EventSystem`. Húzd őket az *Untitled* jelenet fejlécére.
4. Kattints az új jelenet fejlécére jobb gombbal, **Save Scene As**, a helye az `Assets/_Project/Scenes` mappa, a neve `UI`. Mentsd a `Level01` jelenetet is (**Ctrl+S** mindkettőt menti).

<p class="figure"><img class="shot" src="img/ch22-hierarchy.png" alt="A Hierarchy ablak két jelenettel: a félkövér Level01 alatt a pálya objektumai a MainCamera objektumtól a Decor objektumig, a UI alatt a HUD, a GameManager és az EventSystem" width="400"></p>

Két nyitott jelenet: a pálya és a felület. Félkövér az aktív jelenet neve

Nézd meg a `GameManager` objektumot az új helyén: a **Pause Panel**, a **Game Over Panel** és a gombok mind be vannak kötve. A `HUD` gombjainak **On Click ()** sorai is a `GameManager` objektumra mutatnak. Ez az a tizenegy kötés, amely a felületen **belül** húzódik: együtt költöztek, tehát együtt maradtak.

> **Mi történt volna a tizennéggyel?** Ha a 22.3. pont előtt költöztetsz, a hősre mutató mezők a másik jelenetbe mutatnának. A Unity ilyenkor az Inspectorban ezt írná ki a mezőben: *Scene mismatch (cross scene references not supported)*. Mentéskor figyelmeztetne, a hivatkozást pedig kihagyná a fájlból: a jelenet újranyitása után a mező üres lenne. Ezért volt fontos a sorrend: előbb a szálakat vágtuk el, aztán költöztünk.

5. A `UI` jelenetet vedd fel a Scene Listbe (**File > Build Profiles**, **Scene List**, **Add Open Scenes**; 21.6. pont). A helye a lista végén van, a sorszáma `4`. Ezt a jelenetet nem sorszámmal, hanem névvel töltjük be, ezért mindegy, hányadik; a lényeg, hogy benne legyen.

<p class="figure"><img class="shot" src="img/ch22-scene-list.png" alt="A Build Profiles ablak Scene List része öt sorral: MainMenu 0, Level01 1, Level02 2, Victory 3, UI 4" width="560"></p>

A `UI` jelenet a lista végén

## 22.5 A pálya betölti a felületet

A szerkesztőben most mindkét jelenet nyitva van, és a játék működik. A kész játékban viszont valakinek be kell töltenie a felületet a pálya mellé. Ki legyen az? A főmenü tehetné, de akkor a szerkesztőben egy pályát közvetlenül elindítva nem volna HUD. Tegye a pálya, magától:

```csharp
using UnityEngine;
using UnityEngine.SceneManagement;

/// <summary>
/// A pálya mellé betölti a felület jelenetét (HUD, panelek, GameManager, EventSystem).
/// Minden pályán egy GameObjectre való (Level).
/// </summary>
public class UISceneLoader : MonoBehaviour
{
    [Tooltip("A felület jelenetének neve, pontosan úgy, ahogy a Scene Listben szerepel.")]
    [SerializeField] private string _uiScene = "UI";

    private void Awake()
    {
        // Ha a szerkesztőben a UI jelenet is nyitva van a pálya mellett, már nem kell betölteni.
        if (SceneManager.GetSceneByName(_uiScene).IsValid())
        {
            return;
        }

        SceneManager.LoadScene(_uiScene, LoadSceneMode.Additive);
    }

    // A Restart az aktív jelenetet tölti újra, és annak a pályának kell lennie. A szerkesztőben a UI jelenet is lehet az aktív.
    // Start, és nem Awake: ott a pálya még nincs teljesen betöltve, és betöltetlen jelenet nem lehet aktív.
    private void Start()
    {
        SceneManager.SetActiveScene(gameObject.scene);
    }
}
```

- **`LoadSceneMode.Additive`:** ez az egy szó a különbség. Az eddigi `LoadScene` hívások az előző jelenetet eldobták, ez a pálya mellé tölt.
- **`GetSceneByName(...).IsValid()`:** megkérdezi, van-e már ilyen nevű jelenet a betöltöttek között. A szerkesztőben gyakran nyitva tartod mindkettőt; ilyenkor a második betöltésből **két** HUD, két `GameManager` és két `EventSystem` lenne.
- **`SetActiveScene`:** a fejezet végén, az *Aktív jelenet* résznél kiderül, mire való.

Az `Awake` jó hely erre: a felület a pályával együtt áll össze. Lemértük: a pálya `Awake` metódusai után a `UI` jelenet objektumai jönnek, a `PlayerBinder` `Start` metódusa pedig már a kész hőst találja. HUD nélküli képkockát a játékos egyet sem lát.

1. Csukd be a `UI` jelenetet: a fejlécének jobb szélén a három pont, **Remove Scene**. (Csak a Hierarchyből kerül ki, a fájl megmarad.)
2. A `Level01` jelenetben jelöld ki a `Level` objektumot, **Add Component > UI Scene Loader**. Mentsd.

<p class="figure"><img class="shot" src="img/ch22-loader.png" alt="A Level objektum Inspectora: UI Scene Loader (Script), Ui Scene: UI" width="560"></p>

Pályánként ennyi maradt

3. Play. A Hierarchyben megjelenik a második jelenet:

<p class="figure"><img class="shot" src="img/ch22-hierarchy-play.png" alt="A Hierarchy ablak játék közben: Level01, UI (HUD, GameManager, EventSystem) és DontDestroyOnLoad" width="400"></p>

Játék közben: a pálya behívta a felületet. A harmadik fejléc, a `DontDestroyOnLoad` alatt a zene él (20.9. pont)

4. Állítsd le, és nyisd meg a `Level02` jelenetet. **Töröld** belőle a `HUD`, a `GameManager` és az `EventSystem` objektumot, a `Level` objektumra pedig tedd rá a **UI Scene Loader** componentet. Mentsd.

Ennyi. A második pálya huszonöt kötése helyett egy component áll, és a harmadik pályán sem kell majd több.

### Próba

| Mit csinálsz? | Mi történik? |
|---|---|
| Play a `Level01` jelenetből | a pálya indul, a HUD ott van, minden értéke él |
| **Esc**, *Restart* | a pálya és a felület is újratöltődik, a HUD az új hőst mutatja |
| átmész a kapun | a `Level02` HUD-ja az átvitt érméket, tölteteket mutatja |
| Play a `Level02` jelenetből | ugyanúgy van HUD |
| Play a `MainMenu` jelenetből, *Play* | a menüben nincs HUD, a pályán van |

### Aktív jelenet

Ha egyszerre két jelenet van betöltve, melyik „a” jelenet? A Unity egyet mindig **aktívnak** tart: a Hierarchyben ennek a neve félkövér. Az aktív jelenetbe kerülnek a futás közben létrehozott objektumok (a tűzgolyó, a leeső zsákmány), és ennek a világítása érvényes. Ezt az elsőként betöltött jelenet kapja, a kész játékban mindig a pálya, és additív betöltéskor sem változik.

Ettől működik változatlanul a *Restart*. A `GameFlow` a `SceneManager.GetActiveScene()` hívással kérdezi meg, melyik pályát kell újratölteni, és bár ő maga a `UI` jelenetben él, a válasz a **pálya**.

A szerkesztőben viszont, ha mindkét jelenet nyitva van, a `UI` is lehet az aktív (például ha azt nyitottad meg előbb). Ilyenkor a *Restart* a pálya helyett a felületet töltené újra, és eltűnne a pálya a hőssel és a kamerával együtt. Ezt előzi meg a `UISceneLoader` `Start` metódusa: a saját jelenetét, vagyis a pályát teszi aktívvá. Az `Awake` idejében ez még nem menne, mert ott a pálya betöltése nem fejeződött be.

> **A sima `LoadScene` mindent eldob.** Az additív betöltés csak hozzáad, a sima (`Single`) viszont **minden** betöltött jelenetet lecserél, a felületet is. Ezért nincs dolgunk az eltakarításával: a kapu, a *Restart* és a *Main Menu* változatlanul működik, az új pálya pedig a maga `UI Scene Loader` componentjével újra behívja a felületet. Az ár: pályaváltáskor a HUD is újraépül. Nálunk ez jó, mert így az új hőst kapja meg.

## 22.6 A táska új képességei

A panelnek három dolog kell, amit a 19. fejezet táskája még nem tud: felcserélni két rekeszt, szöveget mondani egy tárgyról, és elhasználni egy tárgyat a számgombok nélkül. Mind a három a **játék** része, nem a felületé, ezért nem a panelbe, hanem a saját helyére kerül.

**Csere.** Az `Inventory` scriptbe, a `RemoveAt` metódus után:

```csharp
    /// <summary>Kicseréli két rekesz tartalmát. Üres rekesszel is működik: ilyenkor a köteg átköltözik.</summary>
    public void Swap(int first, int second)
    {
        ItemStack temporary = _slots[first];
        _slots[first] = _slots[second];
        _slots[second] = temporary;
        OnChanged();
    }
```

Két változó tartalmát csak egy harmadikkal lehet felcserélni: az első értékadás után az eredeti érték már csak a `temporary` változóban él. Üres rekesszel is működik, mert a `null` is csak egy érték.

**Leírás.** Az `ItemData` scriptbe, a `_displayName` mező után:

```csharp
    [Tooltip("Egy-két mondat a tárgyról: a táskapanel mutatja a kijelölt rekesz mellett.")]
    [TextArea(2, 4)]
    [SerializeField] private string _description;
```

és a tulajdonságok közé:

```csharp
    public string Description => _description;
```

A `[TextArea(2, 4)]` többsoros szövegmezőt ad az Inspectorban (legalább kettő, legfeljebb négy sor magas); nélküle egyetlen sorba kellene írni.

Töltsd ki a négy adatlapot az `Assets/_Project/Items` mappában:

| Adatlap | **Description** |
|---|---|
| `HealthPotion` | `Sap of the old oak in a bottle. Restores health.` |
| `ManaPotion` | `Rainwater that remembers the stars. Restores mana.` |
| `IronKey` | `Heavy and rusty. Opens one locked gate.` |
| `RuneShard` | `It hums near the portal. Three of them wake it.` |

A szövegek a játék nyelvén, angolul vannak, és **nincs bennük szám**. Ha a leírás azt mondaná, hogy *restores 5 health*, a számot két helyen kellene karbantartani, és az első hangolásnál szétcsúsznának (6. feladat).

**Használat.** A `PlayerItems` eddig csak a számgombokra figyelt, és a `Use` metódusa privát volt. A panelnek ugyanez kell, egy különbséggel: tudnia kell, sikerült-e. A metódus publikus lesz, a neve a jegyzet szokása szerint `TryUse`, és `bool` értéket ad vissza (ahogy a `TryAdd` és a `TrySpend` mintájú metódusok):

```csharp
    /// <summary>
    /// Megpróbál elhasználni egy darabot a megadott rekeszből. Hamisat ad vissza, ha a rekesz üres, a tárgy nem használható el,
    /// vagy most semmit nem adna (teli az élet, teli a mana). A gyorssáv gombjai és a táskapanel is ezt hívja.
    /// </summary>
    public bool TryUse(int index)
    {
        ItemStack stack = _inventory.GetSlot(index);

        if (stack == null || stack.Item.Type != ItemType.Consumable)
        {
            return false;
        }

        ItemData item = stack.Item;

        // Mindkét hatást külön sorban próbáljuk meg: ha egy feltételbe írnánk őket a || jellel,
        // a rövidzár miatt a második akkor már nem futna le, amikor az első sikerült.
        bool healed = item.HealthRestored > 0 && _health.TryHeal(item.HealthRestored);
        bool restored = item.ManaRestored > 0 && _mana.TryRestore(item.ManaRestored);

        // Ha a tárgy semmit nem adott volna (teli az élet, teli a mana), nem fogy el.
        if (!healed && !restored)
        {
            return false;
        }

        _inventory.RemoveAt(index);

        if (_useSound != null)
        {
            _source.PlayOneShot(_useSound);
        }

        return true;
    }
```

Az `Update` metódusban a hívást írd át `TryUse(i);` alakra: ott az eredmény nem érdekes, ezért nem kezdünk vele semmit. A `_quickSlots` mező értékét is ki kell adni, mert a panel ebből tudja, hány rekeszre írjon számot:

```csharp
    /// <summary>Az első ennyi rekesz van a gyorssávon.</summary>
    public int QuickSlots => _quickSlots;
```

## 22.7 A panel

### Egy rekesz

A panelen nyolc egyforma rekesz lesz, és mind a nyolc ugyanazt tudja, mint a gyorssáv egy rekesze (kép és darabszám), csak **megnyomható**. A gyorssáv rekeszéből indulunk.

1. Nyisd meg a `HUD` prefabot. Az `ItemBar` alatt jelöld ki az `ItemSlot1` objektumot, másold le (**Ctrl+D**), a másolat neve legyen `InventorySlot`.
2. Húzd ki a másolatot az `Assets/_Project/Prefabs` mappába, aztán töröld a HUD-ból: ott csak futás közben lesz belőle.
3. Nyisd meg az `InventorySlot` prefabot, és állítsd be:

| Objektum | Beállítás |
|---|---|
| `InventorySlot` | **Width** és **Height** `120`; az **Image** színe fehér, a **Raycast Target** **bepipálva** |
| | **Add Component > UI (Canvas) > Button**; **Normal Color** `39405E` (A `235`), **Highlighted Color** `4A5278`, **Pressed Color** `2C3249`, **Selected Color** `B8741A` (a menügombok narancssárgájának sötétebb változata: ezen a fehér darabszám is olvasható) |
| `LiftedMark` | új **Image** (**UI (Canvas) > Image**), a gyerekek között a **legfelső**; *stretch / stretch*, mind a négy mező `8`; a színe `6FD3FF`, A `150`; **Raycast Target** nincs |
| `Key` | a szövege üres, **Font Size** `22` |
| `Count` | **Font Size** `28` |

- **Miért lett fehér az Image?** A gomb a színeit **rászorozza** a kép színére (15.8. pont). Ha a kép kékesszürke maradna, a narancssárga kijelölésből piszkosbarna lenne.
- **A Raycast Target** a gyorssávon szándékosan ki volt kapcsolva, hogy a HUD ne fogja el az egeret. Egy gombnak viszont éppen az kell.
- **A `LiftedMark`** azt fogja mutatni, melyik rekeszt emelte fel a játékos. A Hierarchyben legfelül áll, tehát a többi réteg rárajzolódik.

<p class="figure"><img class="shot" src="img/ch22-slot.png" alt="Bal oldalt az InventorySlot prefab Hierarchyje: LiftedMark, Icon, Key, Count; jobb oldalt az Inspectora: Image, Item Slot View, Button (a színek és az On Click listában InventorySlotButton.Click), Inventory Slot Button (Button, View, Number Label, Lifted Mark kitöltve)" width="747"></p>

A rekesz prefabja, a következő lépések után: a gomb a saját scriptjének szól

A rekesz scriptje, a neve `InventorySlotButton`:

```csharp
using TMPro;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

/// <summary>
/// A táskapanel egy rekesze: gomb, amely a tárgy képét és darabszámát is mutatja (ItemSlotView).
/// Az InventoryPanel hozza létre a prefabból, és megmondja neki, hányadik rekesz az övé.
/// A gomb csak szól a panelnek (kijelölték, megnyomták); hogy ilyenkor mi történjen, azt a panel tudja.
/// </summary>
public class InventorySlotButton : MonoBehaviour, ISelectHandler
{
    [Tooltip("A rekesz Button componente (ugyanezen az objektumon).")]
    [SerializeField] private Button _button;

    [Tooltip("A tárgy képét és darabszámát mutató component (ugyanezen az objektumon).")]
    [SerializeField] private ItemSlotView _view;

    [Tooltip("A gyorssáv gombjának száma a rekesz sarkában; a többi rekeszen üres marad.")]
    [SerializeField] private TMP_Text _numberLabel;

    [Tooltip("Akkor látszik, amikor a játékos ezt a rekeszt emelte fel.")]
    [SerializeField] private GameObject _liftedMark;

    private InventoryPanel _panel;
    private int _index;

    /// <summary>A panel hívja, rögtön a létrehozás után.</summary>
    public void Setup(InventoryPanel panel, int index, string number, GameObject player)
    {
        _panel = panel;
        _index = index;
        _numberLabel.text = number;
        _liftedMark.SetActive(false);
        _view.SetSlot(index);
        _view.Bind(player);
    }

    /// <summary>A kijelölést erre a rekeszre teszi.</summary>
    public void Select()
    {
        _button.Select();
    }

    public void ShowLifted(bool isLifted)
    {
        _liftedMark.SetActive(isLifted);
    }

    /// <summary>A prefabban a gomb On Click eseménye hívja.</summary>
    public void Click()
    {
        _panel.ClickSlot(_index);
    }

    // Az EventSystem hívja, amikor a kijelölés erre a gombra kerül (nyíllal, kontrollerrel vagy kattintással).
    public void OnSelect(BaseEventData eventData)
    {
        _panel.ShowSlot(_index);
    }
}
```

- **Nem dönt semmiről.** A gomb két dolgot tud: *rám került a kijelölés* és *megnyomtak*. Mindkettőt továbbadja a panelnek a saját sorszámával. Hogy ettől felemelődik-e valami, vagy letevődik, azt a panel tudja, mert csak ő látja mind a nyolcat.
- **`Setup`:** a rekeszek futás közben születnek, ezért nincs az Inspectorban behúzott hivatkozásuk a panelre. Aki létrehozza őket, az adja át, amire szükségük van. Ugyanaz a gondolat, mint a `Bind`.
- **`_view.SetSlot(index)`:** az `ItemSlotView` eddig az Inspectorból tudta, hányadik rekeszt mutatja; itt a sorszám is futás közben derül ki. Vedd fel az `ItemSlotView` scriptbe a metódust:

```csharp
    /// <summary>Megmondja, melyik rekeszt mutassa. A táskapanel hívja, amely a rekeszeit futás közben hozza létre.</summary>
    public void SetSlot(int slotIndex)
    {
        _slotIndex = slotIndex;
    }
```

- **`ISelectHandler` és `OnSelect`:** a felület saját interface-e. Az EventSystem megnézi a frissen kijelölt objektumot, és ha azon van `ISelectHandler`, meghívja az `OnSelect` metódusát. Mindegy, hogy a kijelölés nyíllal, kontrollerrel vagy kattintással jött.

A script az `InventoryPanel` típusra hivatkozik, amely még nem létezik, ezért a Console egyelőre hibát jelez (*The type or namespace name 'InventoryPanel' could not be found*). A rekesz a panelt hívja, a panel a rekeszeket: a kettő csak együtt fordul le. Amíg hiba van, új script nem tehető objektumra, ezért a következő két lépést akkor végezd el, amikor a panel scriptje is elkészült.

4. Tedd rá a scriptet az `InventorySlot` gyökerére, és kösd be: **Button** és **View** saját maga, **Number Label** a `Key`, **Lifted Mark** a `LiftedMark`.
5. A gomb **On Click ()** listájába egy sor: húzd be **magát** az `InventorySlot` objektumot, a függvény **InventorySlotButton > Click ()**. A prefabon belüli kötés a prefabban marad, minden példány megkapja.

### A panel objektumai

6. A `HUD` prefabban másold le a `PausePanel` objektumot, a másolat neve `InventoryPanel`; a gyerekeit töröld. Megmaradt a sötét, teljes képernyős háttér. A helye a Hierarchyben a lista vége.
7. Az `InventoryPanel` alá: **UI (Canvas) > Image**, a neve `Box`, középen (**Pos X** és **Pos Y** `0`), 1000 × 760, színe `1B1622`, A `235`.
8. A `Box` alá:

| Objektum | Pos X, Pos Y | Méret | Beállítás |
|---|---|---|---|
| `Title` (szöveg) | 0, 320 | 900 × 80 | `Inventory`, 56, félkövér, középre |
| `Slots` (**Create Empty**) | 0, 130 | 560 × 260 | lásd a 9. lépést |
| `ItemName` (szöveg) | 0, −50 | 900 × 50 | 36, félkövér, középre, színe `FFC857` |
| `Description` (szöveg) | 0, −115 | 800 × 70 | 26, középre, felülre igazítva |
| `UseButton` (`MenuButton` prefab) | −180, −225 | | a felirata `Use` |
| `CloseButton` (`MenuButton` prefab) | 180, −225 | | a felirata `Close` |
| `Hint` (szöveg) | 0, −320 | 940 × 40 | 22, középre, színe `CCD1E6`; a szövege lent |

A `Hint` szövege: `Press a slot to pick it up, then Use it or press another slot to swap. Slots 1-4 are the quick bar.`

9. A `Slots` objektumra: **Add Component > Layout > Grid Layout Group**.

| Mező | Érték | Mit jelent? |
|---|---|---|
| **Cell Size** | `120`, `120` | ekkora egy rekesz (a gyerek saját méretét felülírja) |
| **Spacing** | `20`, `20` | hézag vízszintesen és függőlegesen |
| **Child Alignment** | *Middle Center* | a rács a terület közepén áll |
| **Constraint** | *Fixed Column Count*, **Constraint Count** `4` | négy oszlop, a sorok száma adódik |

A **Grid Layout Group** a gyerekeit rácsba rendezi, magától, akárhány van belőlük. Eddig minden felületelemet te tettél a helyére; ezeknek nem lesz helyük, amíg a játék el nem indul, ezért kell valaki, aki futás közben elrendezi őket.

<p class="figure"><img class="shot" src="img/ch22-panel.png" alt="Bal oldalt a HUD prefab Hierarchyjének alja: InventoryPanel, alatta Box, abban Title, Slots, ItemName, Description, UseButton, CloseButton, Hint; jobb oldalt a Slots Inspectora: Grid Layout Group, Cell Size 120, 120, Spacing 20, 20, Child Alignment Middle Center, Constraint Fixed Column Count, 4" width="747"></p>

A panel objektumai és a rács. (A *TMP SubMeshUI* sorokat a TextMesh Pro teszi oda magától, nem kell velük foglalkozni)

### A script

A neve `InventoryPanel`, és az `InventoryPanel` objektumra való:

```csharp
using TMPro;
using UnityEngine;
using UnityEngine.UI;

/// <summary>
/// A táska panelje: annyi rekeszt épít, ahány rekeszes a hős táskája, mutatja a felemelt vagy a kijelölt tárgy nevét
/// és leírását, átrendezi a rekeszeket, és elhasználja a tárgyat. Azt, hogy mikor látszik, és hogy közben áll-e a játék,
/// nem ő dönti el: az a GameFlow dolga. A HUD InventoryPanel objektumára való.
/// </summary>
public class InventoryPanel : MonoBehaviour, IPlayerBindable
{
    // Ez a szám jelenti, hogy egyik rekesz sincs felemelve (érvényes sorszám nem lehet negatív).
    private const int NoSlot = -1;

    [Header("Rekeszek")]
    [Tooltip("Ez alá kerülnek a rekeszek (Grid Layout Group van rajta).")]
    [SerializeField] private Transform _slotParent;

    [Tooltip("Ebből a prefabból készül minden rekesz.")]
    [SerializeField] private InventorySlotButton _slotPrefab;

    [Header("Részletek")]
    [Tooltip("A kijelölt tárgy neve.")]
    [SerializeField] private TMP_Text _nameLabel;

    [Tooltip("A kijelölt tárgy leírása.")]
    [SerializeField] private TMP_Text _descriptionLabel;

    [Tooltip("A Use gomb; csak elhasználható tárgynál nyomható meg.")]
    [SerializeField] private Button _useButton;

    [Header("Hangok")]
    [Tooltip("A felület hangjait megszólaltató AudioSource (a HUD vásznon van).")]
    [SerializeField] private AudioSource _uiSource;

    [Tooltip("Rekesz felemelésekor és letételekor szól.")]
    [SerializeField] private AudioClip _moveSound;

    [Tooltip("Akkor szól, amikor a kijelölt tárgyat most nem lehet elhasználni.")]
    [SerializeField] private AudioClip _deniedSound;

    private Inventory _inventory;
    private PlayerItems _items;
    private InventorySlotButton[] _slots;
    private int _shownIndex;
    private int _liftedIndex = NoSlot;

    public void Bind(GameObject player)
    {
        _inventory = player.GetComponent<Inventory>();
        _items = player.GetComponent<PlayerItems>();
        _inventory.Changed += Inventory_Changed;
        CreateSlots(player);
    }

    private void OnDestroy()
    {
        if (_inventory != null)
        {
            _inventory.Changed -= Inventory_Changed;
        }
    }

    /// <summary>A GameFlow hívja, miután bekapcsolta a panelt: az első rekesz kapja a kijelölést.</summary>
    public void Open()
    {
        Lift(NoSlot);
        _slots[0].Select();
        ShowSlot(0);
    }

    /// <summary>A rekeszek hívják, amikor rájuk kerül a kijelölés: megmutatja a tárgy adatait.</summary>
    public void ShowSlot(int index)
    {
        _shownIndex = index;
        RefreshDetails();
    }

    /// <summary>
    /// A rekeszek hívják, amikor megnyomják őket. Az első megnyomás felemeli a rekesz tartalmát,
    /// a második (akár egy másik rekeszen) leteszi: a két rekesz tartalma helyet cserél.
    /// </summary>
    public void ClickSlot(int index)
    {
        if (_liftedIndex == NoSlot)
        {
            // Üres rekeszből nincs mit felemelni.
            if (_inventory.GetSlot(index) != null)
            {
                Lift(index);
                PlaySound(_moveSound);
            }

            return;
        }

        int from = _liftedIndex;
        Lift(NoSlot);
        PlaySound(_moveSound);
        _inventory.Swap(from, index);
    }

    /// <summary>A Use gomb hívja: elhasznál egy darabot a felemelt vagy a kijelölt rekeszből.</summary>
    public void Use()
    {
        _shownIndex = GetActiveIndex();
        Lift(NoSlot);

        if (!_items.TryUse(_shownIndex))
        {
            PlaySound(_deniedSound);
            return;
        }

        // Ha az utolsó darab fogyott el, a Use gomb kikapcsolt, és vele elveszett a kijelölés is:
        // visszaadjuk a rekesznek, különben a panelt billentyűzettel nem lehetne tovább kezelni.
        if (_inventory.GetSlot(_shownIndex) == null)
        {
            _slots[_shownIndex].Select();
        }
    }

    private void CreateSlots(GameObject player)
    {
        _slots = new InventorySlotButton[_inventory.Size];

        for (int i = 0; i < _slots.Length; i++)
        {
            string number = "";

            if (i < _items.QuickSlots)
            {
                number = (i + 1).ToString();
            }

            _slots[i] = Instantiate(_slotPrefab, _slotParent);
            _slots[i].Setup(this, i, number, player);
        }
    }

    // Megjegyzi, melyik rekesz van felemelve, és csak azon mutatja a jelet.
    private void Lift(int index)
    {
        _liftedIndex = index;

        for (int i = 0; i < _slots.Length; i++)
        {
            _slots[i].ShowLifted(i == _liftedIndex);
        }
    }

    // Amíg egy rekesz fel van emelve, a részletek és a Use gomb arra vonatkoznak, nem a kijelöltre.
    // Így billentyűzettel is el lehet jutni a tárgytól a Use gombig: útközben a kijelölés más rekeszeken is áthalad.
    private int GetActiveIndex()
    {
        if (_liftedIndex != NoSlot)
        {
            return _liftedIndex;
        }

        return _shownIndex;
    }

    private void Inventory_Changed()
    {
        RefreshDetails();
    }

    private void RefreshDetails()
    {
        ItemStack stack = _inventory.GetSlot(GetActiveIndex());

        if (stack == null)
        {
            _nameLabel.text = "Empty";
            _descriptionLabel.text = "";
            _useButton.interactable = false;
            return;
        }

        _nameLabel.text = stack.Item.DisplayName;
        _descriptionLabel.text = stack.Item.Description;
        _useButton.interactable = stack.Item.Type == ItemType.Consumable;
    }

    private void PlaySound(AudioClip clip)
    {
        if (_uiSource == null || clip == null)
        {
            return;
        }

        _uiSource.PlayOneShot(clip);
    }
}
```

A script hosszú, de négy külön dolog van benne:

**A rekeszek létrehozása.** A `Bind` (22.3. pont) megkapja a hőst, és annyi rekeszt készít, ahány a táskában van (`_inventory.Size`). Ha a táska egyszer tízrekeszes lesz, a panelhez nem kell nyúlni. Az `Instantiate(_slotPrefab, _slotParent)` második paramétere a szülő: az új rekesz a `Slots` gyereke lesz, és a rács rögtön helyet ad neki. Mivel a prefabmező típusa `InventorySlotButton`, az `Instantiate` is azt ad vissza, nem kell `GetComponent`.

**A kijelölt rekesz.** Amelyik rekeszre a kijelölés kerül, az szól (`ShowSlot`), a panel megjegyzi a sorszámát, és kiírja a tárgy nevét, leírását. A *Use* gomb csak akkor nyomható meg, ha a tárgy elhasználható (`interactable`): a kulcsot a kapu kéri, a szilánkot a portál.

**A csere.** Egyetlen gombbal, két megnyomással: az első **felemel**, a második **letesz**. Ehhez elég megjegyezni, melyik rekesz van felemelve.

- **`private const int NoSlot = -1;`:** érvényes sorszám 0-tól 7-ig terjed, tehát a `-1` jelentheti azt, hogy egyik sem. A `const` fordítási idejű állandó: nevet ad a számnak, és nem lehet megváltoztatni. A kódban így nem egy magyarázat nélküli `-1` áll, hanem az, hogy `NoSlot`.
- **A csere nem mozgat semmit a képernyőn.** A panel csak a táskát kéri meg (`_inventory.Swap`), az `Inventory` szól, hogy változott (`Changed`), és mindenki, aki a rekeszt mutatja, újrarajzolja magát: a panel rekeszei **és** a gyorssáv is. Ezt az eseményt a 19. fejezet óta ismered; most látszik, mennyit ér.

- **`GetActiveIndex`:** amíg egy rekesz fel van emelve, a név, a leírás és a *Use* gomb **arra** vonatkozik, nem a kijelöltre. Egérrel ez nem tűnne fel. Billentyűzettel viszont a felső sorból a *Use* gombig az alsó soron át vezet az út: ha ott üres rekesz van, a gomb közben kikapcsolna, és a bájitalt soha nem lehetne meginni. Így: **Enter** (felemelem), kétszer le, **Enter** (megiszom). A felületet mindig próbáld végig egér nélkül is, mert az ilyen hiba csak akkor derül ki.

**A használat.** A `Use` a felemelt vagy a kijelölt rekeszből fogyaszt, és ha nem sikerült (teli élet), a menü elutasító hangja szól. A végén álló `if` egy kellemetlen apróságot javít. Ha az **utolsó** darab fogyott el, a rekesz üres lett, a *Use* gomb kikapcsolt, és egy kikapcsolt gomb elveszíti a kijelölést. Innen nyíllal és kontrollerrel nem lehetne továbblépni (21.9. pont), ezért visszaadjuk a kijelölést a rekesznek.

A két script most már együtt lefordul: végezd el a 4. és az 5. lépést is.

10. Tedd rá a scriptet a panelre, és kösd be: **Slot Parent** a `Slots`, **Slot Prefab** az `InventorySlot` prefab, **Name Label** az `ItemName`, **Description Label** a `Description`, **Use Button** a `UseButton`, **Ui Source** a `HUD`, **Move Sound** `select_001`, **Denied Sound** `error_004`.
11. A `UseButton` **On Click ()** listájának első sorába húzd be az `InventoryPanel` objektumot, a függvény **InventoryPanel > Use ()**. (A második sor, a kattanás itt elmarad: a használatnak és a bezárásnak már van saját hangja.)
<p class="figure"><img class="shot" src="img/ch22-panel-inspector.png" alt="Az InventoryPanel Inspectora: Slot Parent: Slots, Slot Prefab: InventorySlot, Name Label: ItemName, Description Label: Description, Use Button: UseButton, Ui Source: HUD, Move Sound: select_001, Denied Sound: error_004" width="560"></p>

A panel mezői: egyik sem mutat a hősre

12. Lépj ki a prefabból.

## 22.8 A negyedik állapot

Nyitott táska mellett a játék áll, a hős nem mozog, a panel látszik. Ez a 21. fejezet táblázatának új sora:

| Állapot | Az idő | A hős irányítása | Ami látszik | Merre lehet tovább? |
|---|---|---|---|---|
| `Playing` | megy | van | a HUD | **Esc**: szünet; **Tab**: táska; a hős halála: vereség |
| `Paused` | áll | nincs | a szünetpanel | **Esc** vagy *Resume*: játék; *Restart*; *Main Menu* |
| `GameOver` | áll | nincs | a vereség panelje | *Retry*; *Main Menu* |
| `Inventory` | áll | nincs | a táskapanel | **Tab**, **Esc** vagy *Close*: játék |

Előbb gondold végig, mi történne a táblázat nélkül. Nyitott táska, a játékos **Esc** billentyűt nyom: ha a táskát egy másik script kezelné, a szünetpanel rákerülne a táskára, pontosan úgy, ahogy a 21.2. pontban a vereségre. Egy gazdánál ez a kérdés fel sem merül: a táblázat `Inventory` sora megmondja, hogy az **Esc** ilyenkor bezár.

### Az akció

1. Nyisd meg az akciókészletet (`Assets/Settings/InputSystem_Actions`), a `Player` action mapet, és vedd fel az `Inventory` akciót (**Action Type:** *Button*), három kötéssel:

| Kötés | Control scheme |
|---|---|
| `Tab [Keyboard]` | Keyboard&Mouse |
| `I [Keyboard]` | Keyboard&Mouse |
| `Select [Gamepad]` | Gamepad |

2. **Save Asset**.

<p class="figure"><img class="shot" src="img/ch22-input.png" alt="Az akciókészlet szerkesztője: a Player action map, az Actions oszlopban az Inventory kijelölve, alatta Tab [Keyboard], I [Keyboard], Select [Gamepad]; jobb oldalt Action Type: Button" width="747"></p>

Az `Inventory` akció három kötéssel

### A `GameFlow` kiegészítése

Az `enum` új értéket kap, **a végére**:

```csharp
public enum GameState
{
    Playing,
    Paused,
    GameOver,
    Inventory
}
```

> **Miért a végére?** Az `enum` értékei valójában számok (`Playing` = 0, `Paused` = 1 és így tovább), és ha egy ilyen értéket a Unity elment egy jelenetbe vagy prefabba, a **számot** menti. Ha az új nevet a közepére írnád, az utána állók száma eltolódna, és a régi mentések mást jelentenének. A `GameState` értékét most sehol nem mentjük, de a szokás jó: enumot a végén bővíts.

A mezők közé új csoport:

```csharp
    [Header("Táska")]
    [Tooltip("A táska panelje a HUD-on (az InventoryPanel objektum InventoryPanel componente).")]
    [SerializeField] private InventoryPanel _inventoryPanel;
```

A privát mezőkhöz `private InputAction _inventoryAction;`, az `Awake` végére pedig:

```csharp
        _inventoryAction = InputSystem.actions.FindAction("Inventory");
```

A `Start` kikapcsolja az új panelt is: `_inventoryPanel.gameObject.SetActive(false);`. Az `Update` és a `Resume` új változata:

```csharp
    private void Update()
    {
        if (_state == GameState.Playing)
        {
            // Szünet és vereség alatt a Time.deltaTime 0, de így a szándék is látszik: csak a játék ideje számít.
            GameSession.AddPlayTime(Time.deltaTime);
        }

        if (_pauseAction.WasPressedThisFrame())
        {
            if (_state == GameState.Playing)
            {
                SetState(GameState.Paused);
            }
            else
            {
                Resume();
            }
        }
        else if (_inventoryAction.WasPressedThisFrame())
        {
            if (_state == GameState.Playing && !_playerHealth.IsDead)
            {
                SetState(GameState.Inventory);
            }
            else if (_state == GameState.Inventory)
            {
                Resume();
            }
        }
    }

    /// <summary>
    /// Bezárja a nyitott panelt, és folytatja a játékot. A szünetpanel Resume és a táskapanel Close gombja hívja.
    /// Vereség után nem csinál semmit: onnan csak a vereségpanel gombjai visznek tovább.
    /// </summary>
    public void Resume()
    {
        if (_state == GameState.Paused || _state == GameState.Inventory)
        {
            SetState(GameState.Playing);
        }
    }
```

- **`else if`:** ha a két gombot ugyanabban a képkockában nyomják meg, csak az egyik számít.
- **`!_playerHealth.IsDead`:** a halál és a vereségpanel közötti egy másodpercben a játék még `Playing` állapotban van. Halott hős ne ihasson bájitalt.
- **A `Pause` ága `else` lett:** a `Resume` dönti el, mit lehet bezárni. A szünetet és a táskát igen, a vereséget nem.

A `SetState` új változata:

```csharp
    private void SetState(GameState state)
    {
        _state = state;

        _pausePanel.SetActive(_state == GameState.Paused);
        _gameOverPanel.SetActive(_state == GameState.GameOver);
        _inventoryPanel.gameObject.SetActive(_state == GameState.Inventory);

        if (_state == GameState.Playing)
        {
            Time.timeScale = 1f;
            _playerMap.Enable();
            PlaySound(_resumeSound);
        }
        else
        {
            // 0-s időskálánál a fizika és az animáció áll, a Time.deltaTime értéke 0.
            Time.timeScale = 0f;
            _playerMap.Disable();

            // A Pause és az Inventory akció is a Player csoport tagja: külön visszakapcsoljuk őket,
            // különben ugyanazzal a gombbal nem lehetne kilépni a panelből.
            _pauseAction.Enable();
            _inventoryAction.Enable();
        }

        if (_state == GameState.Paused)
        {
            _firstButton.Select();
            PlaySound(_pauseSound);
        }
        else if (_state == GameState.GameOver)
        {
            _gameOverFirstButton.Select();
        }
        else if (_state == GameState.Inventory)
        {
            _inventoryPanel.Open();
            PlaySound(_pauseSound);
        }
    }
```

A `Player` akciócsoport kikapcsolása az `Inventory` akciót is elviszi, ezért a `Pause` mellett ezt is vissza kell kapcsolni: különben a **Tab** kinyitná a táskát, de becsukni nem tudná.

### Bekötés

3. Nyisd meg a `UI` jelenetet. A `GameManager` **Inventory Panel** mezőjébe húzd be a `HUD/InventoryPanel` objektumot.
4. A `HUD/InventoryPanel/Box/CloseButton` **On Click ()** első sorába a `GameManager` objektumot, a függvény **GameFlow > Resume ()**.
5. Mentsd.

<p class="figure"><img class="shot" src="img/ch22-gamemanager.png" alt="A GameManager Inspectora: Game Flow a Szünet, Vereség, Táska, Jelenetek és Hangok csoporttal, az Inventory Panel mezőben InventoryPanel; alatta Player Binder" width="560"></p>

A `GameManager` a `UI` jelenetben: a hősre mutató mező eltűnt, a táskáé megjött

Két kötés, **egyszer**. A második pályához nem nyúltál, és ott is működik majd.

## 22.9 Próba

Indítsd a `Level01` jelenetet, szedj össze pár tárgyat, és nyomd meg a **Tab** billentyűt.

<p class="figure"><img class="shot" src="img/ch22-open.jpg" alt="A Game nézet nyitott táskával: Inventory cím, nyolc rekesz két sorban, a felső sorban életital, manaital, kulcs és rúnaszilánk, az első narancssárga; alatta Health Potion és a leírása, a Use és a Close gomb, legalul a súgó sora" width="747"></p>

A táska: az első négy rekesz a gyorssáv, a sorszámuk a sarokban

| Mit csinálsz? | Mi történik? |
|---|---|
| **Tab** vagy **I** | megáll a játék, megjelenik a panel, az első rekesz a kijelölt |
| nyilak | a kijelölés lépked, a név és a leírás követi |
| **Enter** egy rekeszen, aztán egy másikon | a két rekesz tartalma helyet cserél; a gyorssáv is követi |
| **Enter** egy bájitalon, le a *Use* gombig, **Enter**, sebzetten | nő az élet, fogy a darabszám |
| *Use* teli élettel | elutasító hang, nem fogy semmi |
| felemelt vagy kijelölt kulcs | a *Use* nem nyomható meg |
| **Tab**, **Esc** vagy *Close* | a játék megy tovább |
| **Esc** szünethez, aztán **Tab** | semmi: szünetben nem nyílik a táska |

<p class="figure"><img class="shot" src="img/ch22-lifted.jpg" alt="A Game nézet nyitott táskával: az első rekeszen világoskék jel (felemelve), a kijelölés a harmadik rekeszen, a kulcson áll; a név mégis Health Potion" width="747"></p>

Az ital fel van emelve (kék), a kijelölés a kulcson áll (narancssárga). A következő **Enter** helyet cserél velük

Aztán indítsd el a `Level02` jelenetet, és nyomd meg ott is a **Tab** billentyűt. Ezért dolgoztál.

## 22.10 A teljes kép és a commit

Hol él mostantól mi, és ki kinek szól?

| Jelenet | Ami benne van | Ki tölti be? |
|---|---|---|
| `MainMenu` | vászon, zene | a játék indulása; a *Main Menu* gombok |
| `Level01`, `Level02` | pálya, hős, ellenségek, kamera, zene, **UI Scene Loader** | a menü, a kapu, a *Restart* |
| `UI` | HUD, panelek, `GameManager` (`GameFlow`, `PlayerBinder`), `EventSystem` | a pálya **UI Scene Loader** componentje, maga mellé |
| `Victory` | vászon, zene | a második pálya kapuja |

| Ki szól? | Mivel? | Kinek? | Mi történik? |
|---|---|---|---|
| `UISceneLoader` (a pályán) | `LoadScene(…, Additive)` | a Unity | a `UI` jelenet a pálya mellé töltődik |
| `PlayerBinder` | `Bind(player)` | minden `IPlayerBindable` a `UI` jelenetben | mindenki megkapja a hőst, és feliratkozik az eseményeire |
| a játékos (**Tab**, **I**) | `Inventory` akció | `GameFlow` | a játék `Inventory` állapotba kerül, és vissza |
| az EventSystem | `OnSelect` | `InventorySlotButton`, ő pedig az `InventoryPanel` panelnek | a kijelölt tárgy neve és leírása |
| a rekesz gombja | **On Click ()** | `InventorySlotButton`, ő az `InventoryPanel` panelnek, az pedig az `Inventory` scriptnek (`Swap`) | felemelés, csere |
| a *Use* gomb | **On Click ()** | `InventoryPanel`, ő pedig a hős `PlayerItems` scriptjének (`TryUse`) | a tárgy hat, a darabszám fogy |
| `Inventory` | `Changed` | a gyorssáv **és** a panel rekeszei | mindenki újrarajzolja magát |

A pálya semmit nem tud a felületről, csak annyit, hogy van egy `UI` nevű jelenet. A játék scriptjei (`Health`, `Inventory`, `Wallet`) pedig továbbra sem tudják, hogy van képernyő.

**A prefabok.** Új az `InventorySlot`; a `HUD` az `InventoryPanel` ággal bővült. A `GameManager` továbbra sem prefab: egyetlen példánya van, a `UI` jelenetben.

**A CREDITS.md** nem változott.

Nézz a Console-ra (nincs benne hiba és figyelmeztetés), mentsd a jeleneteket, és commitolj:

```
git add .
git commit -m "Chapter 22: shared UI scene, inventory panel"
git push
```

A kész scriptek megnézhetők a mintaprojektben a `v0.22` címkén. Újak: [`IPlayerBindable.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/IPlayerBindable.cs), [`PlayerBinder.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/PlayerBinder.cs), [`UISceneLoader.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/UISceneLoader.cs), [`InventoryPanel.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/InventoryPanel.cs) és [`InventorySlotButton.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/InventorySlotButton.cs). Módosultak: [`GameFlow.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/GameFlow.cs), [`HealthBar.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/HealthBar.cs), [`DamageFlash.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/DamageFlash.cs), [`ManaBar.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/ManaBar.cs), [`EmberPips.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/EmberPips.cs), [`ShardPips.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/ShardPips.cs), [`CoinCounter.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/CoinCounter.cs), [`ItemSlotView.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/ItemSlotView.cs), [`AbilityIcon.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/AbilityIcon.cs), [`Inventory.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/Inventory.cs), [`ItemData.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/ItemData.cs) és [`PlayerItems.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.22/Assets/_Project/Scripts/PlayerItems.cs).

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti állapotot.

1. **Harmadik pálya öt perc alatt.** Másold le a `Level02` jelenetet (`Level03`), vedd fel a Scene Listbe, és indítsd el. Hány dolgot kellett bekötni, hogy legyen HUD, szünet, vereségpanel és táska? Mennyi lett volna a fejezet előtt?
2. **Elrontott név.** A `Level01` **UI Scene Loader** componentjén írd át a nevet `Ui` értékre. Mi történik, és mit ír a Console? A Unity megkülönbözteti a kis- és nagybetűt? Nézd meg `UI2` névvel is.
3. **Hős nélkül.** Állítsd a `Player` objektum **Tag** mezőjét *Untagged* értékre. Mi látszik a HUD-ból, és mi a Console-ban? Mi volna másképp, ha a `PlayerBinder` elején nem lenne ott a vizsgálat?
4. **Kétszeres felület.** Vedd ki a `UISceneLoader` scriptből az `if` blokkot, nyisd meg egymás mellett a `Level01` és a `UI` jelenetet, és indítsd el. Keresd meg a Hierarchyben, miből lett kettő. Miért nem veszed észre a hibát, amíg nem nézed a Console-t vagy a Hierarchyt?
5. **Rendezés.** Tegyél a panelre egy *Sort* gombot, amely a rekeszeket sorba rakja: előbb a bájitalok, aztán a kulcsok, végül a küldetéstárgyak, az üres rekeszek a végén. A művelet az `Inventory` dolga, nem a panelé: miért? (Segítség: az `ItemType` értékei számok, összehasonlíthatók.)
6. **Szám a leírásban.** Írd ki a bájitalok leírása mellé, mennyit gyógyítanak (`+5 HP`). A számot az adatlapról vedd (`HealthRestored`, `ManaRestored`), ne a szövegből. Hová kerüljön a szövegrész összeállítása: a panelbe vagy az `ItemData` osztályba?
7. **Egymásra rakás.** Ha a felemelt köteget **ugyanolyan** tárgyra teszed, a csere semmit nem ér. Érd el, hogy ilyenkor a két köteg összeadódjon, amíg a **Max Stack** engedi, és a maradék az eredeti helyén maradjon. (Segítség: a `TryAdd` már csinál hasonlót.)
8. **Eldobás.** Készíts *Drop* gombot: a kijelölt rekeszből egy darab a hős elé kerül a pályára. Honnan tudja a játék, melyik prefabot kell letenni? (Az `ItemData` most nem tudja.) Melyik jelenetbe kerül az új objektum, a pályáéba vagy a felületébe, és miért jó ez így?
9. **Gyorsgombok a panelen.** A terv szerint a táska nyitott állapotában a D-pad a tárgyaké. Most a D-pad a rekeszek között lépked, és ez a nyolc rekesznél jobb megoldás. Érvelj mellette vagy ellene: mit nyerne és mit veszítene a játékos, ha a négy irány négy tárgyat használna?
10. **Nehezebb: felület pályaváltás nélkül.** Most pályaváltáskor a felület is újraépül. Megoldható volna az is, hogy a `UI` jelenet végig bent marad, és csak a pálya cserélődik alatta. Írd le lépésenként, mi kellene hozzá: melyik hívás töltené be és melyik dobná el a pályát (`LoadSceneAsync`, `UnloadSceneAsync`), melyik jelenet legyen az aktív, és mikor hívja a `PlayerBinder` a `Bind` metódust. Mit nyernél vele, és melyik mai kódsorunk romlana el?

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | Az `Assets/_Project/Scenes` mappában van `UI` jelenet; a gyökerében pontosan három objektum áll: `HUD`, `GameManager`, `EventSystem`. |
| ☐ | A `UI` jelenetben nincs kamera és nincs fény. |
| ☐ | A `Level01` és a `Level02` jelenetben nincs `HUD`, `GameManager` és `EventSystem`; mindkettőben a `Level` objektumon ott a **UI Scene Loader**. |
| ☐ | A Scene List öt sora: `MainMenu` (0), `Level01` (1), `Level02` (2), `Victory` (3), `UI` (4). |
| ☐ | A `GameManager` objektumon **Game Flow** és **Player Binder** is van. |
| ☐ | A nyolc HUD-script és a `GameFlow` megvalósítja az `IPlayerBindable` interface-t, és egyiknek sincs a hősre mutató mezője az Inspectorban. |
| ☐ | A képességsáv három ikonjának **Ability Index** mezője `0`, `1`, `2`. |
| ☐ | A goblinok feje fölött a goblin élete látszik, nem a hősé. |
| ☐ | Play a `Level01`, a `Level02` és a `MainMenu` jelenetből is: a pályákon van HUD, és a hőst mutatja. |
| ☐ | A `Player` action mapben van `Inventory` akció, három kötéssel. |
| ☐ | **Tab** kinyitja a táskát, és ugyanaz a gomb be is csukja; az **Esc** szintén bezárja, és nem nyit szünetet. |
| ☐ | A nyilak bejárják a nyolc rekeszt és a két gombot; a név és a leírás követi a kijelölést. |
| ☐ | Két rekesz cseréje után a gyorssáv is a cserélt tárgyakat mutatja. |
| ☐ | Az utolsó bájital elhasználása után a nyilak tovább működnek. |
| ☐ | El tudod mondani, miért nem lehet a HUD-ra behúzni a hőst, ha külön jelenetben vannak. |
| ☐ | A Console üres: nincs benne hiba és figyelmeztetés. |
| ☐ | A fejezet állapota commitolva van, minden jelenet mentve. |

## Ha valami nem megy

| Tünet | Valószínű ok | Megoldás |
|---|---|---|
| A HUD látszik, de semmi nem mozog rajta | a `GameManager` objektumon nincs **Player Binder** | **Add Component > Player Binder** |
| *A PlayerBinder nem talál Player címkéjű GameObjectet* | a `Player` objektum **Tag** mezője nem *Player* | Inspector, a név alatt: **Tag:** *Player* |
| A goblinok feje fölött a hős élete látszik | a `HealthBar` `Bind` metódusából hiányzik az első `if` | 22.3. pont |
| `IndexOutOfRangeException` az `AbilityIcon` `Bind` metódusában | az **Ability Index** nagyobb, mint ahány képesség van | `0`, `1`, `2` |
| A képességikonok nem a saját képességüket mutatják | felcserélt **Ability Index**, vagy a `Player` prefabban átrendezted a képességeket | a sorrend a `Player` gyerekeinek sorrendje |
| A pályán nincs HUD, és a Console üres | a `Level` objektumon nincs **UI Scene Loader** | 22.5. pont |
| *Scene 'UI' couldn't be loaded because it has not been added to the active build profile...* | a `UI` jelenet nincs a Scene Listben; a pálya ilyenkor HUD nélkül játszható | 22.4. pont, 5. lépés |
| **Tab** megnyomására `NullReferenceException` a `GameFlow` scriptben, és a HUD az alapértékeket mutatja | a `GameFlow` nem kapta meg a hőst: nincs **Player Binder**, vagy a hős címkéje nem *Player* | 22.3. pont |
| *There are 2 event systems in the scene* | a pályán bent maradt az `EventSystem` objektum | 22.5. pont, 4. lépés |
| *There are 2 audio listeners in the scene*, *More than one global light on layer Default...*, és a kép nem követi a hőst | a `UI` jelenet nem az **Empty** sablonból készült: benne van egy második kamera és egy második fény | töröld őket a `UI` jelenetből |
| *Restart* után eltűnik a pálya, a hős és a kamera | a `UISceneLoader` scriptből hiányzik a `Start` metódus, és a szerkesztőben a `UI` az aktív jelenet | 22.5. pont |
| A *Use* gombot egérrel meg lehet nyomni, nyilakkal nem lehet eljutni hozzá | a `RefreshDetails` vagy a `Use` nem a `GetActiveIndex` értékét használja | 22.7. pont |
| Indulás után folyamatosan `NullReferenceException` a `GameFlow` `Update` metódusában, az `_inventoryAction` sorában | a `FindAction` nem talált ilyen akciót: az `Inventory` akció nincs elmentve (**Save Asset**), vagy a neve nem pontosan ez | 22.8. pont |
| A **Tab** kinyitja a táskát, de becsukni nem tudja | a `SetState` metódusból hiányzik az `_inventoryAction.Enable();` sor | 22.8. pont |
| A táska nyitva van, és üres: nincsenek rekeszek | az `InventoryPanel` **Slot Parent** vagy **Slot Prefab** mezője üres | 22.7. pont, 10. lépés |
| A rekeszek egymáson állnak a panel közepén | a `Slots` objektumról hiányzik a **Grid Layout Group** | 22.7. pont, 9. lépés |
| A rekeszre kattintva nem történik semmi, az **Enter** viszont működik | az `InventorySlot` képén a **Raycast Target** nincs bepipálva | 22.7. pont, 3. lépés |
| Minden rekesz ugyanazt a tárgyat mutatja | a `Setup` metódusból hiányzik a `_view.SetSlot(index);` sor | 22.7. pont |
| A kijelölt rekesz majdnem fekete, alig látszik | az `InventorySlot` képének színe nem fehér | 22.7. pont, 3. lépés |
| A leírás helye üres | az adatlap **Description** mezője nincs kitöltve | 22.6. pont |
| Az utolsó bájital után a nyilak nem működnek | a `Use` metódus végéről hiányzik a kijelölés visszaadása | 22.7. pont |

**Állapot a fejezet végén:** a projekt ebben az állapotban: [Unity2DCinderwood2026, `v0.22` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.22).

---

# 23. fejezet: Beállítások

Minden játékosnak más a hangszórója, más a billentyűzete és más a keze. Van, aki zene nélkül játszik, van, akinek a szóköz rossz helyen van, és van, aki ablakban futtatná a játékot, mert közben üzenetet vár. Ebben a fejezetben a játékos kap néhány kapcsolót, amellyel a játékot magához igazíthatja. Közben először fordul elő, hogy valami **túléli a játék bezárását**: a beállításoknak holnap is úgy kell állniuk, ahogy ma hagyták őket.

**Új fogalmak:** beállítások (options), `PlayerPrefs`, kulcs és érték, kitett paraméter (exposed parameter), decibel és logaritmus, `Mathf.Log10`, **Slider**, **Toggle**, dinamikus eseményparaméter (dynamic argument), `SetValueWithoutNotify`, **Vertical Layout Group**, billentyűk átkötése (rebinding), kötés felülírása (binding override), JSON, `Dispose`, `Screen.fullScreen`.

**Kiindulóállapot:** a mintaprojekt az előző fejezet végén: [Unity2DCinderwood2026, `v0.22` címke](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/tree/v0.22). Ha ennél a fejezetnél csatlakozol, ebből az állapotból indulj (az előszó leírja, hogyan nyitod meg):

```
git clone --branch v0.22 https://github.com/JuhaszZoltan/Unity2DCinderwood2026.git
```

## 23.1 Mit kér a terv?

A terv (GDD) 9.2. pontja az *Options* képernyőről ennyit mond: *Music volume, Sound volume, Screen shake on/off, Fullscreen*. Nézzük meg egyenként:

| Beállítás | Ebben a fejezetben |
|---|---|
| zene hangereje, effektek hangereje | elkészül; a 16. fejezet keverője pont ezért készült két csoporttal |
| teljes képernyő | elkészül, de csak a kész játékban látszik, a szerkesztőben nem |
| képernyőrázkódás ki és be | kimarad: a játékban még nincs rázkódás, és ami nincs, azt nem kell kikapcsolni |
| **billentyűk átkötése** | a tervben nem szerepel, mi hozzávesszük |

Az utolsó sor döntés. A terv nem kéri, mégis érdemes: aki bal kézzel egerezik, más billentyűzetkiosztást használ, vagy nem ér el kényelmesen egy gombot, annak ez nem kényelmi kérdés, hanem az, hogy tud-e játszani. A nagy játékokban ma ez az alap. A Unity bemeneti rendszere pedig a munka nehezét elvégzi helyettünk.

Az *Options* képernyő két helyről nyílik: a főmenüből és a szünetből. Ugyanaz a panel kell mindkettőbe, ezért **prefab** lesz.

| Lépés | Mi készül? | Új kód? |
|---|---|---|
| 23.2 | hol lakik egy beállítás? | egy statikus osztály |
| 23.3 | a keverő új potméterei | egy rövid script |
| 23.4 | egy hangerősor csúszkával | egy rövid script |
| 23.5 | a panel | egy script |
| 23.6 | billentyűk átkötése | egy script |
| 23.7 | a panel két gazdája: a főmenü és a szünet | két script kiegészítve |
| 23.8 | próba | nincs |

## 23.2 Hol lakik egy beállítás?

A 20. fejezetben adatokat vittünk át egyik pályáról a másikra, és a `GameSession` statikus osztály lett a helyük. Az a memóriában él: a játék bezárásakor eltűnik. A hangerőnek ez kevés.

A Unity beépített megoldása a `PlayerPrefs` (*player preferences*, a játékos beállításai). Kulcs és érték párokat ír a gépre: a kulcs szöveg, az érték `float`, `int` vagy `string`.

| | `GameSession` (20. fejezet) | `PlayerPrefs` | mentett játék (később) |
|---|---|---|---|
| Meddig él? | a játék bezárásáig | amíg a játékos le nem törli | amíg a játékos le nem törli |
| Hol van? | a memóriában | a géphez és a felhasználóhoz kötve (Windowson a rendszerleíró adatbázisban) | saját fájlban |
| Mire való? | egy végigjátszás adatai | néhány egyszerű beállítás | összetett adat: hol tart a játékos, mi van nála |

A beállításokat több script is kezelni fogja: a csúszka írja, a játék indulásakor valaki visszatölti, a billentyűk külön szabály szerint mentődnek. Legyen egyetlen hely, amely tudja, hogyan kell. Új script, a neve `GameSettings`:

```csharp
using UnityEngine;
using UnityEngine.Audio;
using UnityEngine.InputSystem;

/// <summary>
/// A játékos beállításai: elmenti őket a gépre (PlayerPrefs), és érvényre juttatja a játékban.
/// Nem tárol semmit: az érték mindig a PlayerPrefs-ben van, ezért nem számít, melyik jelenetből kérdezik.
/// </summary>
public static class GameSettings
{
    /// <summary>A keverő (MainMixer) kitett paramétere, és egyben a mentés kulcsa.</summary>
    public const string MusicVolume = "MusicVolume";

    /// <summary>A keverő (MainMixer) kitett paramétere, és egyben a mentés kulcsa.</summary>
    public const string SoundVolume = "SoundVolume";

    private const string BindingsKey = "Bindings";

    // Ennél halkabbra nem megy a keverő: a 0.0001 éppen -80 dB.
    private const float SilentVolume = 0.0001f;

    /// <summary>Az elmentett hangerő 0 és 1 között. Ha még nincs mentve, 1: a játék úgy szól, ahogy megkeverted.</summary>
    public static float GetVolume(string parameter)
    {
        return PlayerPrefs.GetFloat(parameter, 1f);
    }

    /// <summary>Elmenti a hangerőt, és rögtön be is állítja.</summary>
    public static void SetVolume(AudioMixer mixer, string parameter, float volume)
    {
        PlayerPrefs.SetFloat(parameter, volume);
        ApplyVolume(mixer, parameter);
    }

    /// <summary>Az elmentett hangerőt beállítja a keverőn.</summary>
    public static void ApplyVolume(AudioMixer mixer, string parameter)
    {
        // A keverő decibelben mér, a csúszka 0 és 1 között. A fül is szorzatokban hall: a fele hangerő -6 dB, a tizede -20 dB.
        // A 0 logaritmusa mínusz végtelen volna, ezért alulról korlátozzuk.
        float volume = Mathf.Max(GetVolume(parameter), SilentVolume);
        mixer.SetFloat(parameter, Mathf.Log10(volume) * 20f);
    }

    /// <summary>Elmenti az átkötött gombokat.</summary>
    public static void SaveBindings()
    {
        PlayerPrefs.SetString(BindingsKey, InputSystem.actions.SaveBindingOverridesAsJson());
    }

    /// <summary>Visszatölti az átkötött gombokat. Ha nincs mentés, az eredeti kötések maradnak.</summary>
    public static void LoadBindings()
    {
        InputSystem.actions.LoadBindingOverridesFromJson(PlayerPrefs.GetString(BindingsKey, ""));
    }

    /// <summary>Minden gombot az eredetire állít.</summary>
    public static void ResetBindings()
    {
        InputSystem.actions.RemoveAllBindingOverrides();
        PlayerPrefs.DeleteKey(BindingsKey);
    }
}
```

- **`static class`, de nem tárol semmit.** Ez a különbség a `GameSession` osztályhoz képest: itt nincs statikus mező, csak állandók és metódusok. Az érték mindig a `PlayerPrefs`-ben van. Ami nem tárol, az nem is felejtődhet ott két Play között, ezért itt nem kell `[AutoStaticsCleanup]` (20.8. pont).
- **`PlayerPrefs.GetFloat(parameter, 1f)`:** a második paraméter az az érték, amelyet akkor kapunk, ha ilyen kulcs még nincs. Az első indításkor ez történik.
- **`const` a kulcsoknak:** a kulcs szöveg, és egy elírt szövegre senki nem figyelmeztet: a `GetFloat("MusicVolum", 1f)` szó nélkül `1`-et ad, örökké. Ha a kulcs egyetlen helyen van leírva, nem lehet elírni.
- Az `ApplyVolume` és a három billentyűs metódus a 23.3. és a 23.6. pontban kap magyarázatot.

> **Mire nem való a `PlayerPrefs`?** Játékállásra nem (nincs benne szerkezet, és nem lehet átmásolni egy másik gépre), titokra pedig végképp nem: bárki megnyithatja és átírhatja. A hangerőnél egyik sem baj.

## 23.3 A keverő új potméterei

### Az én hangerőm és a játékosé

A 16. fejezetben a `Music` csoportot -12 dB-re állítottad, mert a zene háttér. Ha a játékos csúszkája ugyanezt a számot írná át, a te munkád elveszne: a csúszka teteje 0 dB lenne, és a zene négyszer akkora jellel szólna, mint ahogy megkeverted.

A megoldás a hangmérnököké: két potméter egymás után. Az egyik a **tiéd**, azzal állítod be az arányokat. A másik a **játékosé**, és az egészet halkítja.

1. Nyisd meg a `MainMixer` keverőt. A **Groups** listában jelöld ki a `Master` sort, **+**, az új csoport neve `MusicVolume`. Megint a `Master`, **+**, a neve `SoundVolume`.
2. Húzd a `Music` sort a `MusicVolume` sorára, az `Sfx` sort a `SoundVolume` sorára. A két régi csoport a két új gyereke lett.

```
Master
├── MusicVolume        a játékos potmétere, 0 dB
│   └── Music          a te arányod, -12 dB
└── SoundVolume        a játékos potmétere, 0 dB
    └── Sfx            a te arányod, 0 dB
```

A hang most három állomáson megy át: `Music` (-12 dB, a te arányod), `MusicVolume` (a játékosé), `Master`. A hangforrások **Output** mezője a régi csoportokra mutat, azokhoz nem kell nyúlni.

### Kitett paraméter

A keverő értékeit kódból alapból nem lehet elérni. Azt, amelyiket igen, külön ki kell **tenni** (expose), és nevet adni neki.

1. A **Groups** listában jelöld ki a `MusicVolume` csoportot. Az Inspectorban az **Attenuation** blokk **Volume** sorának **feliratán** jobb gomb, és az *Expose … to script* sor. A felirat mellett egy kis nyíl jelenik meg: ez a paraméter mostantól kívülről is elérhető.
2. Ugyanez a `SoundVolume` csoporton. A `Music` és az `Sfx` csoporthoz ne nyúlj: azok a tieid.
3. A két paraméter gépies nevet kapott. Az Audio Mixer ablak jobb felső sarkában az **Exposed Parameters (2)** feliratra kattintva megjelenik a listájuk; nevezd át őket (jobb gomb a soron): `MusicVolume` és `SoundVolume`. Ezeket a neveket írja a `GameSettings`.

<p class="figure"><img class="shot" src="img/ch23-mixer.png" alt="Az Audio Mixer ablak: a Groups listában Master, alatta MusicVolume és SoundVolume, azok alatt Music és Sfx; öt csatorna, a Music mínusz 12 decibelen, a többi nullán; jobb fölül Exposed Parameters (2)" width="747"></p>

Balra a **Groups** lista: a játékos két potmétere a `Master` és a régi csoportok között áll. A `Music` csatornája -12 dB-en maradt, a `MusicVolume` 0 dB-en van. Jobb fölül az **Exposed Parameters (2)** lista.

<p class="figure"><img class="shot" src="img/ch23-expose.png" alt="A MusicVolume csoport az Inspectorban: az Attenuation blokk Volume sora mellett kis nyíl jelzi, hogy a paraméter ki van téve" width="400"></p>

A **Volume** felirata melletti nyíl mutatja, hogy a paraméter ki van téve.

Ettől kezdve a `_mixer.SetFloat("MusicVolume", érték)` hívás ezt a potmétert állítja.

### Csúszkából decibel

A csúszka 0 és 1 között mozog, a keverő decibelben mér. A kettő között **logaritmus** van:

```csharp
        mixer.SetFloat(parameter, Mathf.Log10(volume) * 20f);
```

| Csúszka | `Log10` | dB | Hogyan szól? |
|---|---|---|---|
| `1` | `0` | `0` | ahogy megkeverted |
| `0,5` | `-0,3` | `-6` | fele akkora jel |
| `0,1` | `-1` | `-20` | tizede |
| `0,0001` | `-4` | `-80` | csend |

Miért nem elég egyszerűen -80 és 0 között húzni a csúszkát? Mert a fül nem a különbségeket hallja, hanem az **arányokat** (16.4. pont). Egyenletes decibelskálán a csúszka alsó háromnegyedében szinte semmi nem hallatszana, a felső negyedében pedig minden történne. A 0 logaritmusa mínusz végtelen, ezért a `Mathf.Max` alulról megfogja: 0,0001 alá nem engedi.

### Aki induláskor beállítja

A mentett érték magától nem jut el a keverőhöz. Kell egy component, amely induláskor beállítja. A neve `SettingsLoader`:

```csharp
using UnityEngine;
using UnityEngine.Audio;

/// <summary>
/// Induláskor érvényre juttatja az elmentett beállításokat: a hangerőket és az átkötött gombokat.
/// Minden olyan jelenetbe kell egy, amellyel a játék indulhat: a főmenübe (MenuCanvas) és a felület jelenetébe (GameManager).
/// </summary>
public class SettingsLoader : MonoBehaviour
{
    [Tooltip("A játék hangkeverője (MainMixer).")]
    [SerializeField] private AudioMixer _mixer;

    // Start, és nem Awake vagy OnEnable: a Unity leírása szerint a keverő SetFloat metódusa azokban még nem megbízható.
    private void Start()
    {
        GameSettings.ApplyVolume(_mixer, GameSettings.MusicVolume);
        GameSettings.ApplyVolume(_mixer, GameSettings.SoundVolume);
        GameSettings.LoadBindings();
    }
}
```

A `Start` itt nem szokás, hanem szabály. A Unity leírása kimondja, hogy a `SetFloat` metódust nem szabad `Awake` vagy `OnEnable` idején hívni. Kipróbáltuk, mi történik, ha mégis: a hívás után a keverő valóban -6 dB-t mutat, de az első képkockára visszaugrik 0-ra, hibaüzenet nélkül. A játékos azt hallaná, hogy a játék nem jegyzi meg a beállítását. A `Start` már biztonságos.

Két jelenetbe kell, mert a játék kétféleképpen indulhat:

1. `MainMenu` jelenet, `MenuCanvas` objektum: **Add Component > Settings Loader**, a **Mixer** mezőbe a `MainMixer`.
2. `UI` jelenet, `GameManager` objektum: ugyanez. Így akkor is a mentett hangerővel szól a játék, amikor a szerkesztőben egyenesen egy pályát indítasz.

## 23.4 Egy sor: a hangerőcsúszka

A panelen több sor lesz, egymás alatt. Kezdjük eggyel. Az *Options* panelt a `HUD` prefabban építjük meg, aztán önálló prefabbá tesszük.

1. Nyisd meg a `HUD` prefabot, másold le az `InventoryPanel` objektumot, a másolat neve `OptionsPanel`. A gyökeréről vedd le az **Inventory Panel** componentet, a `Box` gyerekei közül csak a `Title` maradjon meg. A felirata `Options`, a **Pos Y** `390`. A `Box` mérete 1000 × 900.
2. A `Box` alá **Create Empty**, a neve `MusicRow`, **Pos X** `0`, **Pos Y** `300`, 700 × 56. A gyerekei:

| Objektum | Mi? | Beállítás |
|---|---|---|
| `Label` | szöveg | balra igazítva, 28, `Music` |
| `Slider` | **UI (Canvas) > Slider** | 360 × 24; **Min Value** `0`, **Max Value** `1`; a **Fill Area/Fill** színe `FFC857`, a **Selected Color** narancssárga |
| `Value` | szöveg | jobbra igazítva, 28, `100%` |

A **Slider** három részből áll: a háttér, a kitöltés (**Fill**) és a fogantyú (**Handle**). A **Value** mezőjét húzza a játékos; amikor változik, az **On Value Changed** esemény szól.

3. Új script, a neve `VolumeSlider`:

```csharp
using TMPro;
using UnityEngine;
using UnityEngine.Audio;
using UnityEngine.UI;

/// <summary>
/// Egy hangerő csúszkája: megnyitáskor az elmentett értéket mutatja, húzáskor menti és rögtön be is állítja az újat.
/// Az Options panel hangerősoraira való.
/// </summary>
public class VolumeSlider : MonoBehaviour
{
    [Tooltip("A játék hangkeverője (MainMixer).")]
    [SerializeField] private AudioMixer _mixer;

    [Tooltip("A keverő kitett paraméterének neve: MusicVolume vagy SoundVolume.")]
    [SerializeField] private string _parameter = GameSettings.MusicVolume;

    [Tooltip("A sor csúszkája (0 és 1 között).")]
    [SerializeField] private Slider _slider;

    [Tooltip("A százalékot mutató szöveg a csúszka mellett.")]
    [SerializeField] private TMP_Text _valueLabel;

    private void OnEnable()
    {
        float volume = GameSettings.GetVolume(_parameter);

        // A sima _slider.value = volume; meghívná a Change metódust is, pedig a játékos nem nyúlt semmihez.
        _slider.SetValueWithoutNotify(volume);
        ShowValue(volume);
    }

    /// <summary>A csúszka On Value Changed eseménye hívja.</summary>
    public void Change(float volume)
    {
        GameSettings.SetVolume(_mixer, _parameter, volume);
        ShowValue(volume);
    }

    private void ShowValue(float volume)
    {
        _valueLabel.text = $"{Mathf.RoundToInt(volume * 100f)}%";
    }
}
```

- **`OnEnable`:** a panel minden megnyitásakor lefut, és a mentett értékre állítja a csúszkát.
- **`SetValueWithoutNotify`:** ha simán a `_slider.value` mezőbe írnánk, a csúszka azt hinné, hogy a játékos húzta, és szólna: a `Change` lefutna, mentene, beállítana. Itt csak **megmutatjuk** az értéket. Az ilyen „csendes” beállítás minden felületelemen megvan.
- **`$"{...}%"`:** a 0,8 a képernyőn `80%`.

4. Tedd a scriptet a `MusicRow` objektumra. **Mixer:** `MainMixer`, **Parameter:** `MusicVolume`, a **Slider** és a **Value Label** a két gyereke.
5. Jelöld ki a `Slider` objektumot, és az **On Value Changed (Single)** listába húzd be a `MusicRow` objektumot. A függvénylistában a **VolumeSlider** almenü tetején, a **Dynamic float** felirat alatt válaszd a **Change** nevet.

A függvénylistában a **Change** kétszer szerepel, és nem mindegy, melyiket választod. A **Dynamic float** alatti a csúszka **éppen aktuális** értékét adja át. A **Static Parameters** alatti egy fix számot, amelyet te írsz be az Inspectorban, alapból nullát. Ha azt választod, a csúszka mozog, de a felirat végig `0%`, a zene elnémul, és a mentett érték is nulla lesz (2. feladat). Honnan látod? A jó változatnál a függvény neve alatt **nincs** beviteli mező.

<p class="figure"><img class="shot" src="img/ch23-slider.png" alt="Két Inspector egymás mellett: a Slider component 0 és 1 közötti értékkel és az On Value Changed listában a VolumeSlider.Change függvénnyel, illetve a MusicRow Volume Slider scriptje a kitöltött mezőkkel" width="747"></p>

Balra a `Slider`: **Min Value** 0, **Max Value** 1, alul az **On Value Changed (Single)** egyetlen sora, a függvény alatt nincs beviteli mező. Jobbra a `MusicRow` négy mezője.

6. Másold le a `MusicRow` objektumot: `SoundRow`, **Pos Y** `235`, a felirata `Sound`, a **Parameter** `SoundVolume`. A csúszka eseménye a másolaton már a másolatra mutat: az egymásra mutató hivatkozások a másolással együtt átíródnak.

## 23.5 A panel

A harmadik sor a teljes képernyő kapcsolója.

1. A `Box` alá **Create Empty**, a neve `FullscreenRow`, **Pos Y** `170`, 700 × 56. Bele egy `Label` szöveg (`Fullscreen`) és egy **UI (Canvas) > Toggle**. A Toggle saját `Label` gyerekét töröld, a négyzete 40 × 40, egy vonalban a csúszkák elejével.
2. A panel alsó részének objektumai:

| Objektum | Pos X, Pos Y | Mi? |
|---|---|---|
| `KeysTitle` | 0, 100 | szöveg: `Keyboard`, 32, félkövér, `FFC857` |
| `Keys` | 0, −90 | üres objektum, 700 × 320; ide kerülnek a billentyűk (23.6. pont) |
| `Message` | 0, −285 | szöveg, 24, középre, `6FD3FF`; üres |
| `ResetButton` | −180, −360 | `MenuButton` prefab, `Reset Keys` |
| `BackButton` | 180, −360 | `MenuButton` prefab, `Back` |

A panel scriptje, a neve `OptionsPanel`:

```csharp
using TMPro;
using UnityEngine;
using UnityEngine.UI;

/// <summary>
/// A beállítások panelje. A sorok (hangerők, billentyűk) magukról gondoskodnak; a panel azt tudja, ami közös:
/// kié az első kijelölés, és mikor kell a mentést a gépre kiírni.
/// Az OptionsPanel prefab gyökerére való; a főmenü és a szünet is ezt a prefabot mutatja.
/// </summary>
public class OptionsPanel : MonoBehaviour
{
    [Tooltip("Megnyitáskor ez kapja a kijelölést (az első csúszka).")]
    [SerializeField] private Selectable _firstSelected;

    [Tooltip("A teljes képernyő kapcsolója.")]
    [SerializeField] private Toggle _fullscreenToggle;

    [Tooltip("Üzenet a játékosnak: billentyűre várunk, vagy a billentyű már foglalt.")]
    [SerializeField] private TMP_Text _messageLabel;

    // A PlayerPrefs a memóriában gyűjti a változásokat; a panel bezárásakor írjuk ki őket a gépre.
    private void OnDisable()
    {
        PlayerPrefs.Save();
    }

    /// <summary>A panel gazdája hívja (MainMenu, GameFlow), miután bekapcsolta.</summary>
    public void Open()
    {
        _fullscreenToggle.SetIsOnWithoutNotify(Screen.fullScreen);
        _messageLabel.text = "";
        _firstSelected.Select();
    }

    /// <summary>A kapcsoló On Value Changed eseménye hívja. Ezt a beállítást a Unity magától megjegyzi.</summary>
    public void ChangeFullscreen(bool isFullscreen)
    {
        Screen.fullScreen = isFullscreen;
    }
}
```

- **A sorok magukról gondoskodnak.** A panel nem tud a hangerőkről: azt a `VolumeSlider` elintézi. Itt csak az van, ami az egész panelre tartozik.
- **`Screen.fullScreen`:** egyetlen értékadás. Ezt a beállítást a Unity magától megjegyzi a gépen, nekünk nem kell menteni: a kész játékban kipróbálva újraindítás után is megmaradt. A szerkesztőben nem látsz belőle semmit, mert a Game nézet nem ablak: az értéke mindig hamis, és a panel újranyitásakor a pipa eltűnik.
- **`PlayerPrefs.Save()`:** a `SetFloat` és a `SetString` csak a memóriába ír, a Unity kilépéskor menti ki a gépre. Ha a játék összeomlik, a változás elveszne; ezért a panel bezárásakor kimentjük. Csúszkahúzás közben másodpercenként hatvanszor menteni pazarlás volna.
- A `_messageLabel` egyelőre csak kiürül: a következő pontban a billentyűsorok írnak rá.

3. Tedd a scriptet az `OptionsPanel` objektumra, és kösd be: **First Selected** a `MusicRow/Slider`, **Fullscreen Toggle**, **Message Label**.
4. A `Toggle` **On Value Changed (Boolean)** listájába az `OptionsPanel` objektum, a függvény a **Dynamic bool** alatti **ChangeFullscreen**.

## 23.6 Billentyűk átkötése

### Mi az, amit átírunk?

A 6. fejezet óta a scriptjeink nem billentyűt figyelnek, hanem **akciót**: a `PlayerMovement` azt kérdezi, megnyomták-e a `Jump` akciót, és nem tudja, hogy az a szóköz. Ez a döntés most fizet vissza. Ha a `Jump` akcióhoz másik billentyűt rendelünk, **egyetlen játékscripthez sem kell nyúlni**.

Az akciókészlet fájlját nem írjuk át: az a mi alapbeállításunk. A bemeneti rendszer **felülírást** (binding override) ad: a kötés eredeti útvonala (`<Keyboard>/space`) megmarad, és mellé kerül egy másik (`<Keyboard>/p`), amely érvényes. Ismerős gondolat: a prefab és a példány felülírása ugyanígy viszonyul egymáshoz. A felülírás eldobható, és akkor az eredeti lép vissza a helyére.

### Az Enter két gazdája

Előbb egy kis rendrakás. Nyisd meg az akciókészletet, és nézd meg az `Attack` akció kötéseit.

<p class="figure"><img class="shot" src="img/ch23-attack.png" alt="Az akciókészlet szerkesztője: az Attack akció hat kötése, köztük a J billentyű; Enter már nincs" width="747"></p>

Az `Attack` akció a törlés után: a billentyűk közül csak a **J** maradt.

A sablonból maradt köztük az `Enter [Keyboard]`. A terv szerint az ütés a bal egérgomb és a **J**, az **Enter** pedig a menüké: azzal nyomod meg a kijelölt gombot. Töröld az `Attack` akcióról (jobb gomb a kötésen, **Delete**), és **Save Asset**.

### Egy billentyűsor

1. Amíg egy sor billentyűre vár, a panelnek tudnia kell róla: ő írja ki az üzenetet, és ő mondja meg a többi sornak, hogy most nem lehet. Az `OptionsPanel` scriptbe:

```csharp
    private bool _isListening;

    /// <summary>Vár-e éppen billentyűre valamelyik sor.</summary>
    public bool IsListening => _isListening;

    /// <summary>A billentyűsorok hívják, amikor várni kezdenek.</summary>
    public void BeginListening()
    {
        _isListening = true;
        _messageLabel.text = "Press a key, or Esc to cancel.";
    }

    /// <summary>A billentyűsorok hívják, amikor a várakozás véget ért; az üzenet lehet üres is.</summary>
    public void EndListening(string message)
    {
        _isListening = false;
        _messageLabel.text = message;
    }
```

2. Új script, a neve `RebindButton`:

```csharp
using TMPro;
using UnityEngine;
using UnityEngine.InputSystem;

/// <summary>
/// Egy akció billentyűjét mutatja, és megnyomás után a következő leütött billentyűre köti át.
/// Az Esc megszakítja a várakozást. Olyan billentyűt, amelyet a játék már másra használ, nem fogad el.
/// Az Options panel gombsoraira való.
/// </summary>
public class RebindButton : MonoBehaviour
{
    [Tooltip("Az akció neve a Player akciócsoportban (például Jump).")]
    [SerializeField] private string _actionName;

    [Tooltip("A sor gombjának felirata: ide kerül a billentyű neve.")]
    [SerializeField] private TMP_Text _keyLabel;

    [Tooltip("A panel, amelynek szólni kell, amíg a gomb billentyűre vár.")]
    [SerializeField] private OptionsPanel _panel;

    private InputAction _action;
    private int _bindingIndex;
    private bool _wasEnabled;
    private string _previousOverride;
    private InputActionRebindingExtensions.RebindingOperation _operation;

    private void Awake()
    {
        _action = InputSystem.actions.FindAction("Player/" + _actionName);
        _bindingIndex = FindKeyboardBinding();
    }

    private void OnEnable()
    {
        ShowKey();
    }

    // Ha a panelt várakozás közben csukják be (például a Back gombra kattintva), a várakozásnak is vége.
    private void OnDisable()
    {
        if (_operation != null)
        {
            _operation.Cancel();
        }
    }

    /// <summary>Kiírja az akció mostani billentyűjét. A panel is hívja, miután mindent visszaállított.</summary>
    public void ShowKey()
    {
        _keyLabel.text = _action.GetBindingDisplayString(_bindingIndex);
    }

    /// <summary>A sor gombja hívja: innentől a következő billentyűre várunk.</summary>
    public void StartListening()
    {
        // Egérrel egy másik sort is meg lehet nyomni, miközben az első még vár: egyszerre csak egy várhat.
        if (_panel.IsListening)
        {
            return;
        }

        _keyLabel.text = "...";
        _panel.BeginListening();

        // Bekapcsolt akciót nem lehet átkötni.
        _wasEnabled = _action.enabled;
        _action.Disable();
        _previousOverride = _action.bindings[_bindingIndex].overridePath;

        // A kötés a Keyboard&Mouse sémába tartozik, ezért a művelet az egérgombokat is elfogadná: azokat külön ki kell zárni.
        _operation = _action.PerformInteractiveRebinding(_bindingIndex)
            .WithControlsHavingToMatchPath("<Keyboard>")
            .WithControlsExcluding("<Mouse>")
            .WithCancelingThrough("<Keyboard>/escape")
            .OnComplete(Operation_Completed)
            .OnCancel(Operation_Canceled)
            .Start();
    }

    private void Operation_Completed(InputActionRebindingExtensions.RebindingOperation operation)
    {
        string usedBy = FindActionUsingSameKey();

        if (usedBy == null)
        {
            GameSettings.SaveBindings();
            Finish("");
            return;
        }

        // Foglalt billentyű: visszatesszük, ami eddig volt.
        string key = _action.GetBindingDisplayString(_bindingIndex);
        RestorePreviousKey();
        Finish($"{key} is already used by {usedBy}.");
    }

    // Ha eddig az eredeti kötés élt, nincs mit visszatenni: a felülírást kell levenni.
    private void RestorePreviousKey()
    {
        if (_previousOverride == null)
        {
            _action.RemoveBindingOverride(_bindingIndex);
            return;
        }

        _action.ApplyBindingOverride(_bindingIndex, _previousOverride);
    }

    private void Operation_Canceled(InputActionRebindingExtensions.RebindingOperation operation)
    {
        Finish("");
    }

    private void Finish(string message)
    {
        // A művelet a háttérben memóriát foglal, amelyet nem a C# szemétgyűjtője takarít el: nekünk kell elengedni.
        _operation.Dispose();
        _operation = null;

        if (_wasEnabled)
        {
            _action.Enable();
        }

        ShowKey();
        _panel.EndListening(message);
    }

    // Egy akciónak több kötése is van (billentyű, egér, kontroller): az első billentyűset írjuk át.
    private int FindKeyboardBinding()
    {
        for (int i = 0; i < _action.bindings.Count; i++)
        {
            if (_action.bindings[i].path.StartsWith("<Keyboard>"))
            {
                return i;
            }
        }

        Debug.LogError($"A(z) {_actionName} akciónak nincs billentyűkötése.", this);
        return 0;
    }

    // Megkeresi, melyik másik akció használja ugyanezt a billentyűt. Ha egyik sem, null a válasz.
    private string FindActionUsingSameKey()
    {
        string path = _action.bindings[_bindingIndex].effectivePath;

        foreach (InputAction other in _action.actionMap.actions)
        {
            if (other == _action)
            {
                continue;
            }

            foreach (InputBinding binding in other.bindings)
            {
                if (binding.effectivePath == path)
                {
                    return other.name;
                }
            }
        }

        return null;
    }
}
```

Hosszabb, mint amit vártál, és az a három sor, amely ténylegesen átköt, a közepén van. A többi azzal foglalkozik, ami **elromolhat**.

**Az átkötés maga.**

- **`PerformInteractiveRebinding`:** a bemeneti rendszer művelete. Elindítod, és ő figyel: a következő lenyomott billentyűt ráköti a megadott kötésre. Lánchívással állítod be, mire figyeljen: `WithControlsHavingToMatchPath("<Keyboard>")` billentyűt kér, a `WithCancelingThrough` szerint az **Esc** megszakítja.
- **`WithControlsExcluding("<Mouse>")`:** az előző sor magában kevés. Az akciókészletben a kötés a `Keyboard&Mouse` sémába tartozik, és a művelet ebből az egeret is felveszi az elfogadott eszközök közé. Nélküle a játékos rákattint egy másik sorra, és a panel azt írja: *LMB is already used by Attack.*
- **`OnComplete` és `OnCancel`:** a művelet nem rögtön végez, hanem akkor, amikor a játékos megnyom valamit. Ezért nem visszatérési értéke van, hanem két metódust kap, amelyeket majd meghív. Ugyanaz a gondolat, mint a `Died += ...` feliratkozás.
- **`_action.Disable()`:** bekapcsolt akciót nem lehet átkötni, hibát kapnánk. Utána visszakapcsoljuk, de csak akkor, ha be volt kapcsolva: szünetben a hős akciói ki vannak kapcsolva, és nem a mi dolgunk feléleszteni őket.
- **`_operation.Dispose()`:** a művelet a háttérben olyan memóriát foglal, amelyet a C# szemétgyűjtője nem takarít el. Amin van `Dispose` metódus, azt használat után el kell engedni.

**Ami elromolhat.**

- **Foglalt billentyű.** Ha az ugrás és a tűzgolyó is a **K**, a hős minden ugrásnál lő. Átkötés után ezért végignézzük a `Player` csoport többi akcióját, és ha valaki már használja az új billentyűt, visszatesszük a régit, és megmondjuk, ki az. A `RestorePreviousKey` két esetet kezel: ha volt már felülírás, azt teszi vissza; ha eddig az eredeti kötés élt, akkor nincs mit visszatenni, a felülírást kell levenni. Az első változatunk ezt nem vette észre: a `null` útvonaltól az `ApplyBindingOverride` kivételt dobott, és a sor örökre `...` maradt.
- **Bezárják a panelt várakozás közben.** A `Back` gombra kattintva a sor kikapcsol, a művelet viszont élne tovább, és a pályán megnyomott első billentyűt elnyelné. Az `OnDisable` megszakítja.
- **Egy másik sorra kattintanak.** Két művelet várna ugyanarra a billentyűre. A panel tudja, vár-e már valaki (`IsListening`).

**Melyik kötés?** Az `Attack` akciónak hat kötése van, a kontrollertől az érintőképernyőig, és csak az egyik billentyű. A `FindKeyboardBinding` az első olyat keresi, amelynek az útvonala `<Keyboard>` szóval kezdődik. Az eredeti útvonalat (`path`) nézi, nem az érvényeset (`effectivePath`), így átkötés után is ugyanazt találja. Ha egy akciónak két billentyűje van (a táska a **Tab** és az **I** billentyűre is nyílik), a panel az elsőt mutatja és írja át, a második marad.

**A mentés** a `GameSettings` osztályban két sor: a bemeneti rendszer az összes felülírást egyetlen szöveggé alakítja (`SaveBindingOverridesAsJson`), azt a `PlayerPrefs` eltárolja, induláskor pedig a `LoadBindingOverridesFromJson` visszaolvassa. A szöveg formátuma **JSON**: egyszerű, ember által is olvasható adatleírás, a mentés fejezetében részletesen szó lesz róla.

Ha az ugrást a **P** billentyűre kötöd, ez kerül a `PlayerPrefs` tárba:

```json
{"bindings":[{"action":"Player/Jump",
              "id":"eb40bb66-4559-4dfa-9a2f-820438abb426",
              "path":"<Keyboard>/p",
              "interactions":"null","processors":"null"}]}
```

Egyetlen kötés van benne, mert csak a **felülírások** mentődnek; amihez nem nyúltál, az az akciókészlet szerint működik. Az `id` a kötés azonosítója az akciókészletben.

3. A `Keys` alá **Create Empty**, a neve `RebindRow`, 700 × 56. A gyerekei: egy `Label` szöveg (balra, 28) és egy `MenuButton` prefabpéldány `KeyButton` néven, jobbra igazítva, 260 × 50, a felirata 26-os.
4. Tedd rá a `RebindButton` scriptet; a **Key Label** a gomb felirata. A gomb **On Click ()** sora: a `RebindRow` objektum, **RebindButton > StartListening ()**.
5. Húzd a `RebindRow` objektumot az `Assets/_Project/Prefabs` mappába. Öt sor kell belőle, tehát másold le négyszer:

| Objektum | `Label` | **Action Name** |
|---|---|---|
| `JumpRow` | `Jump` | `Jump` |
| `StrikeRow` | `Staff Strike` | `Attack` |
| `FireboltRow` | `Firebolt` | `Cast` |
| `BurstRow` | `Ember Burst` | `Burst` |
| `InventoryRow` | `Inventory` | `Inventory` |

Mindegyik **Panel** mezőjébe az `OptionsPanel` kerül. A mozgás kimaradt: az nem egy billentyű, hanem négy irány, két-két változatban (8. feladat).

6. A `Keys` objektumra: **Add Component > Layout > Vertical Layout Group**. **Spacing** `8`, **Child Alignment** *Upper Center*, a **Control Child Size** és a **Child Force Expand** pipái ki. Az előző fejezet rácsának egyszerűbb testvére: egymás alá rakja a gyerekeit, neked csak a sorrendjükre van gondod.
7. Már van `RebindButton` típus, a panel tehát kaphat belőlük egy listát, és hozzá a metódust, amely minden billentyűt visszaállít. Az `OptionsPanel` scriptbe:

```csharp
    [Tooltip("A billentyűsorok; visszaállítás után mindegyik újra kiírja a billentyűjét.")]
    [SerializeField] private RebindButton[] _rebindButtons;

    /// <summary>A Reset Keys gomb hívja.</summary>
    public void ResetKeys()
    {
        if (_isListening)
        {
            return;
        }

        GameSettings.ResetBindings();

        foreach (RebindButton button in _rebindButtons)
        {
            button.ShowKey();
        }

        _messageLabel.text = "The keys are back to the original.";
    }
```

8. A panel **Rebind Buttons** listájába húzd be az öt sort.
9. A `ResetButton` **On Click ()** listájába az `OptionsPanel`, **OptionsPanel > ResetKeys ()**.
10. **A lépkedés sorrendje.** A felület magától keresi ki, merre visz a le és a fel nyíl (**Navigation:** *Automatic*), és a kis négyzetet szélesebb szomszédai között átugorja: a *Sound* csúszkáról a *Jump* gombra lép, a *Fullscreen* kimarad. Négy vezérlőn ezért **Navigation:** *Explicit*, és kézzel add meg a szomszédokat:

| Vezérlő | **Select On Up** | **Select On Down** | **Select On Right** |
|---|---|---|---|
| `SoundRow/Slider` | `MusicRow/Slider` | a `Toggle` | – |
| `FullscreenRow/Toggle` | `SoundRow/Slider` | `JumpRow/KeyButton` | – |
| `JumpRow/KeyButton` | a `Toggle` | `StrikeRow/KeyButton` | – |
| `ResetButton` | `InventoryRow/KeyButton` | – | `BackButton` |

<p class="figure"><img class="shot" src="img/ch23-panel.png" alt="Két Inspector egymás mellett: az OptionsPanel scriptje az öt billentyűsorral a Rebind Buttons listában, és a Keys objektum Vertical Layout Group componente 8-as közzel" width="747"></p>

Balra az `OptionsPanel` kitöltött mezői, jobbra a `Keys` objektum **Vertical Layout Group** componente.

11. Húzd az `OptionsPanel` objektumot az `Assets/_Project/Prefabs` mappába. A `HUD` prefabban mostantól beágyazott prefab áll, és ugyanez kell majd a főmenübe is.

## 23.7 A panel két gazdája

### A szünetből

Az *Options* képernyő a szünetből nyílik, és **oda** is tér vissza. Ez a `GameFlow` ötödik állapota:

| Állapot | Az idő | Ami látszik | Merre lehet tovább? |
|---|---|---|---|
| `Paused` | áll | a szünetpanel | **Esc** vagy *Resume*: játék; ***Options*: beállítások**; *Restart*; *Main Menu* |
| `Options` | áll | a beállítások | **Esc** vagy *Back*: **szünet** |

1. Az `enum` végére: `Options`. Új mező a *Táska* csoport után:

```csharp
    [Header("Beállítások")]
    [Tooltip("A beállítások panelje a HUD-on (az OptionsPanel objektum OptionsPanel componente).")]
    [SerializeField] private OptionsPanel _optionsPanel;
```

2. A `Start` kikapcsolja ezt is: `_optionsPanel.gameObject.SetActive(false);`. A `SetState` elején, a többi panel mellett:

```csharp
        _optionsPanel.gameObject.SetActive(_state == GameState.Options);
```

a végén pedig, az utolsó ágként:

```csharp
        else if (_state == GameState.Options)
        {
            _optionsPanel.Open();
        }
```

3. Két új metódus a gomboknak:

```csharp
    /// <summary>A szünetpanel Options gombja hívja.</summary>
    public void ShowOptions()
    {
        SetState(GameState.Options);
    }

    /// <summary>A beállítások Back gombja hívja: vissza a szünethez.</summary>
    public void CloseOptions()
    {
        SetState(GameState.Paused);
    }
```

4. A beállításokból visszalépve a `SetState(GameState.Paused)` újra lefut, és megszólalna a szünet hangja, pedig a játék már eddig is állt. A `SetState` jegyezze meg, honnan jövünk. Az első sora ez legyen: `GameState previous = _state;`, a `Paused` ága pedig:

```csharp
        if (_state == GameState.Paused)
        {
            _firstButton.Select();

            // A beállításokból visszalépve ne szóljon újra: a játék már eddig is állt.
            if (previous == GameState.Playing)
            {
                PlaySound(_pauseSound);
            }
        }
```

5. Az `Update` metódusban a `Pause` akció kap egy új ágat, a `Playing` ága után:

```csharp
            else if (_state == GameState.Options)
            {
                CloseOptions();
            }
```

### Egy Esc, két jelentés

A játékos a szünetből megnyitotta a beállításokat, rányomott a *Jump* sorra, a gomb `...` feliratot mutat, a játék billentyűre vár. Meggondolja magát, és **Esc** billentyűt nyom. Csak a várakozást akarta abbahagyni. Csakhogy az imént írtuk meg, hogy az **Esc** becsukja a beállításokat. Egy gombnyomás, két script figyeli: mindkettő lefut?

Nem. Az átkötés művelete azt a billentyűt, amelyet felhasznált, **feldolgozottnak** jelöli, és a többi akció már meg sem kapja. Kipróbáltuk: az első **Esc** csak a várakozást szakítja meg, a panel nyitva marad, a második csukja be. Ugyanezért nem lépteti a menüt a várakozás közben leütött nyíl, és ezért lehet a szóközt is átkötni anélkül, hogy közben megnyomná a kijelölt gombot.

A kérdést akkor is érdemes megjegyezni, ha itt a bemeneti rendszer megoldotta helyettünk: **ha két script figyeli ugyanazt a billentyűt, ki kapja meg előbb, és mit lát belőle a másik?** Ha ilyet építesz, ne higgy se nekünk, se a leírásnak: nyomd meg, és nézd meg.

### A főmenüből

6. A `MainMenu` script új mezője a *Credits* panelé elé:

```csharp
    [Tooltip("A beállítások panelje (az OptionsPanel objektum OptionsPanel componente).")]
    [SerializeField] private OptionsPanel _optionsPanel;
```

7. Új metódus a gombnak, és egy új első sor a `ShowMain` metódusba:

```csharp
    /// <summary>Az Options gomb hívja.</summary>
    public void ShowOptions()
    {
        _mainPanel.SetActive(false);
        _optionsPanel.gameObject.SetActive(true);
        _optionsPanel.Open();
    }
```

```csharp
        _optionsPanel.gameObject.SetActive(false);
```

8. Az `Update` új változata:

```csharp
    private void Update()
    {
        if (!_cancelAction.WasPressedThisFrame())
        {
            return;
        }

        // A Cancel akció (Esc, a kontrolleren a jobb oldali gomb) az alpanelekről visszavisz a főpanelre.
        if (_creditsPanel.activeSelf || _optionsPanel.gameObject.activeSelf)
        {
            ShowMain();
        }
    }
```

### Bekötés

9. **HUD prefab:** a `PausePanel` alatt másold le a `RestartButton` gombot, a neve `OptionsButton`, a felirata `Options`, a **Pos Y** `-160`; a `MainMenuButton` lejjebb kerül, `-250`-re.
10. **`UI` jelenet:** a `GameManager` **Options Panel** mezője; a `PausePanel/OptionsButton` első sora **GameFlow > ShowOptions ()**, az `OptionsPanel` *Back* gombjáé **GameFlow > CloseOptions ()**.
11. **`MainMenu` jelenet:** húzd az `OptionsPanel` prefabot a `MenuCanvas` alá, a `CreditsPanel` után. A `MainPanel` kap egy `OptionsButton` gombot (a `MenuButton` prefabból) a *Play* és a *Credits* között; a négy gomb **Pos Y** értéke fentről lefelé `40`, `-50`, `-140`, `-230`. A `MainMenu` component **Options Panel** mezője; az `OptionsButton` első sora **MainMenu > ShowOptions ()**, a panel *Back* gombjáé **MainMenu > ShowMain ()**.
12. A gombok kattanása a szokott módon a második sor.

<p class="figure"><img class="shot" src="img/ch23-menus.jpg" alt="Két képrészlet: a főmenü Play, Options, Credits és Quit gombbal, és a szünetpanel Resume, Restart, Options és Main Menu gombbal" width="747"></p>

A két hely, ahonnan ugyanaz a panel nyílik: a főmenü és a szünet.

## 23.8 Próba

<p class="figure"><img class="shot" src="img/ch23-options.jpg" alt="A Game nézet szünetből megnyitott beállításokkal: Music 60 százalék, Sound 100 százalék, Fullscreen kapcsoló, alatta Keyboard cím és öt sor: Jump Space, Staff Strike J, Firebolt K, Ember Burst E, Inventory Tab; alul Reset Keys és Back" width="747"></p>

A beállítások a szünetből megnyitva: a pálya mögötte áll.

| Mit csinálsz? | Mi történik? |
|---|---|
| főmenü, *Options*, a *Music* csúszka balra | a zene rögtön halkul, a szám követi |
| a csúszkán bal és jobb nyíl | tizedenként lép |
| *Jump* sor, aztán **P** | a felirat `P`; a pályán a **P** ugrik, a szóköz nem |
| *Jump* sor, aztán **K** | *K is already used by Cast.*, a felirat a régi marad |
| *Jump* sor, aztán **Esc** | a várakozás megszakad, a panel nyitva marad |
| még egy **Esc** | vissza a főmenübe |
| szünet, *Options*, **Esc** | vissza a **szünethez**, nem a játékba |
| Play leállítása, új Play | minden beállítás úgy áll, ahogy hagytad |
| *Reset Keys* | a billentyűk az eredetiek |

<p class="figure"><img class="shot" src="img/ch23-rebind.png" alt="Két képrészlet a panel alsó feléről: balra a Firebolt sor gombja három pontot mutat, alatta Press a key, or Esc to cancel; jobbra a Jump sor kijelölve, alatta K is already used by Cast" width="747"></p>

Balra várakozás közben, jobbra foglalt billentyű után.

A beállításaid a szerkesztőben is megmaradnak, tehát **a tieid is**: ha a zenét most nullára húztad, holnap csendben fog indulni a játék, és keresni fogod a hibát. A tiszta lap: **Edit > Clear All PlayerPrefs**.

## 23.9 A teljes kép és a commit

| Ki szól? | Mivel? | Kinek? | Mi történik? |
|---|---|---|---|
| a játék indulása | `Start` | `SettingsLoader` | a mentett hangerők és billentyűk érvénybe lépnek |
| a játékos (csúszka) | **On Value Changed** | `VolumeSlider`, ő pedig a `GameSettings` osztálynak | mentés, és a keverő rögtön átáll |
| a játékos (kapcsoló) | **On Value Changed** | `OptionsPanel` | `Screen.fullScreen` |
| egy billentyűsor gombja | **On Click ()** | `RebindButton` | elindul az átkötés, a panel tud róla |
| a bemeneti rendszer | `OnComplete`, `OnCancel` | `RebindButton` | ellenőrzés, mentés vagy visszaállítás |
| az *Options* és a *Back* gomb | **On Click ()** | `MainMenu`, illetve `GameFlow` | a panel gazdája dönti el, mi látszik |

A játék scriptjei közül egyhez sem nyúltál: a `PlayerMovement` továbbra is a `Jump` akciót kérdezi, a hangforrások továbbra is a `Music` és az `Sfx` csoportba küldenek. A beállítások a **rétegek közé** kerültek: a billentyű és az akció, a csoport és a hallgató közé. Ezért éri meg a rétegeket idejében szétválasztani.

**A prefabok.** Új a `RebindRow` és az `OptionsPanel`; az utóbbi beágyazva a `HUD` prefabban és a `MainMenu` jelenetben is ott van. Ha a panelen igazítasz valamit, a **prefabot** nyisd meg, és mindkét helyen változik.

**A CREDITS.md** nem változott.

Nézz a Console-ra (nincs benne hiba és figyelmeztetés), mentsd a jeleneteket, és commitolj:

```
git add .
git commit -m "Chapter 23: options (volume, fullscreen, key rebinding)"
git push
```

A beállítások maguk **nem** kerülnek a repóba: a géphez tartoznak, nem a projekthez.

A kész scriptek megnézhetők a mintaprojektben a `v0.23` címkén. Újak: [`GameSettings.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.23/Assets/_Project/Scripts/GameSettings.cs), [`SettingsLoader.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.23/Assets/_Project/Scripts/SettingsLoader.cs), [`VolumeSlider.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.23/Assets/_Project/Scripts/VolumeSlider.cs), [`OptionsPanel.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.23/Assets/_Project/Scripts/OptionsPanel.cs) és [`RebindButton.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.23/Assets/_Project/Scripts/RebindButton.cs). Módosultak: [`GameFlow.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.23/Assets/_Project/Scripts/GameFlow.cs) és [`MainMenu.cs`](https://github.com/JuhaszZoltan/Unity2DCinderwood2026/blob/v0.23/Assets/_Project/Scripts/MainMenu.cs).

## Próbáld ki

Minden feladat végén állítsd vissza az eredeti állapotot, és a beállításokat is (**Edit > Clear All PlayerPrefs**).

1. **Egyenes csúszka.** Írd át az `ApplyVolume` metódust: a csúszka 0 és 1 közötti értékéből egyenes arányban legyen -80 és 0 dB közötti szám. Húzd lassan végig. Hol kezded hallani a zenét? Magyarázd meg a 23.3. pont táblázatával.
2. **Statikus paraméter.** A *Music* csúszka eseményénél válaszd a **Change** metódust a lista alsó részéből (**Static Parameters**). Mi történik húzáskor? Honnan látod az Inspectorban, hogy rosszat választottál?
3. **Hallható effektek.** A *Sound* csúszkát húzva nem hallod, mit állítasz. Szólaljon meg egy rövid hang, amikor a játékos **elengedi** a csúszkát, és ne minden apró mozdulatnál. (Segítség: `IPointerUpHandler`.) Mi legyen a billentyűzettel?
4. **Néma gomb.** Tegyél a *Music* sorba egy kapcsolót, amely elnémítja a zenét, de a csúszka állását megjegyzi. Hány értéket kell menteni?
5. **Leltár.** Töröld a mentett beállításokat, indítsd el a játékot, köss át egy billentyűt, és írasd ki a Console-ra a `PlayerPrefs.GetString("Bindings")` értékét. Melyik mező mit jelenthet? Hány kötés szerepel benne, és miért nem az összes?
6. **Érthető üzenet, aztán csere.** A foglalt billentyű üzenete az akció belső nevét írja (*Cast*), a panelen viszont *Firebolt* áll. Írja ki a sor feliratát. Aztán menj tovább: sok játék nem elutasít, hanem **felcseréli** a kettőt. Írd meg így. Mit kell tenni a másik sor feliratával?
7. **Melyik a biztonságos?** Az **Esc** billentyűt a művelet nem engedi átkötni. Miért jó ez így? Mi történne, ha a játékos az *Inventory* akcióra köthetné?
8. **Nehezebb: a mozgás átkötése.** A `Move` akció kötése összetett (composite): négy irány, két készletben. Írasd ki egy ciklussal a kötéseit a sorszámukkal, az `isComposite` és az `isPartOfComposite` értékével. Melyik sorszámokat kellene átkötni a *Move Left* és a *Move Right* sorhoz? Egészítsd ki a `RebindButton` scriptet úgy, hogy a kötés sorszámát az Inspectorban is meg lehessen adni.
9. **Kontroller.** Készíts második oszlopot a panelre a kontroller gombjainak. Mi változik a `FindKeyboardBinding` metódusban, és mi legyen a megszakító gomb?
10. **Képernyőrázkódás.** A terv kér egy kapcsolót a rázkódáshoz, de rázkódás még nincs. Előbb csináld meg a Cinemachine **Impulse** componentjeivel (a parázsrobbanás adja a lökést), aztán a kapcsolót hozzá. Hová tennéd a vizsgálatot: aki a lökést adja, vagy aki fogadja?

## Ellenőrizd

| ✓ | Kérdés |
|---|---|
| ☐ | A keverőben öt csoport van: `Master`, alatta `MusicVolume` és `SoundVolume`, azok alatt `Music` (-12 dB) és `Sfx`. |
| ☐ | Két kitett paraméter van: `MusicVolume` és `SoundVolume`. |
| ☐ | **Settings Loader** van a `MainMenu` jelenet `MenuCanvas` és a `UI` jelenet `GameManager` objektumán, mindkettőn kitöltött **Mixer** mezővel. |
| ☐ | Az `OptionsPanel` prefab; a `HUD` prefab és a `MainMenu` jelenet is ezt használja. |
| ☐ | A csúszkák és a kapcsoló eseményénél a **Dynamic** listából választottál. |
| ☐ | Az `Attack` akcióról eltűnt az **Enter** kötés. |
| ☐ | A hangerő húzás közben rögtön változik, és Play után is megmarad. |
| ☐ | Átkötött ugrással a pályán az új billentyű ugrik, a régi nem. |
| ☐ | Foglalt billentyűnél a panel megmondja, ki használja, és a régi kötés marad. |
| ☐ | Várakozás közben az **Esc** csak a várakozást szakítja meg, a panelt nem csukja be. |
| ☐ | Szünetből nyitott beállításokból az **Esc** és a *Back* a szünethez visz vissza. |
| ☐ | A *Reset Keys* minden billentyűt visszaállít. |
| ☐ | El tudod mondani, miért kell külön potméter neked és a játékosnak. |
| ☐ | El tudod mondani, miért nem való a `PlayerPrefs` játékállás mentésére. |
| ☐ | A Console üres: nincs benne hiba és figyelmeztetés. |
| ☐ | A fejezet állapota commitolva van, minden jelenet mentve. |

## Ha valami nem megy

| Jelenség | Ok | Megoldás |
|---|---|---|
| A csúszka mozog, de a felirat `0%`, és a zene elnémul | az **On Value Changed** listában a **Static Parameters** alatti **Change** van kiválasztva | a **Dynamic float** alatti kell |
| A csúszka mozog, a felirat változik, a hang nem | a paraméter nincs kitéve, vagy más a neve | **Exposed Parameters** lista: pontosan `MusicVolume` és `SoundVolume` |
| Az effektek nem halkulnak, csak a zene | a forrás **Output** mezője üres, vagy az `Sfx` csoport nem a `SoundVolume` alatt van | a 16. fejezet szabálya; a **Groups** lista |
| Induláskor teljes hangerő, pedig halkra volt állítva | nincs **Settings Loader** a jelenetben, vagy `Awake` metódusba került a kódja | 23.3. pont; `Start` |
| `NullReferenceException` a `RebindButton` scriptben megnyitáskor | az **Action Name** üres vagy elírt | `Jump`, `Attack`, `Cast`, `Burst`, `Inventory` |
| Kivétel az átkötés indításakor | az akció be volt kapcsolva | `_action.Disable()` a művelet előtt |
| `ArgumentException: Binding path cannot be null`, és a sor `...` marad | foglalt billentyű után a `null` felülírást próbálod visszatenni | `RestorePreviousKey` |
| *LMB is already used by Attack.* | az egérkattintás is „új billentyűnek” számít | `WithControlsExcluding("<Mouse>")` |
| Átkötés után a régi billentyű is működik | az akciónak két billentyűje van | a táskánál ez rendben van; máshol töröld a fölöslegeset az akciókészletből |
| A *Fullscreen* kapcsolót billentyűzettel nem lehet elérni | a lépkedés sorrendje *Automatic* | 23.6. pont, 10. lépés |
| A *Fullscreen* pipa a szerkesztőben mindig eltűnik | a Game nézet nem ablak | nem hiba; a kész játékban próbáld |
| A *Back* gomb nem csinál semmit | az **On Click ()** első sora üres: a prefab nem tudja, ki a gazdája | a `UI` jelenetben **GameFlow > CloseOptions ()**, a menüben **MainMenu > ShowMain ()** |
| Másnap néma a játék | a saját beállításod mentődött | **Edit > Clear All PlayerPrefs** |
