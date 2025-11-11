import 'package:get/get.dart';
import '../presentation/views/HomeScreen.dart';


class AppRoutes {
  static const home = '/';

  static final pages = [
    GetPage(name: home, page: () => const HomeScreen()),
  ];
}
