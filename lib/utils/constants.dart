import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../models/user.dart';

class AppConstants {
  static const String appTitle = 'Мої віджети';
  static const double padding = 16;
  static const double radius = 16;
  static const Duration animation = Duration(milliseconds: 300);
  static const Duration loadingDelay = Duration(milliseconds: 1500);
  static const double tabletWidth = 600;
  static const double desktopWidth = 900;
  static const double productCardHeight = 300;
}

const defaultUser = User(
  name: 'Олег Сачук',
  email: 'oleh.sachuk@example.com',
  bio: 'Студент групи AIK43',
);

const products = [
  Product(
    id: 'p1',
    name: 'Навушники',
    description: 'Бездротові навушники з шумозаглушенням',
    price: 2499,
    icon: Icons.headphones,
  ),
  Product(
    id: 'p2',
    name: 'Смарт-годинник',
    description: 'Годинник з пульсометром і GPS',
    price: 3999,
    icon: Icons.watch,
  ),
  Product(
    id: 'p3',
    name: 'Ноутбук',
    description: 'Легкий ноутбук для навчання і роботи',
    price: 28999,
    icon: Icons.laptop,
  ),
  Product(
    id: 'p4',
    name: 'Фотоапарат',
    description: 'Компактна камера для подорожей',
    price: 15999,
    icon: Icons.photo_camera,
  ),
  Product(
    id: 'p5',
    name: 'Колонка',
    description: 'Портативна колонка з захистом від води',
    price: 1799,
    icon: Icons.speaker,
  ),
  Product(
    id: 'p6',
    name: 'Джойстик',
    description: 'Бездротовий джойстик для ігор',
    price: 1299,
    icon: Icons.sports_esports,
  ),
];
