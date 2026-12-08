import 'package:material_ui/material_ui.dart';

import '../utils/app_scope.dart';
import '../utils/constants.dart';
import '../widgets/animated_counter.dart';
import '../widgets/profile_widget.dart';
import 'products_screen.dart';
import 'profile_screen.dart';
import 'showcase_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  static const _titles = ['Головна', 'Товари', 'Профіль', 'Віджети'];
  static const _icons = [
    Icons.home_outlined,
    Icons.storefront_outlined,
    Icons.person_outline,
    Icons.widgets_outlined,
  ];
  static const _selectedIcons = [
    Icons.home,
    Icons.storefront,
    Icons.person,
    Icons.widgets,
  ];

  Widget _page() {
    switch (_index) {
      case 1:
        return const ProductsScreen();
      case 2:
        return const ProfileScreen();
      case 3:
        return const ShowcaseScreen();
      default:
        return const _HomeTab();
    }
  }

  void _select(int index) {
    setState(() {
      _index = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final wide = MediaQuery.sizeOf(context).width >= AppConstants.desktopWidth;

    final content = AnimatedSwitcher(
      duration: AppConstants.animation,
      child: KeyedSubtree(key: ValueKey(_index), child: _page()),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_index]),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Tooltip(
              message: 'Кошик',
              child: Badge(
                isLabelVisible: state.cartItemsCount > 0,
                label: Text('${state.cartItemsCount}'),
                child: const Icon(Icons.shopping_cart),
              ),
            ),
          ),
        ],
      ),
      body: wide
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: _index,
                  onDestinationSelected: _select,
                  labelType: NavigationRailLabelType.all,
                  destinations: [
                    for (var i = 0; i < _titles.length; i++)
                      NavigationRailDestination(
                        icon: Icon(_icons[i]),
                        selectedIcon: Icon(_selectedIcons[i]),
                        label: Text(_titles[i]),
                      ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: content),
              ],
            )
          : content,
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: _select,
              destinations: [
                for (var i = 0; i < _titles.length; i++)
                  NavigationDestination(
                    icon: Icon(_icons[i]),
                    selectedIcon: Icon(_selectedIcons[i]),
                    label: _titles[i],
                  ),
              ],
            ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final user = state.currentUser;
    final textTheme = Theme.of(context).textTheme;
    final greeting = user == null ? 'Вітаю!' : 'Вітаю, ${user.name}!';

    return ListView(
      padding: const EdgeInsets.all(AppConstants.padding),
      children: [
        Text(greeting, style: textTheme.headlineSmall),
        const SizedBox(height: 4),
        const Text('Це демо застосунок з власними віджетами.'),
        const SizedBox(height: 16),
        if (user != null) ProfileWidget(user: user, isCompact: true),
        const SizedBox(height: 16),
        const AnimatedCounter(maxValue: 10),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.favorite),
            title: Text('Обраних товарів: ${state.favoriteProducts.length}'),
            subtitle: Text('У кошику: ${state.cartItemsCount}'),
          ),
        ),
      ],
    );
  }
}
