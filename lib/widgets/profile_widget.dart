import 'package:material_ui/material_ui.dart';

import '../models/user.dart';
import '../utils/constants.dart';
import 'custom_button.dart';

class ProfileWidget extends StatelessWidget {
  final User user;
  final VoidCallback? onEditPressed;
  final bool isCompact;

  const ProfileWidget({
    super.key,
    required this.user,
    this.onEditPressed,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isCompact) {
      return _buildCompact(context);
    }
    return _buildExpanded(context);
  }

  Widget _avatar(BuildContext context, double radius) {
    final scheme = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: radius,
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      child: Text(
        user.initials,
        style: TextStyle(fontSize: radius * 0.8, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildCompact(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: ListTile(
        leading: _avatar(context, 22),
        title: Text(user.name, style: textTheme.titleMedium),
        subtitle: Text(user.email),
        trailing: onEditPressed == null
            ? null
            : IconButton(
                tooltip: 'Редагувати',
                icon: const Icon(Icons.edit),
                onPressed: onEditPressed,
              ),
      ),
    );
  }

  Widget _buildExpanded(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.padding),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= AppConstants.tabletWidth;
            final align = wide ? TextAlign.start : TextAlign.center;

            final info = Column(
              crossAxisAlignment:
                  wide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(user.name,
                    style: textTheme.headlineSmall, textAlign: align),
                const SizedBox(height: 4),
                Text(user.email, style: textTheme.bodyLarge, textAlign: align),
                if (user.bio.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(user.bio, style: textTheme.bodyMedium, textAlign: align),
                ],
                if (onEditPressed != null) ...[
                  const SizedBox(height: 12),
                  CustomButton(
                    text: 'Редагувати',
                    style: CustomButtonStyle.outline,
                    icon: const Icon(Icons.edit),
                    onPressed: onEditPressed,
                  ),
                ],
              ],
            );

            if (wide) {
              return Row(
                children: [
                  _avatar(context, 48),
                  const SizedBox(width: 24),
                  Expanded(child: info),
                ],
              );
            }
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _avatar(context, 48),
                const SizedBox(height: 16),
                info,
              ],
            );
          },
        ),
      ),
    );
  }
}
