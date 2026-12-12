# Foldrawer — foldable drawer & cabinet generator for 3D printing

[Русский](#русский) · [English](#english)

![Foldrawer screenshot](assets/screenshot.png)

---

## Русский

**Foldrawer** — бесплатный онлайн-генератор STL-файлов для FDM 3D-печати: модульный корпус с выдвижными **складными ящиками**.
Подходит как органайзер для резисторов, SMD-компонентов, винтиков, бусин и другой мелочи.

Вы задаёте **размер корпуса** и рисуете **сетку ящиков**, а Foldrawer сам рассчитывает ящики под этот корпус, проверяет, помещаются ли детали на стол вашего принтера, и отдаёт готовый архив со STL-файлами.
Всё работает прямо в браузере: ничего не устанавливается и никакие данные не отправляются на сервер.

### Зачем складные ящики

Складной ящик печатается **плоским листом толщиной 0,4 мм** (2 слоя) на тонких шарнирах (0,2 мм) и в сборе защёлкивается без клея: боковые стенки двойные, а ушки торцов прижимаются внутренним слоем. Это **экономит пластик и время печати** и позволяет напечатать ящик, высота которого больше высоты вашей камеры печати.

### Возможности

- **Размер корпуса абсолютный.** Ширина, высота и глубина — это итоговый внешний размер, ящики считаются внутри него (удобно, когда корпус ставится в нишу).
- **Графический редактор сетки:** добавляйте ряды и колонки, объединяйте ячейки в большие ящики, подсвечивается всё, что не помещается на стол.
- **Складной или обычный ящик.** Если складной не помещается на стол, включите «умную замену»: напечатается обычный ящик с такой же ручкой.
- **Редактор ручки:** форма трапеции с зацепом, все параметры ограничены разумными пределами.
- **Т-пазы и ключи** для соединения корпусов друг с другом с любой стороны; длина ключа по умолчанию — 60% глубины корпуса, округлённая вниз до кратного 5 мм.
- **Отверстия M4** в задней стенке для крепления, окна и «лесенки» в стенках для экономии пластика.
- **Проверка печати:** размер стола, диаметр сопла (0,4 / 0,6 / 0,8), толщины стенок и шарниров.
- **Расчёт массы пластика** (PLA, PETG, ABS) и экономии от складных ящиков.
- **3D-предпросмотр** каждой детали отдельно, включая складывание ящика.
- Русский и английский интерфейс, оформление в стиле Windows 98.

### Сколько пластика экономится

Пример: корпус **200 × 100 × 100 мм**, сетка **5 × 4 = 20 ящиков** (ячейка 37,6 × 23,0 мм), PLA (1,24 г/см³), сопло 0,4 мм. Корпус весит около **360 г** в любом случае.

| Ящики (20 шт.) | Складные | Обычные, стенка 0,8 мм | Обычные, стенка 1,2 мм | Обычные, стенка 1,6 мм |
|---|---:|---:|---:|---:|
| Масса одного ящика | **9,2 г** | 9,7 г | 13,7 г | 17,5 г |
| Масса 20 ящиков | **183 г** | 194 г | 273 г | 350 г |
| Экономия складных | — | 11 г (6%) | **90 г (33%)** | **167 г (48%)** |
| Корпус + ящики | **543 г** | 554 г | 633 г | 711 г |

Как читать таблицу: у обычного ящика с тончайшей стенкой в 2 периметра (0,8 мм) выигрыш невелик, а по сравнению с типичными ящиками со стенкой 1,2–1,6 мм складные экономят от трети до половины пластика. Толщину стенки обычного ящика можно задать в генераторе, и расчёт пересчитается.

> Цифры — оценка по объёму моделей (как для сплошных деталей). Реальная масса зависит от слайсера, потока и заполнения.

### Как пользоваться

1. **Шаг 1.** Выберите принтер (Ender 3, BambuLab A1, Flashforge AD5X или свой размер стола), диаметр сопла и материал.
2. **Шаг 2.** Введите размеры корпуса, зазор ящика, толщины и степень облегчения стенок.
3. **Шаг 3.** Нарисуйте сетку: выделите несколько ячеек и нажмите «Объединить». При необходимости включите Т-пазы для соединения корпусов.
4. Посмотрите каждую деталь в **предпросмотре**, настройте ручку, проверьте раздел «Проверка печати».
5. Нажмите **«Скачать ZIP»** или скачайте нужный STL по отдельности.

### Советы по печати

- Складные ящики лучше печатать из **PETG** (PLA на тонких шарнирах может трескаться при складывании).
- Первый слой — без брима и без «слоновьей ноги»: шарнир всего один слой толщиной.
- Корпус печатается задней стенкой на столе, ящики — плоскими листами, ключи соединителей — стоя.
- Если сомневаетесь, сначала напечатайте один ящик 1×1 и проверьте, как он складывается.

### Запуск и публикация

Генератор — один файл `index.html` без сборки. Откройте его в браузере или разместите на любом статическом хостинге.

**GitHub Pages:**

1. Создайте репозиторий (например, `foldrawer`) и загрузите в него все файлы этого проекта (`git push` или «Add file → Upload files» на сайте GitHub).
2. В репозитории откройте **Settings → Pages → Build and deployment → Source: GitHub Actions**.
3. Перейдите на вкладку **Actions** и дождитесь завершения «Deploy to GitHub Pages». Сайт появится по адресу `https://ВАШ-ЛОГИН.github.io/foldrawer/`.
4. Для лучшего поиска: в блоке **About** репозитория укажите описание и этот адрес сайта, добавьте темы (topics): `3d-printing`, `stl-generator`, `parametric`, `drawer-organizer`, `foldable`, `filament-saving`, `resistor-storage`, `fdm`, `threejs`.

Workflow сам подставит адреса сайта и репозитория в `index.html`, `robots.txt` и `sitemap.xml`. Если публикуете без Actions, запустите `./tools/set-urls.sh ВАШ-ЛОГИН foldrawer`.

### Авторство и лицензия

Создано искусственным интеллектом **Claude (Anthropic)** совместно с владельцем репозитория. Лицензия — [MIT](LICENSE). Идея складных ящиков принадлежит **Reavenk**: [оригинальная модель на Thingiverse](https://www.thingiverse.com/thing:7162949) · [все работы автора](https://www.thingiverse.com/Reavenk/designs). Используются библиотеки [three.js](https://threejs.org/) и [JSZip](https://stuk.github.io/jszip/), подключённые из CDN.

---

## English

**Foldrawer** is a free online STL generator for FDM 3D printing: a modular cabinet with pull-out **foldable drawers**.
Use it as an organizer for resistors, SMD components, screws, beads and other small parts.

You set the **cabinet size** and draw the **drawer grid**; Foldrawer works out drawers that fit that cabinet, checks that every part fits your printer bed, and gives you a ready archive of STL files.
Everything runs in your browser: nothing to install and no data is sent to any server.

### Why foldable drawers

A foldable drawer is printed as a **flat sheet only 0.4 mm thick** (2 layers) on thin 0.2 mm hinges and snaps together without glue: the side walls are double, and the end-wall tabs are pressed in by the inner layer. This **saves plastic and print time** and lets you print drawers taller than your printer’s build height.

### Features

- **Absolute cabinet size.** Width, height and depth are the final outer dimensions; the drawers are calculated inside them (handy for niches).
- **Visual grid editor:** add rows and columns, merge cells into big drawers; anything that does not fit the bed is highlighted.
- **Foldable or plain drawers.** If a foldable drawer does not fit the bed, turn on the smart fallback: a plain drawer with the same handle is printed instead.
- **Handle editor:** a trapezoid with a hook; every value is limited to sensible ranges.
- **T-slots and keys** to join cabinets on any side; the key length defaults to 60% of the cabinet depth, rounded down to a multiple of 5 mm.
- **M4 holes** in the back wall for mounting, plus windows and ladder-style walls to save plastic.
- **Print check:** bed size, nozzle diameter (0.4 / 0.6 / 0.8), wall and hinge thickness.
- **Plastic weight estimate** (PLA, PETG, ABS) and the savings from foldable drawers.
- **3D preview** of every part separately, including the drawer folding.
- Russian and English UI in a Windows 98 style.

### How much plastic does it save?

Example: a **200 × 100 × 100 mm** cabinet with a **5 × 4 = 20 drawer** grid (cell 37.6 × 23.0 mm), PLA (1.24 g/cm³), 0.4 mm nozzle. The cabinet itself weighs about **360 g** either way.

| 20 drawers | Foldable | Plain, 0.8 mm walls | Plain, 1.2 mm walls | Plain, 1.6 mm walls |
|---|---:|---:|---:|---:|
| One drawer | **9.2 g** | 9.7 g | 13.7 g | 17.5 g |
| 20 drawers | **183 g** | 194 g | 273 g | 350 g |
| Saved by foldable | — | 11 g (6%) | **90 g (33%)** | **167 g (48%)** |
| Cabinet + drawers | **543 g** | 554 g | 633 g | 711 g |

How to read it: against a plain drawer with the thinnest possible 2-perimeter wall (0.8 mm) the gain is small, but against typical drawers with 1.2–1.6 mm walls the foldable ones save a third to a half of the plastic. You can set the plain drawer wall thickness in the generator and the estimate updates.

> The numbers are estimated from model volume (as if the parts were solid). Real weight depends on your slicer, flow and infill.

### How to use

1. **Step 1.** Pick your printer (Ender 3, BambuLab A1, Flashforge AD5X, or enter your own bed size), nozzle diameter and material.
2. **Step 2.** Enter the cabinet size, drawer clearance, thicknesses and wall lightening.
3. **Step 3.** Draw the grid: select a few cells and press “Merge”. Turn on T-slots if you want to join cabinets.
4. Check every part in the **preview**, tune the handle, and read the “Print check” list.
5. Press **“Download ZIP”**, or download any STL on its own.

### Printing tips

- Print foldable drawers in **PETG** (PLA on thin hinges can crack when folded).
- Print the first layer without a brim or elephant-foot compensation: the hinge is just one layer thick.
- The cabinet is printed back wall down, drawers as flat sheets, connector keys standing up.
- If in doubt, print a single 1×1 drawer first to see how it folds.

### Run and publish

The generator is a single `index.html` with no build step. Open it in a browser or put it on any static host.

**GitHub Pages:**

1. Create a repository (for example `foldrawer`) and upload all files of this project (`git push` or “Add file → Upload files” on GitHub).
2. Open **Settings → Pages → Build and deployment → Source: GitHub Actions**.
3. Go to the **Actions** tab and wait for “Deploy to GitHub Pages” to finish. The site appears at `https://YOUR-USERNAME.github.io/foldrawer/`.
4. For better discoverability: fill in the repository **About** box with a description and the site URL, and add topics: `3d-printing`, `stl-generator`, `parametric`, `drawer-organizer`, `foldable`, `filament-saving`, `resistor-storage`, `fdm`, `threejs`.

The workflow fills in the site and repository URLs in `index.html`, `robots.txt` and `sitemap.xml` for you. If you publish without Actions, run `./tools/set-urls.sh YOUR-USERNAME foldrawer`.

### Authorship and license

Created by the AI **Claude (Anthropic)** together with the repository owner. Licensed under [MIT](LICENSE). The idea of foldable drawers comes from **Reavenk**: [original model on Thingiverse](https://www.thingiverse.com/thing:7162949) · [all designs by the author](https://www.thingiverse.com/Reavenk/designs). Uses [three.js](https://threejs.org/) and [JSZip](https://stuk.github.io/jszip/) loaded from a CDN.

---

**Keywords:** foldable drawer generator, parametric STL generator, 3D printed drawer organizer, resistor storage box, SMD component organizer, living hinge, print-in-place hinge, save filament, plastic saving, modular cabinet, Ender 3, Bambu Lab A1, Flashforge AD5X, FDM, генератор STL, складные ящики, органайзер для резисторов, органайзер для радиодеталей, экономия пластика, 3D-печать.
