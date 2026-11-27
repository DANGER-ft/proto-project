# protoType
## ВНИМАНИЕ! Версия на английском языке может быть устаревшей т.к. делается по переводчику 
## ATTENTION! The English version may be outdated, as it is produced using an automated translator.
[RU](#ru) | [EN](#en)

<a id="ru"></a>
## RU


### Что хотелось бы сказать
ребятушки, так посмотрел, иишка пишет нечто похожее буквально за десяток минут, и тут такая ситуация что продолжать я большого смысла не вижу, в виду того что работать приходится в одиночку времени на банальнейшие действия уходит тонны, опыта работы мало, так что вопрос стоит уже не отложить/продолжить, а прекратить делать, ибо любой школьник(странно приводить в пример буквально себя же, в мои 13 я самый яркий представитель этой соц. группы... ну не суть, посыл ясен, человек без желания работать) может сделать такого на клоде 10 строчками запроса, при том я и сам юзал нейронку, НО при том 100% lua части самописная и ~70% cpp тоже. В общем я лошара, на отладку буквально 1 картиночки уходит от 2 часов до цулого дня и при этом весь проект рассыпается от кучи багов, о которых я знаю но не чиню в угоду разработки ибо они не критичные, а это конкретно весь jpg из яркого и простого примера. Не осталось мотивации чтобы продолжать ведь я в своём роде ДАЖЕ ВО ВСЁМ ГОРОДЕ одинок(а город у меня скорее полу-посёлок на тыщ чтоли 100 человек), из-за стыда постить в том же реддите в r/esp32 такой маленький и кривой проект по сравнению с вайбкодинговыми монстрами которые там лежат, мне довольно стыдно, а то ещё засмеют. Будем честны даже родственники меня не понимают, ведь для них это крайне далеко и физической поддержки у меня не более чем 0. Раньше пытался чуть-чуть хотя бы шутить, сейчас уже что то не прёт даже, и вообще зачем я это пишу, мой реп и без того не популярнее такого блюда как отвар помоев в сточных водах, и всё это крик в пустоту. В общем то если быть реалистом то и это говно никто не прочитает ведь текста тут набор страшный, в общем надежда на лучшее все дела.(знал бы я как поставить смайлик сделал бы это а ascii таблицу мне лень открывать чтобы его копировать)

...только что узнал... хахаха... у меня всё забирают. час в день. сорян если кому то нравилось то что я делаю, разработка будет завершена может на месяц, может на 2...
### Что это?

Типа лол, сидел скучал и тут решил сделать пакости. В итоге: −личная жизнь, +«а где я `end` не поставил-то??»

Это «операционная система» (это не так, но этим словосочетанием я описываю десяток строк того, что это есть, и если не придираться, то это правда), написанная для семейства плат **ESP32**, а конкретно **ESP32-S3**, для работы с дисплеем, обеспечивая функционал простейшей ОС.

Внутри:
- менеджер задач
- ядро (по названию, но не по определению — но не суть)
- setup-скрипт, подгружающий все необходимые файлы и крутящий файловый менеджер
- в дополнение пока что 1 программа

Если по-реальному, то это нечто, пытающееся назвать себя ОС, но бьющееся мордой в пиз... т.е. суровую реальность. Внебрачный сын **UNIX** и **DOS**.

> **АВТОР ДЕБИЛ И НЕ ВИДЕЛ НИ РАЗУ НИЧЕГО СЛОЖНЕЕ HTML-САЙТОВ!**

Родной язык — `C++`, но натянут `Lua`. Вычислительная мощность ~~1 муха. Ну а что вы хотели на плате за 350 рублей (~5 долларов)? Вот и оправдание мне, грешному. И не говорите, мол, какие-нибудь ямахи были слабее, а вы там на них... я в домике.

### Возможности

Эм... ну... есть, присутствуют.

Реализовано приложений на момент последнего коммита:

- файловый менеджер

Также можете вырезать всё из `data`, заменив на свои `.lua`, но пропишите в `main` запускаемый файл (изначально `run.lua` в корне) и используйте биндинги.
.
> ⚠️ Но тут за отладку не отвечаю (в особенности за `lvgl`; если что, `img` выводить через кастомный фанк, а не стандартные методы). В общем, при таком сценарии смотрите `.h` и `.cpp`.

Также мой набор скриптов крайне сырой, не для шир-потреба (я не винду пишу, лярд проверок мне писать смысла нет), а скорее как база для разработки или для продолжения работы.

### Сборка

**PlatformIO.** Все зависимости лежат в репе, так что ничего качать не надо (большинство патченное, к слову).

Загрузка стандартная:

```bash
pio run --target upload
pio run --target uploadfs
```

В дальнейшем для оптимизации файлы можно загружать через **FTP**, **НО ТОЛЬКО В 1 ПОТОК** (он был отлажен и проверен до конца, используйте какой-нибудь FileZilla с соответствующими настройками).

## ВАЖНО! ftp сервер есть в биндингах но в текущей версии сам не включется!! 
## УСТАРЕЛО. надо самому инициализировать и тикать его, перед этим подключившись к wifi!
Для этого надо вернуть управление в `loop` (выйти из всех `while` или `for` и завершить работу скрипта). В моей прошивке это выполняется через такой пункт в GUI, как **`pelzigerFemj`** (не спрашивайте, все названия в нём — это заглушки).

### Смысл в этой хрени

Нету. `0`. `null`. `nil`. `!смысл`. `~смысл`. `-смысл`. `смысл * (-1)`. `-(смысл ^ [переведите в utf-16, сложите и обратно в десятичку])`.

Но можете использовать кучу реализованных решений (30% из которых я у кого-то украл... но тоже с гитхаба).

### Железо

- **Плата:** ESP32-S3 DevKitC-1 N16R8 (надеюсь, не перепутал буквы: 16 flash, 8 psram). Формально можно любую из семейства ESP32-S3 с поддержкой USB-хоста, но не меньше 2 МБ PSRAM желательно (в куче SRAM остаётся ~50%).
- **Дисплей:** 128x160 ST7789S. Берите любой, **НО** всё подогнано под мой размер.
- **Клавиатура:** любая по USB с переходником в штатный (у меня 2) / на внешний порт.

> ⚠️ При использовании той же платы, что и у меня, запаяйте перемычку на нижней стороне, иначе не пойдёт 5 В на USB, но тогда подключать сразу оба порта к ПК нельзя (вроде как будет салют) — это если штатный порт. Если внешний, то запаять другую, на подачу 5 В на соответствующий пин.

Без клавиатуры моя система не работает — только кастомные скрипты.

### Скриншоты

...

<a id="en"></a>
## EN

### What is this?

So lol, I was bored and decided to cause some trouble. Result: −personal life, +"wait, where did I forget the `end`??"

It's an "operating system" (it isn't, but that's the phrase I use to describe the dozen or so lines of what this actually is — and if you don't nitpick, it's technically true), written for the **ESP32** family of boards, specifically the **ESP32-S3**, to drive a display and provide the functionality of the most basic OS.

Under the hood:
- a task manager
- a "kernel" (kernel by name, not by definition — but that's beside the point)
- a setup script that pulls in all the necessary files and runs a file manager
- as a bonus, there's currently exactly 1 program

If we're being honest, it's something that tries to call itself an OS but keeps faceplanting into harsh reality. The bastard child of **UNIX** and **DOS**.

> **THE AUTHOR IS AN IDIOT WHO HAS NEVER SEEN ANYTHING MORE COMPLEX THAN HTML PAGES!**

Native language is `C++`, with `Lua` stretched over it. Computing power: about 1 fly. Well, what did you expect from a 350-ruble (~$5) board? There's my excuse, sinner that I am.

### Features

Um... well... they exist, they're present.

Apps implemented as of the latest commit:
- file manager

You're also free to gut everything in `data` and swap in your own `.lua` files — just point `main` at the startup file (`run.lua` in the root by default) and use the bindings.

> ⚠️ I don't vouch for debugging in that scenario though (especially with `lvgl`; if anything, render `img` through the custom func, not the standard methods). So if you go down that route, look at the `.h` and `.cpp` files.

Also, my script set is extremely raw and not meant for wide consumption (I'm not writing Windows here — no point in me adding a billion sanity checks). It's more of a base for development or for picking up where I left off.

### Build

**PlatformIO.** All dependencies are in the repo, so nothing needs to be downloaded (most of them are patched, by the way).

Uploading is standard:
```bash
pio run --target upload
pio run --target uploadfs
```

Later on, for optimization, you can upload files over FTP — BUT ONLY IN 1 STREAM (that path was fully debugged and verified, so use something like FileZilla with the appropriate settings).

To do that, you need to hand control back to loop (break out of any while or for and let the script finish). In my firmware this is done through a GUI item called pelzigerFemj (don't ask — all the names in it are placeholders).

### Point of this crap

There isn't one. 0. null. nil. !point. ~point. -point. point * (-1). -(point ^ [convert to utf-16, add them up, convert back to decimal]).

That said, you can still make use of a bunch of implemented solutions (30% of which I stole from someone... but also from GitHub).

### Hardware

· Board: ESP32-S3 DevKitC-1 N16R8 (hope I didn't mix up the letters: 16 flash, 8 psram). Technically any board from the ESP32-S3 family with USB host support will do, but ideally no less than 2 MB of PSRAM (about ~50% is left in the SRAM heap).
· Display: 128x160 ST7789S. Take any, BUT everything is tailored to my size.
· Keyboard: any USB keyboard with an adapter into the onboard port (I have 2) / to the external port.

⚠️ If you're using the same board as me, solder the jumper on the bottom side, otherwise 5 V won't reach USB — but then you can't plug both ports into a PC at the same time (apparently there'll be fireworks). That's for the onboard port. If it's the external one, solder the other jumper to feed 5 V to the corresponding pin.

Without a keyboard my system doesn't work — only custom scripts do.

### Screenshots

...


---

## License

MIT
