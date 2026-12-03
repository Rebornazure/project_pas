import 'package:get/get.dart';
import 'package:project_pas/Pages/login_pages.dart';
import 'package:project_pas/Pages/menu_drawer.dart';
import 'package:project_pas/Pages/detail_produk_page.dart';
import 'package:project_pas/Pages/keranjangbelanja_page.dart';

class Routes {
  static const String login = '/login';
  static const String menudrawer = '/menudrawer';
  static const String detailproduk = '/detailproduk';
  static const String keranjangbelanja = '/keranjangbelanja';

  static final myPages = [
    GetPage(name: login, page: () => LoginPage()),
    GetPage(name: menudrawer, page: () => MenuDrawerPage()),
    GetPage(name: detailproduk, page: () => DetailProdukPage()),
    GetPage(name: keranjangbelanja, page: () => KeranjangBelanjaPage()),
  ];
}
