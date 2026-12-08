import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../utils/constants.dart';
import 'bounce_tap.dart';
import 'shimmer_box.dart';

class ProductCard extends StatefulWidget {
  final Product product;
  final bool isFavorite;
  final bool isLoading;
  final VoidCallback? onFavoriteToggle;
  final VoidCallback? onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    this.isFavorite = false,
    this.isLoading = false,
    this.onFavoriteToggle,
    this.onAddToCart,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _zoomed = false;

  Future<bool> _onSwipe(DismissDirection direction) async {
    widget.onFavoriteToggle?.call();
    return false;
  }

  void _toggleZoom() {
    setState(() {
      _zoomed = !_zoomed;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return _buildShimmer();
    }

    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final p = widget.product;

    return Dismissible(
      key: ValueKey('swipe_${p.id}'),
      direction: DismissDirection.horizontal,
      confirmDismiss: _onSwipe,
      background: _swipeBackground(scheme, Alignment.centerLeft),
      secondaryBackground: _swipeBackground(scheme, Alignment.centerRight),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: _toggleZoom,
                child: ClipRect(
                  child: Container(
                    color: scheme.secondaryContainer,
                    child: AnimatedScale(
                      scale: _zoomed ? 1.6 : 1.0,
                      duration: AppConstants.animation,
                      curve: Curves.easeInOut,
                      child: Icon(
                        p.icon,
                        size: 72,
                        color: scheme.onSecondaryContainer,
                        semanticLabel: p.name,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.name, style: textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    p.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '${p.price} грн',
                        style: textTheme.titleMedium?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Tooltip(
                        message: widget.isFavorite
                            ? 'Прибрати з обраного'
                            : 'Додати в обране',
                        child: BounceTap(
                          onTap: widget.onFavoriteToggle,
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              widget.isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: scheme.error,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Tooltip(
                        message: 'Додати в кошик',
                        child: BounceTap(
                          onTap: widget.onAddToCart,
                          child: CircleAvatar(
                            radius: 18,
                            backgroundColor: scheme.primary,
                            child: Icon(
                              Icons.add_shopping_cart,
                              size: 18,
                              color: scheme.onPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _swipeBackground(ColorScheme scheme, Alignment alignment) {
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(AppConstants.radius),
      ),
      child: Icon(
        widget.isFavorite ? Icons.heart_broken : Icons.favorite,
        color: scheme.onTertiaryContainer,
        size: 36,
      ),
    );
  }

  Widget _buildShimmer() {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: ShimmerBox(height: double.infinity)),
            SizedBox(height: 12),
            ShimmerBox(height: 18, width: 140),
            SizedBox(height: 8),
            ShimmerBox(height: 14),
            SizedBox(height: 8),
            ShimmerBox(height: 22, width: 80),
          ],
        ),
      ),
    );
  }
}
