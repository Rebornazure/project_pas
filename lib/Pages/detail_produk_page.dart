import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_pas/Models/produk_model.dart';
import 'package:project_pas/controller/detail_produk_controller.dart';
import 'package:project_pas/controller/keranjangbelanja_controller.dart';
import 'package:project_pas/components/custom_textfield1.dart';
import 'package:project_pas/components/custom_button1.dart';
import 'package:project_pas/routes.dart';

class DetailProdukPage extends StatelessWidget {
  DetailProdukPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DetailProdukController());
    final keranjang = Get.find<KeranjangBelanjaController>();
    final txtjumlah = TextEditingController();

    int? bacaJumlah() {
      final jumlah = int.tryParse(txtjumlah.text.trim());
      if (jumlah == null || jumlah < 1) {
        Get.snackbar('Jumlah tidak valid', 'Masukkan jumlah minimal 1.');
        return null;
      }
      return jumlah;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Makanan'),
        actions: [
          Obx(
            () => IconButton(
              tooltip: 'Keranjang belanja',
              onPressed: () => Get.toNamed(Routes.keranjangbelanja),
              icon: Badge(
                isLabelVisible: keranjang.jumlahItem > 0,
                label: Text('${keranjang.jumlahItem}'),
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        height: double.infinity,
        color: const Color(0xFFF3E8D5),
        child: SingleChildScrollView(
          child: Align(
            alignment: Alignment.topCenter,
            child: Card(
              color: const Color(0xFFFFFBF5),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      controller.image,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      controller.namaProduk,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Rp ${controller.harga}',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 20),
                    Text('Deskripsi: ${controller.deskripsi}'),
                    const SizedBox(height: 20),
                    Container(
                      margin: const EdgeInsets.all(10),
                      child: CustomTextfield(
                        hint: 'Masukkan Jumlah',
                        txtController: txtjumlah,
                        cornerRadius: 10,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.add_shopping_cart),
                          label: const Text('Tambahkan ke Keranjang'),
                          onPressed: () {
                            final jumlah = bacaJumlah();
                            if (jumlah == null) return;
                            keranjang.tambahProduk(
                              ProdukModel(
                                namaProduk: controller.namaProduk,
                                harga: controller.harga,
                                deskripsi: controller.deskripsi,
                                image: controller.image,
                              ),
                              jumlah,
                            );
                            Get.snackbar(
                              'Keranjang diperbarui',
                              '$jumlah ${controller.namaProduk} ditambahkan.',
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: CustomButton(
                        text: 'Hitung Total Harga Menu',
                        onPressed: () {
                          final jumlah = bacaJumlah();
                          if (jumlah == null) return;
                          controller.hitung(
                            controller.harga.toDouble(),
                            jumlah.toDouble(),
                          );
                          Get.dialog(
                            Dialog(
                              backgroundColor: const Color(0xFFFFFBF5),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(25),
                                child: Obx(
                                  () => Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Text(
                                        'Rincian Pembayaran',
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 15),
                                      Text('Menu: ${controller.namaProduk}'),
                                      Text(
                                        'Harga satuan: ${KeranjangBelanjaController.rupiah(controller.harga)}',
                                      ),
                                      Text('Jumlah: $jumlah'),
                                      const SizedBox(height: 10),
                                      Text(
                                        'Subtotal: ${KeranjangBelanjaController.rupiah(controller.subtotal.value)}',
                                      ),
                                      Text(
                                        'PPN: ${KeranjangBelanjaController.rupiah(controller.ppn.value)}',
                                      ),
                                      const Divider(height: 24),
                                      Text(
                                        'Total: ${KeranjangBelanjaController.rupiah(controller.hasilhitung.value)}',
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                          onPressed: () => Get.back(),
                                          child: const Text('Tutup'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
