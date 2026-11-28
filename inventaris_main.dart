import 'package:flutter/material.dart';
import 'package:projek_1/displayDataCRUD/data_model.dart';

void main() {
  runApp(DataCRUD());
}

//Halaman Utama
class DataCRUD extends StatelessWidget {
  const DataCRUD({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inventaris Barang',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 18, 176, 216),
        ),
        useMaterial3: true,
      ),
      home: DataBarang(),
    );
  }
}

//Halaman Data Siswa
class DataBarang extends StatefulWidget {
  const DataBarang({super.key});

  @override
  State<DataBarang> createState() => _DataBarangState();
}

class _DataBarangState extends State<DataBarang> {
  final _formKey = GlobalKey<FormState>();

  //menyimoan data barang sementara
  final List<Barang> _daftarBarang = [];

  //Controller
  final TextEditingController ctrlKodeBarang = TextEditingController();
  final TextEditingController ctrlNamaBarang = TextEditingController();
  final TextEditingController ctrlKategori = TextEditingController();
  final TextEditingController ctrlJumlah = TextEditingController();
  final TextEditingController ctrlKondisi = TextEditingController();
  final TextEditingController ctrlLokasi = TextEditingController();
  final TextEditingController ctrlHargaSatuan = TextEditingController();
  final TextEditingController ctrlTanggalMasuk = TextEditingController();

  @override
  void dispose() {
    //3. Dispose Controller
    ctrlKodeBarang.dispose();
    ctrlNamaBarang.dispose();
    ctrlKategori.dispose();
    ctrlJumlah.dispose();
    ctrlKondisi.dispose();
    ctrlLokasi.dispose();
    ctrlHargaSatuan.dispose();
    ctrlTanggalMasuk.dispose();
    super.dispose();
  }

  //fungsi membersihan form
  void resetForm() {
    ctrlKodeBarang.clear();
    ctrlNamaBarang.clear();
    ctrlKategori.clear();
    ctrlJumlah.clear();
    ctrlKondisi.clear();
    ctrlLokasi.clear();
    ctrlHargaSatuan.clear();
    ctrlTanggalMasuk.clear();
  }

  //Create dan Update
  void tampilForm(int? index) {
    resetForm();

    //jika index ada, berarti UPDATE
    if (index != null) {
      final barang = _daftarBarang[index];
      ctrlKodeBarang.text = barang.kodeBarang;
      ctrlNamaBarang.text = barang.namaBarang;
      ctrlKategori.text = barang.kategori;
      ctrlJumlah.text = barang.jumlah.toString();
      ctrlKondisi.text = barang.kondisi;
      ctrlLokasi.text = barang.lokasi;
      ctrlHargaSatuan.text = barang.hargaSatuan.toString();
      ctrlTanggalMasuk.text = barang.tanggalMasuk;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            index == null ? 'Tambah Data Barang' : 'Edit Data Barang',
          ),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: ctrlKodeBarang,
                    decoration: InputDecoration(
                      labelText: 'Kode Barang',
                      prefixIcon: Icon(Icons.qr_code_2),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kode barang tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: ctrlNamaBarang,
                    decoration: InputDecoration(
                      labelText: 'Nama Barang',
                      prefixIcon: Icon(Icons.inventory),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama barang tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: ctrlKategori,
                    decoration: InputDecoration(
                      labelText: 'Kategori',
                      prefixIcon: Icon(Icons.category),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kategori barang tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: ctrlJumlah,
                    decoration: InputDecoration(
                      labelText: 'Jumlah Barang',
                      prefixIcon: Icon(Icons.format_list_numbered_sharp),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Jumlah barang tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: ctrlKondisi,
                    decoration: InputDecoration(
                      labelText: 'Kondisi Barang',
                      prefixIcon: Icon(Icons.fact_check),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kondisi barang tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: ctrlLokasi,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Lokasi Barang',
                      prefixIcon: Icon(Icons.location_on),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Lokasi barang tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: ctrlHargaSatuan,
                    decoration: InputDecoration(
                      labelText: 'Harga Satuan',
                      prefixIcon: Icon(Icons.payments),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Harga satuan barang tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: ctrlTanggalMasuk,
                    decoration: InputDecoration(
                      labelText: 'Tanggal Masuk',
                      prefixIcon: Icon(Icons.calendar_today),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Tanggal masuk tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                //Validasi form
                if (!_formKey.currentState!.validate()) {
                  return;
                  // Simpan data
                }
                setState(() {
                  final barangBaru = Barang(
                    kodeBarang: ctrlKodeBarang.text.trim(),
                    namaBarang: ctrlNamaBarang.text.trim(),
                    kategori: ctrlKategori.text.trim(),
                    jumlah: int.tryParse(ctrlJumlah.text.trim()) ?? 0,
                    kondisi: ctrlKondisi.text.trim(),
                    lokasi: ctrlLokasi.text.trim(),
                    hargaSatuan: int.tryParse(ctrlHargaSatuan.text.trim()) ?? 0,
                    tanggalMasuk: ctrlTanggalMasuk.text.trim(),
                  );
                  if (index == null) {
                    //tambah data (Create)
                    _daftarBarang.add(barangBaru);
                  } else {
                    //ubah data (Update)
                    _daftarBarang[index] = barangBaru;
                  }
                });

                Navigator.pop(dialogContext);
              },
              child: Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  //delete data
  void hapusData(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Hapus Data'),
          content: Text('Apakah Anda yakin ingin menghapus data ini?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  _daftarBarang.removeAt(index);
                });
                Navigator.pop(dialogContext);
              },
              child: Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 182, 212, 252),
      appBar: AppBar(
        title: const Text('InvenTrack - Inventaris Barang'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 182, 212, 252),
      ),
      body: _daftarBarang.isEmpty
          ? Center(child: Text('Tidak ada data barang'))
          : ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: _daftarBarang.length,
              itemBuilder: (context, index) {
                final barang = _daftarBarang[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(child: Icon(Icons.shopping_cart)),
                            SizedBox(width: 12),
                            Expanded(child: Text(barang.kodeBarang)),
                            IconButton(
                              tooltip: 'Edit',
                              onPressed: () {
                                tampilForm(index);
                              },
                              icon: Icon(Icons.edit, color: Colors.orange),
                            ),
                            IconButton(
                              tooltip: 'Hapus',
                              onPressed: () {
                                hapusData(index);
                              },
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                        Divider(),
                        _itemDetail('Nama Barang', barang.namaBarang),
                        _itemDetail('Kategori Barang', barang.kategori),
                        _itemDetail('Jumlah Barang', barang.jumlah.toString()),
                        _itemDetail('Kondisi Barang', barang.kondisi),
                        _itemDetail('Lokasi Barang', barang.lokasi),
                        _itemDetail(
                          'Harga Satuan',
                          barang.hargaSatuan.toString(),
                        ),
                        _itemDetail('Tanggal Masuk', barang.tanggalMasuk),
                      ],
                    ),
                  ),
                );
              },
            ),
      //tombol tambah data
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => tampilForm(null),
        label: Text('Tambah Data'),
        icon: Icon(Icons.add),
      ),
    );
  }
}

//widget menampilkan detail data barang
Widget _itemDetail(String label, String value) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 125, child: Text('$label:')),
        Expanded(child: Text(value)),
      ],
    ),
  );
}
