# Flutter Widgets: власні віджети і компоненти

Практична робота 5, «Розробка віджетів у Flutter».

Застосунок-вітрина власних віджетів. У ньому є каталог товарів з обраним і кошиком, профіль користувача з редагуванням, анімований лічильник і екран Showcase з усіма варіантами віджетів, параметри яких можна змінювати.

Інтерфейс адаптивний. На телефоні навігація розташована внизу (`NavigationBar`), на широкому екрані збоку (`NavigationRail`). Кількість колонок товарів змінюється від ширини екрана. Світла й темна теми будуються через `ColorScheme.fromSeed` і перемикаються разом із системою.

**Live demo (Flutter Web, GitHub Pages):** https://oleg-sachuk.github.io/flutter-widgets-sachuk/

## Запуск

Потрібно: Flutter SDK 3.16+ (проєкт зібрано на Flutter 3.50, Dart 3.14), Android Studio або VS Code з розширенням Flutter.

```bash
git clone https://github.com/Oleg-Sachuk/flutter-widgets-sachuk.git
cd flutter-widgets-sachuk
flutter pub get
flutter run              # Android-емулятор або пристрій
flutter run -d chrome    # web-версія
```

Перевірка якості та тести:

```bash
flutter analyze
flutter test
flutter test --coverage  # звіт покриття в coverage/lcov.info
```

Збірка:

```bash
flutter build apk --release   # build/app/outputs/flutter-apk/app-release.apk
flutter build web --release --base-href /flutter-widgets-sachuk/
```

Web-збірка опублікована в гілці `gh-pages`, з неї працює GitHub Pages.

## Структура проєкту

```
lib/
├── main.dart                   # MobileWidgetsApp: створює AppState, AppScope, MaterialApp
├── screens/
│   ├── home_screen.dart        # навігація між вкладками, бейдж кошика в AppBar
│   ├── products_screen.dart    # каталог товарів, фільтр, сітка ProductCard
│   ├── profile_screen.dart     # профіль, діалог редагування, список обраного
│   └── showcase_screen.dart    # вітрина всіх віджетів з інтерактивними параметрами
├── widgets/
│   ├── custom_button.dart      # CustomButton + enum CustomButtonStyle
│   ├── product_card.dart       # картка товару
│   ├── profile_widget.dart     # картка профілю
│   ├── animated_counter.dart   # анімований лічильник
│   ├── progress_ring.dart      # кільце прогресу на CustomPaint
│   ├── bounce_tap.dart         # bounce-ефект натискання
│   └── shimmer_box.dart        # shimmer-заглушка під час завантаження
├── models/
│   ├── user.dart               # незмінний User з copyWith
│   └── product.dart            # незмінний Product
└── utils/
    ├── app_state.dart          # AppState extends ChangeNotifier
    ├── app_scope.dart          # AppScope extends InheritedNotifier
    ├── constants.dart          # відступи, радіуси, брейкпоінти, тестові дані
    └── themes.dart             # світла і темна тема
test/
├── widget_test.dart            # сценарії застосунку
├── utils/app_state_test.dart   # логіка стану
└── widgets/                    # тести CustomButton, ProfileWidget, AnimatedCounter
docs/                           # архітектура, design system, скриншоти
```

## Реалізовані віджети

| Віджет | Тип | Що вміє |
|---|---|---|
| `ProfileWidget` | Stateless | Аватар, ім'я, email і опис. Компактний і розгорнутий режими (`isCompact`), кнопка редагування (`onEditPressed`), кольори з теми, адаптивний макет через `LayoutBuilder`. |
| `CustomButton` | Stateless | Стилі `primary`, `secondary`, `danger`, `outline` (`CustomButtonStyle`), необов'язкова іконка, стан завантаження (`isLoading`), неактивний стан без `onPressed`. |
| `AnimatedCounter` | Stateful | `initialValue`, `maxValue`, `animationDuration`, `primaryColor`. Scale-анімація при зміні значення, перехід кольору при досягненні максимуму, кільце прогресу з плавним переходом, bounce-ефект на кнопках плюс і мінус. Контролери звільняються в `dispose()`. |
| `ProductCard` | Stateful | Свайп `Dismissible` додає товар в обране або прибирає з нього, tap-анімація кнопок (`BounceTap`), збільшення картинки при натисканні (`AnimatedScale`), shimmer під час завантаження. |
| `ProgressRing` | Stateless | Кільце прогресу, намальоване через `CustomPainter`. |
| `BounceTap` | Stateful | Обгортка, яка дає пружний ефект натискання будь-якому віджету. |
| `ShimmerBox` | Stateful | Анімована заглушка завантаження на `AnimationController`. |

Для доступності кнопки лічильника й значення мають підписи `Semantics`.

## Стан і архітектура

Простий state management без сторонніх пакетів. `AppState extends ChangeNotifier` зберігає обрані товари, поточного користувача, кількість і суму кошика. Екрани отримують його через `AppScope.of(context)` (`InheritedNotifier`). Віджети з `lib/widgets/` про `AppState` не знають: дані приходять у параметрах, дії повертаються колбеками.

Принципи:
- **Єдине джерело правди:** увесь спільний стан живе в `AppState`.
- **Незмінні оновлення:** `User` і `Product` незмінні, профіль оновлюється через `copyWith`, список обраного щоразу створюється заново.
- **Валідація:** `updateUser` кидає `ArgumentError`, якщо ім'я порожнє або email невірний, і діалог показує текст помилки.

Документація архітектури: [docs/architecture.md](docs/architecture.md). У ній є діаграма архітектури, потоки стану (кошик, обране, редагування профілю), дерево віджетів і API-контракт даних. Діаграми написано в Mermaid, GitHub показує їх прямо на сторінці.

## Design system

Опис кольорових ролей, стилів тексту, відступів і компонентів: [docs/design_system.md](docs/design_system.md).

Макет для Figma: [docs/design_system.svg](docs/design_system.svg), його імпортовано у Figma.

**Figma:** _посилання на файл Figma_

## Тести

- **Віджети:** `CustomButton` (текст, виклик `onPressed`, стан завантаження, стиль outline, іконка), `ProfileWidget` (ім'я, email, ініціали, компактний режим, `onEditPressed`), `AnimatedCounter` (початкове значення, плюс і мінус, обмеження максимумом, `onChanged`).
- **Логіка стану:** `AppState` (обране, кошик і сума, сповіщення слухачів, оновлення профілю й валідація, захист списку обраного від змін ззовні).
- **Сценарії** (`widget_test.dart`): товари з'являються після shimmer, кошик оновлює бейдж, обране працює кнопкою і свайпом, профіль показує користувача й перевіряє ім'я при редагуванні, на вітрині кнопка змінює стиль і рахує натискання.

## Скриншоти

| Головна | Товари | Обране |
|---|---|---|
| ![Головна](docs/page1.png) | ![Товари](docs/goods.png) | ![Обране](docs/goods_favorit.png) |

| Профіль | Редагування профілю | Вітрина віджетів |
|---|---|---|
| ![Профіль](docs/profile.png) | ![Редагування профілю](docs/profile_edit.png) | ![Віджети](docs/widgets.png) |

Web-версія на широкому екрані:

| | |
|---|---|
| ![Web](docs/web.png) | ![Web 2](docs/web2.png) |

## Посилання для здачі

- **Репозиторій:** https://github.com/Oleg-Sachuk/flutter-widgets-sachuk
- **Live demo:** https://oleg-sachuk.github.io/flutter-widgets-sachuk/
- **APK:** https://drive.google.com/file/d/1JkPAZRCK5LMXK3iYHMbUcM0DGxrZJJqa/view?usp=drive_link
- **Відео-демонстрація:** _посилання на YouTube/Vimeo_
- **Figma:** _посилання на файл Figma_
- **Архітектура:** [docs/architecture.md](docs/architecture.md)

## 🤖 Декларація використання ШІ

- **Інструмент:** Claude (Anthropic).
- **Мета використання:** розібратися із сайтом Figma: як створити файл, імпортувати макет design system (`docs/design_system.svg`), де знаходяться потрібні панелі та як поділитися посиланням на файл.
- **Приклади запитів:**
  - «Як імпортувати SVG-файл у Figma і редагувати його як окремі шари?»
  - «Де у Figma налаштовуються кольори, стилі тексту і як поділитися публічним посиланням на файл?»
- **Що увійшло до роботи:** згенерований код до роботи не увійшов. Використано лише пояснення, як працювати з інтерфейсом Figma.
- **Власне доопрацювання:** код застосунку, віджети, тести, документацію (`docs/architecture.md`, `docs/design_system.md`) і макет design system зроблено самостійно. Макет у Figma перевірено вручну на відповідність темі застосунку.
