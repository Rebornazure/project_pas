import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_pas/controller/keranjangbelanja_controller.dart';

class KeranjangBelanjaPage extends StatelessWidget {
  KeranjangBelanjaPage({super.key});

  final KeranjangBelanjaController controller =
      Get.find<KeranjangBelanjaController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang Belanja')),
      backgroundColor: const Color(0xFFF3E8D5),
      body: Obx(() {
        if (controller.items.isEmpty) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_cart_outlined, size: 72, color: Colors.brown),
                SizedBox(height: 12),
                Text('Keranjang masih kosong', style: TextStyle(fontSize: 18)),
                SizedBox(height: 4),
                Text('Pilih makanan dari halaman Home.'),
              ],
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: controller.items.length,
                itemBuilder: (context, index) {
                  final item = controller.items[index];
                  return Card(
                    color: const Color(0xFFFFFBF5),
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(item.produk.image,
                                width: 76, height: 76, fit: BoxFit.cover),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.produk.namaProduk,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold, fontSize: 16)),
                                const SizedBox(height: 4),
                                Text('${KeranjangBelanjaController.rupiah(item.produk.harga)} / porsi'),
                                const SizedBox(height: 4),
                                Text('Subtotal: ${KeranjangBelanjaController.rupiah(item.subtotal)}',
                                    style: const TextStyle(fontWeight: FontWeight.w600)),
                                Row(
                                  children: [
                                    IconButton(
                                      visualDensity: VisualDensity.compact,
                                      onPressed: () => controller.ubahJumlah(item, -1),
                                      icon: const Icon(Icons.remove_circle_outline),
                                    ),
                                    Obx(() => Text('${item.jumlah.value}',
                                        style: const TextStyle(fontWeight: FontWeight.bold))),
                                    IconButton(
                                      visualDensity: VisualDensity.compact,
                                      onPressed: () => controller.ubahJumlah(item, 1),
                                      icon: const Icon(Icons.add_circle_outline),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Hapus dari keranjang',
                            onPressed: () => controller.hapusProduk(item),
                            icon: const Icon(Icons.delete_outline, color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Card(
              margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              color: const Color(0xFFFFFBF5),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    barisTotal('Jumlah porsi', '${controller.jumlahItem}'),
                    barisTotal('Subtotal', KeranjangBelanjaController.rupiah(controller.subtotal)),
                    barisTotal('PPN', KeranjangBelanjaController.rupiah(controller.ppn)),
                    const Divider(height: 20),
                    barisTotal('Total Bayar', KeranjangBelanjaController.rupiah(controller.total), tebal: true),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget barisTotal(String label, String nilai, {bool tebal = false}) {
    final style = TextStyle(
      fontSize: tebal ? 18 : 15,
      fontWeight: tebal ? FontWeight.bold : FontWeight.normal,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(nilai, style: style)],
      ),
    );
  }
}
