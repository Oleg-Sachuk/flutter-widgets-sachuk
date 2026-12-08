import 'package:material_ui/material_ui.dart';

import '../models/user.dart';
import '../utils/app_scope.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/profile_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _editProfile(BuildContext context, User user) {
    showDialog<void>(
      context: context,
      builder: (_) => _EditProfileDialog(user: user),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final user = state.currentUser;
    final favorites = state.favoriteProducts;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(AppConstants.padding),
      children: [
        if (user != null)
          ProfileWidget(
            user: user,
            onEditPressed: () => _editProfile(context, user),
          ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: Text('Товарів у кошику: ${state.cartItemsCount}'),
            subtitle: Text('Сума: ${state.cartTotal} грн'),
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerLeft,
          child: CustomButton(
            text: 'Очистити кошик',
            style: CustomButtonStyle.danger,
            icon: const Icon(Icons.delete),
            onPressed: state.cartItemsCount == 0 ? null : state.clearCart,
          ),
        ),
        const SizedBox(height: 24),
        Text('Обрані товари', style: textTheme.titleLarge),
        const SizedBox(height: 8),
        if (favorites.isEmpty) const Text('Поки нічого не обрано'),
        for (final p in favorites)
          Card(
            child: ListTile(
              leading: Icon(p.icon),
              title: Text(p.name),
              subtitle: Text('${p.price} грн'),
              trailing: IconButton(
                tooltip: 'Прибрати з обраного',
                icon: const Icon(Icons.favorite),
                onPressed: () => state.toggleFavorite(p),
              ),
            ),
          ),
      ],
    );
  }
}

class _EditProfileDialog extends StatefulWidget {
  final User user;

  const _EditProfileDialog({required this.user});

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController _name;
  late final TextEditingController _email;
  String? _error;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.user.name);
    _email = TextEditingController(text: widget.user.email);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  void _save() {
    try {
      AppScope.read(context).updateUser(name: _name.text, email: _email.text);
      Navigator.of(context).pop();
    } on ArgumentError catch (e) {
      setState(() {
        _error = e.message.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AlertDialog(
      title: const Text('Редагувати профіль'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            decoration: const InputDecoration(labelText: "Ім'я"),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(_error!, style: TextStyle(color: scheme.error)),
            ),
        ],
      ),
      actions: [
        CustomButton(
          text: 'Скасувати',
          style: CustomButtonStyle.outline,
          onPressed: () => Navigator.of(context).pop(),
        ),
        CustomButton(text: 'Зберегти', onPressed: _save),
      ],
    );
  }
}
