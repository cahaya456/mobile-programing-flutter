import 'package:flutter/material.dart';
import 'produk_detail.dart';

class ProdukForm extends StatefulWidget {
  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  // Controller untuk input
  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Produk')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            _textboxKodeProduk(),
            SizedBox(height: 10),
            _textboxNamaProduk(),
            SizedBox(height: 10),
            _textboxHargaProduk(),
            SizedBox(height: 20),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }

  _textboxKodeProduk() {
    return TextField(
      controller: _kodeProdukTextboxController,
      decoration: InputDecoration(labelText: "Kode Produk"),
    );
  }

  _textboxNamaProduk() {
    return TextField(
      controller: _namaProdukTextboxController,
      decoration: InputDecoration(labelText: "Nama Produk"),
    );
  }

  _textboxHargaProduk() {
    return TextField(
      controller: _hargaProdukTextboxController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: "Harga Produk"),
    );
  }

  _tombolSimpan() {
    return ElevatedButton(
      child: Text('Simpan'),
      onPressed: () {
        String kode_produk = _kodeProdukTextboxController.text;
        String nama_produk = _namaProdukTextboxController.text;
        int harga = int.tryParse(_hargaProdukTextboxController.text) ?? 0;

        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeProduk: kode_produk,
              namaProduk: nama_produk,
              harga: harga,
            ),
          ),
        );
      },
    );
  }
}