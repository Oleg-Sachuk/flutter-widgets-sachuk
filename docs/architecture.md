# Архітектура застосунку

## Структура

```mermaid
flowchart TD
    main[main.dart<br>MobileWidgetsApp] --> scope[AppScope<br>InheritedNotifier]
    state[(AppState<br>ChangeNotifier)] --> scope
    scope --> app[MaterialApp<br>AppThemes]
    app --> home[HomeScreen<br>навігація]
    home --> tab1[Головна]
    home --> tab2[ProductsScreen]
    home --> tab3[ProfileScreen]
    home --> tab4[ShowcaseScreen]
    tab2 --> card[ProductCard]
    tab3 --> profile[ProfileWidget]
    tab1 --> counter[AnimatedCounter]
    tab4 --> button[CustomButton]
    models[models<br>User, Product] -.-> state
    consts[utils/constants.dart<br>тестові дані] -.-> state
```

Шари:

1. models містить незмінні класи даних User і Product.
2. utils містить стан AppState, доступ до нього AppScope, константи і теми.
3. widgets містить власні віджети. Вони не знають про AppState, отримують дані через параметри і повідомляють про дії через колбеки.
4. screens збирає екрани з віджетів і з'єднує їх зі станом через AppScope.of(context).

## Потік стану: додавання в кошик

```mermaid
sequenceDiagram
    actor U as Користувач
    participant C as ProductCard
    participant S as ProductsScreen
    participant A as AppState
    participant H as HomeScreen AppBar
    U->>C: натискає кнопку кошика
    C->>S: onAddToCart()
    S->>A: addToCart(product)
    A->>A: cartItemsCount++, cartTotal += price
    A-->>H: notifyListeners()
    H->>H: Badge показує нову кількість
    S->>U: SnackBar додано в кошик
```

## Потік стану: обране

```mermaid
sequenceDiagram
    actor U as Користувач
    participant C as ProductCard
    participant A as AppState
    participant P as ProfileScreen
    U->>C: свайп картки або натиск на серце
    C->>A: onFavoriteToggle, toggleFavorite(product)
    A->>A: створює новий список обраних
    A-->>C: notifyListeners(), іконка серця змінюється
    A-->>P: список обраних у профілі оновлюється
```

## Потік стану: редагування профілю

```mermaid
flowchart LR
    edit[Кнопка Редагувати] --> dialog[Діалог з TextField]
    dialog --> save[Зберегти]
    save --> check{updateUser<br>перевірка}
    check -- помилка --> err[ArgumentError<br>текст помилки в діалозі]
    check -- добре --> update[новий User через copyWith]
    update --> notify[notifyListeners]
    notify --> ui[ProfileWidget і Головна оновлюються]
```

## Дерево віджетів

```mermaid
flowchart TD
    A[MobileWidgetsApp] --> B[AppScope]
    B --> C[MaterialApp]
    C --> D[HomeScreen]
    D --> E[Scaffold]
    E --> F[AppBar + Badge кошика]
    E --> G[AnimatedSwitcher]
    E --> H[NavigationBar або NavigationRail]
    G --> I[ProductsScreen]
    I --> J[FilterChip]
    I --> K[GridView]
    K --> L[ProductCard]
    L --> M[Dismissible]
    M --> N[Card]
    N --> O[AnimatedScale з іконкою товару]
    N --> P[BounceTap серце]
    N --> Q[BounceTap кошик]
    L --> R[ShimmerBox під час завантаження]
    G --> S[ProfileScreen]
    S --> T[ProfileWidget]
    T --> U[CustomButton]
    G --> V[Головна]
    V --> W[AnimatedCounter]
    W --> X[ProgressRing CustomPaint]
    W --> Y[BounceTap плюс і мінус]
```

## Дані (API контракт)

Сервера немає, дані беруться з файлу lib/utils/constants.dart.

User

| Поле | Тип | Опис |
|---|---|---|
| name | String | Ім'я і прізвище |
| email | String | Пошта |
| bio | String | Короткий опис, може бути порожнім |

Product

| Поле | Тип | Опис |
|---|---|---|
| id | String | Унікальний код товару |
| name | String | Назва |
| description | String | Опис |
| price | int | Ціна в гривнях |
| icon | IconData | Іконка замість фото |

Методи AppState

| Метод | Що робить |
|---|---|
| toggleFavorite(product) | Додає товар в обране або прибирає з нього |
| addToCart(product) | Збільшує кількість у кошику і суму |
| clearCart() | Очищає кошик |
| updateUser(name, email) | Змінює профіль, кидає ArgumentError якщо ім'я порожнє або email невірний |
