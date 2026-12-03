import 'package:get/get.dart';

//Khusus MTK

class DetailProdukController extends GetxController {
  late String namaProduk;
  late int harga;
  late String deskripsi;
  late String image;
  var subtotal = 0.0.obs;
  var ppn = 0.0.obs;
  var hasilhitung = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    namaProduk = arguments['namaProduk'];
    harga = arguments['harga'];
    deskripsi = arguments['deskripsi'];
    image = arguments['image'];
  }

  void hitung(double hargaSatuan, double jumlah) {
    subtotal.value = hargaSatuan * jumlah;
    ppn.value = hitungPpn(subtotal.value);
    hasilhitung.value = subtotal.value + ppn.value;
  }

  static double hitungPpn(double subtotal) {
    if (subtotal > 1000000) return subtotal * 0.04;
    if (subtotal > 750000) return subtotal * 0.03;
    if (subtotal > 500000) return subtotal * 0.02;
    return 0;
  }
}
