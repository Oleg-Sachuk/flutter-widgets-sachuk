import 'package:material_ui/material_ui.dart';

import '../utils/app_scope.dart';
import '../utils/constants.dart';
import '../widgets/animated_counter.dart';
import '../widgets/custom_button.dart';
import '../widgets/product_card.dart';
import '../widgets/profile_widget.dart';

class ShowcaseScreen extends StatefulWidget {
  const ShowcaseScreen({super.key});

  @override
  State<ShowcaseScreen> createState() => _ShowcaseScreenState();
}

class _ShowcaseScreenState extends State<ShowcaseScreen> {
  CustomButtonStyle _style = CustomButtonStyle.primary;
  bool _loading = false;
  bool _withIcon = true;
  bool _compact = false;
  double _maxValue = 10;
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final user = state.currentUser ?? defaultUser;
    final product = products.first;
    final title = Theme.of(context).textTheme.titleLarge;

    return ListView(
      padding: const EdgeInsets.all(AppConstants.padding),
      children: [
        Text('CustomButton', style: title),
        // Приклад:
        // CustomButton(
        //   text: 'Купити',
        //   style: CustomButtonStyle.primary,
        //   icon: const Icon(Icons.shopping_cart),
        //   isLoading: false,
        //   onPressed: () {},
        // )
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final s in CustomButtonStyle.values)
              ChoiceChip(
                label: Text(s.name),
                selected: _style == s,
                onSelected: (_) {
                  setState(() {
                    _style = s;
                  });
                },
              ),
          ],
        ),
        SwitchListTile(
          title: const Text('isLoading'),
          value: _loading,
          onChanged: (v) {
            setState(() {
              _loading = v;
            });
          },
        ),
        SwitchListTile(
          title: const Text('icon'),
          value: _withIcon,
          onChanged: (v) {
            setState(() {
              _withIcon = v;
            });
          },
        ),
        Center(
          child: CustomButton(
            text: 'Натиснуто $_taps',
            style: _style,
            isLoading: _loading,
            icon: _withIcon ? const Icon(Icons.touch_app) : null,
            onPressed: () {
              setState(() {
                _taps++;
              });
            },
          ),
        ),
        const Divider(height: 40),
        Text('ProfileWidget', style: title),
        // Приклад:
        // ProfileWidget(
        //   user: const User(name: 'Олег Сачук', email: 'oleh@example.com'),
        //   isCompact: true,
        //   onEditPressed: () {},
        // )
        SwitchListTile(
          title: const Text('isCompact'),
          value: _compact,
          onChanged: (v) {
            setState(() {
              _compact = v;
            });
          },
        ),
        ProfileWidget(user: user, isCompact: _compact),
        const Divider(height: 40),
        Text('AnimatedCounter', style: title),
        // Приклад:
        // AnimatedCounter(
        //   initialValue: 0,
        //   maxValue: 10,
        //   animationDuration: const Duration(milliseconds: 300),
        //   onChanged: (value) {},
        // )
        const SizedBox(height: 8),
        Text('maxValue: ${_maxValue.round()}'),
        Slider(
          value: _maxValue,
          min: 5,
          max: 50,
          divisions: 9,
          label: '${_maxValue.round()}',
          onChanged: (v) {
            setState(() {
              _maxValue = v;
            });
          },
        ),
        AnimatedCounter(maxValue: _maxValue.round()),
        const Divider(height: 40),
        Text('ProductCard', style: title),
        // Приклад:
        // ProductCard(
        //   product: products.first,
        //   isFavorite: false,
        //   onFavoriteToggle: () {},
        //   onAddToCart: () {},
        // )
        const SizedBox(height: 8),
        SizedBox(
          height: AppConstants.productCardHeight,
          child: ProductCard(
            product: product,
            isFavorite: state.isFavorite(product),
            onFavoriteToggle: () => state.toggleFavorite(product),
            onAddToCart: () => state.addToCart(product),
          ),
        ),
      ],
    );
  }
}
