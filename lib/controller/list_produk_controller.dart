import 'package:project_pas/models/produk_model.dart';
import 'package:get/get.dart';

class ListProdukController extends GetxController {

  final List<ProdukModel> produkAwal = [

  ProdukModel(
    namaProduk: "Nasi Goreng Spesial",
    harga: 15000,
    deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk",
    image: "lib/assets/nasi_goreng.jpg",
  ),

  ProdukModel(
    namaProduk: "Ayam Bakar Madu",
    harga: 35000,
    deskripsi: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.",
    image: "lib/assets/ayam_bakar.jpg",
  ),

  ProdukModel(
    namaProduk: "Sate Ayam Madura",
    harga: 30000,
    deskripsi: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
    image: "lib/assets/sate_ayam_madura.jpg",
  ),

  ProdukModel(
    namaProduk: "Mie Ayam Bakso",
    harga: 13000,
    deskripsi: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
    image: "lib/assets/mie_ayam_bakso.jpg",
  ),

  ProdukModel(
    namaProduk: "Es Teh Manis Jumbo",
    harga: 3000,
    deskripsi: "Minuman teh melati segar dengan gula asli dan es batu kristal.",
    image: "lib/assets/es_teh.jpg",
  ),
].obs;

late RxList<ProdukModel> listProduk =
    produkAwal.toList().obs;

  Future<void> refreshProduk() async {
  await Future.delayed(const Duration(milliseconds: 500));
  listProduk.assignAll(produkAwal);
}
}