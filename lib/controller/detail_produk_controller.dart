import 'package:get/get.dart';
//Khusus MTK

class DetailProdukController extends GetxController {
   late String namaProduk;
   late int harga;
   late String deskripsi;
   late String image;
   var hargabayar = 0.0.obs;
   var jumlahmakanan = 0.0.obs;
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

    void hitung(double hargabayar, double jumlahmakanan) {

      double subtotal = hargabayar * jumlahmakanan;
      double ppn = 0.0;
      if (subtotal > 500000 && subtotal < 750000) {
         ppn = subtotal * 0.02;
      } else if (subtotal > 750000 && subtotal < 1000000) {
         ppn = subtotal * 0.03;
      } else if (subtotal > 1000000) {
         ppn = subtotal * 0.04;
      }
      // double ppn = subtotal * 0.05;
      // double totalbayar = subtotal + ppn;
      double totalbayar = subtotal + ppn;
      hasilhitung.value = totalbayar;
  }
}