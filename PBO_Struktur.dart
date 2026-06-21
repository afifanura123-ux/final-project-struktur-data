import 'dart:io';

enum StatusBantuan {
  belumDiterima,
  sudahDiterima,
}

// CLASS INDUK
class Orang {
  String nama;
  String alamat;

  Orang(this.nama, this.alamat);

  void tampilInfo() {
    print("Nama   : $nama");
    print("Alamat : $alamat");
  }
}

// CLASS PENERIMA
class Penerima extends Orang {
  String idPenerima;
  String kategori;

  Penerima(
    this.idPenerima,
    this.kategori,
    String nama,
    String alamat,
  ) : super(nama, alamat);

  @override
  void tampilInfo() {
    print("ID Penerima : $idPenerima");
    print("Kategori    : $kategori");
    super.tampilInfo();
  }
}

// CLASS PETUGAS
class Petugas extends Orang {
  String idPetugas;

  Petugas(
    this.idPetugas,
    String nama,
    String alamat,
  ) : super(nama, alamat);

  @override
  void tampilInfo() {
    print("ID Petugas : $idPetugas");
    super.tampilInfo();
  }
}


// CLASS BANTUAN
class Bantuan {
  String jenisBantuan;

  StatusBantuan _status =
      StatusBantuan.belumDiterima;

  Bantuan(this.jenisBantuan);

  StatusBantuan get status => _status;

  void distribusikan() {
    _status =
        StatusBantuan.sudahDiterima;
  }
}

// MAIN
void main() {
  List<Penerima> daftarPenerima = [];
  List<Penerima> antreanBantuan = [];

  Petugas petugas = Petugas(
    "PT01",
    "Budi Santoso",
    "Malang",
  );

  Bantuan bantuan =
      Bantuan("Beras 10 Kg");

  int pilihan;

  do {
    
    print("SISTEM MANAJEMEN DISTRIBUSI BANTUAN SOSIAL");
    print("-------------------------------");
    print("1. Tambah Data Penerima");
    print("2. Tampilkan Data Penerima");
    print("3. Cari Data Penerima");
    print("4. Urutkan Data Penerima");
    print("5. Masukkan Antrean Bantuan");
    print("6. Lihat Antrean Bantuan");
    print("7. Proses Antrean Bantuan");
    print("8. Status Bantuan");
    print("9. Data Petugas");
    print("0. Keluar");

    stdout.write("Pilih Menu : ");
    pilihan =
        int.parse(stdin.readLineSync()!);

    switch (pilihan) {
      case 1:
        tambahPenerima(
          daftarPenerima,
        );
        break;

      case 2:
        tampilPenerima(
          daftarPenerima,
        );
        break;

      case 3:
        cariPenerima(
          daftarPenerima,
        );
        break;

      case 4:
        urutkanPenerima(
          daftarPenerima,
        );
        break;

      case 5:
        masukAntrean(
          daftarPenerima,
          antreanBantuan,
        );
        break;

      case 6:
        tampilAntrean(
          antreanBantuan,
        );
        break;

      case 7:
        prosesAntrean(
          antreanBantuan,
          bantuan,
        );
        break;

      case 8:
        tampilStatus(
          bantuan,
        );
        break;

      case 9:
        print(
            "\n=== DATA PETUGAS ===");
        petugas.tampilInfo();
        break;

      case 0:
        print("Program selesai.");
        break;

      default:
        print(
            "Menu tidak tersedia.");
    }
  } while (pilihan != 0);
}


// TAMBAH DATA
void tambahPenerima(
    List<Penerima> daftarPenerima) {
  stdout.write("ID Penerima : ");
  String id =
      stdin.readLineSync()!;

  stdout.write("Nama : ");
  String nama =
      stdin.readLineSync()!;

  stdout.write("Alamat : ");
  String alamat =
      stdin.readLineSync()!;

  stdout.write("Kategori : ");
  String kategori =
      stdin.readLineSync()!;

  daftarPenerima.add(
    Penerima(
      id,
      kategori,
      nama,
      alamat,
    ),
  );

  print(
      "Data berhasil ditambahkan.");
}


// TAMPIL DATA
void tampilPenerima(
    List<Penerima> daftarPenerima) {
  if (daftarPenerima.isEmpty) {
    print(
        "Data penerima masih kosong.");
    return;
  }

  print("\n=== DATA PENERIMA ===");

  for (var penerima
      in daftarPenerima) {
    penerima.tampilInfo();
    print("----------------");
  }
}

// SEARCHING
void cariPenerima(
    List<Penerima> daftarPenerima) {
  if (daftarPenerima.isEmpty) {
    print("Data kosong.");
    return;
  }

  stdout.write(
      "Masukkan ID Penerima : ");
  String id =
      stdin.readLineSync()!;

  bool ditemukan = false;

  for (var penerima
      in daftarPenerima) {
    if (penerima.idPenerima == id) {
      print("\nData ditemukan");
      penerima.tampilInfo();

      ditemukan = true;
      break;
    }
  }

  if (!ditemukan) {
    print(
        "Data tidak ditemukan.");
  }
}

// SORTING
void urutkanPenerima(
    List<Penerima> daftarPenerima) {
  if (daftarPenerima.isEmpty) {
    print("Data kosong.");
    return;
  }

  daftarPenerima.sort(
    (a, b) =>
        a.nama.compareTo(b.nama),
  );

  print(
      "Data berhasil diurutkan.");
}

// QUEUE MASUK
void masukAntrean(
  List<Penerima> daftarPenerima,
  List<Penerima> antrean,
) {
  if (daftarPenerima.isEmpty) {
    print(
        "Belum ada data penerima.");
    return;
  }

  stdout.write(
      "Masukkan ID Penerima : ");
  String id =
      stdin.readLineSync()!;

  for (var penerima
      in daftarPenerima) {
    if (penerima.idPenerima == id) {
      antrean.add(penerima);

      print(
          "${penerima.nama} masuk antrean bantuan.");

      return;
    }
  }

  print("Data tidak ditemukan.");
}


// TAMPIL ANTREAN
void tampilAntrean(
    List<Penerima> antrean) {
  if (antrean.isEmpty) {
    print(
        "Antrean masih kosong.");
    return;
  }

  print(
      "\n=== ANTREAN BANTUAN ===");

  for (int i = 0;
      i < antrean.length;
      i++) {
    print(
        "${i + 1}. ${antrean[i].nama}");
  }
}

// QUEUE PROSES
void prosesAntrean(
  List<Penerima> antrean,
  Bantuan bantuan,
) {
  if (antrean.isEmpty) {
    print(
        "Antrean masih kosong.");
    return;
  }

  Penerima penerima =
      antrean.removeAt(0);

  bantuan.distribusikan();

  print(
      "Bantuan diberikan kepada ${penerima.nama}");
}

// STATUS
void tampilStatus(
    Bantuan bantuan) {
  print(
      "\n=== STATUS BANTUAN ===");

  if (bantuan.status ==
      StatusBantuan.sudahDiterima) {
    print(
        "Status : Sudah Diterima");
  } else {
    print(
        "Status : Belum Diterima");
  }
}