import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../utils/app_scope.dart';
import '../utils/constants.dart';
import '../widgets/product_card.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  bool _loading = true;
  bool _onlyFavorites = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(AppConstants.loadingDelay, () {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  int _columns(double width) {
    if (width >= AppConstants.desktopWidth) {
      return 3;
    }
    if (width >= AppConstants.tabletWidth) {
      return 2;
    }
    return 1;
  }

  void _addToCart(BuildContext context, Product product) {
    AppScope.read(context).addToCart(product);
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('${product.name} додано в кошик'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final List<Product> items = _onlyFavorites
        ? products.where(state.isFavorite).toList()
        : products;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: FilterChip(
            label: const Text('Тільки обрані'),
            selected: _onlyFavorites,
            onSelected: (value) {
              setState(() {
                _onlyFavorites = value;
              });
            },
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Text('Свайп картки вліво або вправо додає товар в обране'),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (!_loading && items.isEmpty) {
                return const Center(child: Text('Обраних товарів поки немає'));
              }
              return GridView.builder(
                padding: const EdgeInsets.all(AppConstants.padding),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _columns(constraints.maxWidth),
                  mainAxisExtent: AppConstants.productCardHeight,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: _loading ? 4 : items.length,
                itemBuilder: (context, i) {
                  if (_loading) {
                    return ProductCard(product: products[i], isLoading: true);
                  }
                  final p = items[i];
                  return ProductCard(
                    key: ValueKey(p.id),
                    product: p,
                    isFavorite: state.isFavorite(p),
                    onFavoriteToggle: () => state.toggleFavorite(p),
                    onAddToCart: () => _addToCart(context, p),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
