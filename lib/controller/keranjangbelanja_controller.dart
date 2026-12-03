import 'package:get/get.dart';
import 'package:project_pas/Models/produk_model.dart';
import 'package:project_pas/controller/detail_produk_controller.dart';

class ItemKeranjang {
  final ProdukModel produk;
  final RxInt jumlah;

  ItemKeranjang({required this.produk, required int jumlah})
    : jumlah = jumlah.obs;

  int get subtotal => produk.harga * jumlah.value;
}

class KeranjangBelanjaController extends GetxController {
  final RxList<ItemKeranjang> items = <ItemKeranjang>[].obs;

  int get jumlahItem => items.fold(0, (sum, item) => sum + item.jumlah.value);
  int get subtotal => items.fold(0, (sum, item) => sum + item.subtotal);
  double get ppn => DetailProdukController.hitungPpn(subtotal.toDouble());
  double get total => subtotal + ppn;

  void tambahProduk(ProdukModel produk, int jumlah) {
    final index = items.indexWhere(
      (item) => item.produk.namaProduk == produk.namaProduk,
    );
    if (index == -1) {
      items.add(ItemKeranjang(produk: produk, jumlah: jumlah));
    } else {
      items[index].jumlah.value += jumlah;
      items.refresh();
    }
  }

  void ubahJumlah(ItemKeranjang item, int perubahan) {
    final jumlahBaru = item.jumlah.value + perubahan;
    if (jumlahBaru <= 0) {
      items.remove(item);
      return;
    }
    item.jumlah.value = jumlahBaru;
    items.refresh();
  }

  void hapusProduk(ItemKeranjang item) => items.remove(item);

  static String rupiah(num nilai) {
    final digits = nilai.round().toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
      buffer.write(digits[i]);
    }
    return 'Rp $buffer';
  }
}
