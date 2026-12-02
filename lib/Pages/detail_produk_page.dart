import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_pas/controller/detail_produk_controller.dart';
import 'package:project_pas/components/custom_textfield1.dart';
import 'package:project_pas/components/custom_button1.dart';

class DetailProdukPage extends StatelessWidget {
  DetailProdukPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DetailProdukController());
    final TextEditingController txtjumlah = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Detail Makanan")),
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
                      "Rp ${controller.harga}",
                      style: const TextStyle(fontSize: 18, color: Color.fromARGB(255, 0, 0, 0)),
                    ),
                    const SizedBox(height: 20),
                    Text("Deskripsi: ${controller.deskripsi}"),
                    const SizedBox(height: 20),
                    Container(
                      margin: const EdgeInsets.all(10),
                      child: CustomTextfield(
                        hint: 'Masukkan Jumlah',
                        txtController: txtjumlah,
                        cornerRadius: 10,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: CustomButton(
                        text: 'Hitung Total Harga Menu',
                        onPressed: () {
                          if (txtjumlah.text.isEmpty) {
                            Get.snackbar(
                              'Error',
                              'Jumlah makanan harus diisi',
                              snackPosition: SnackPosition.BOTTOM,
                            );
                            return;
                          }

                          controller.hitung(
                            double.parse(controller.harga.toString()),
                            double.parse(txtjumlah.text),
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
                                      Text(
                                        'Menu: ${controller.namaProduk}',
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                      Text(
                                        'Jumlah: ${txtjumlah.text}',
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                      const SizedBox(height: 15),
                                      Text(
                                        'Total: Rp ${controller.hasilhitung.value}',
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          color: Color.fromARGB(255, 0, 0, 0),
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