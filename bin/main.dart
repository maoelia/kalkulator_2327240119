import 'dart:io';
import 'kalkulator.dart';

void main() {
  var kalkulator = Kalkulator();
  bool ulangProgram = true;

  while(ulangProgram) {
    double? bil1, bil2;

    //input bil pertama
    while (bil1 == null){
      stdout.write("Masukkan bil 1 =");
      var input = stdin.readLineSync();
      //(input ?? "") mencegah trypase menerima selain variabel cth.double,isi sesuai var, jika tidk hasil ttp null
      bil1 = double.tryParse(input?.trim() ?? "");
      if(bil1 == null) {
        print("Nilai input tidak valid!");
      }
    }

    //input bil kedua
    while (bil2 == null){
      stdout.write("Masukkan bil 2 =");
      var input = stdin.readLineSync();
      //(input ?? "") mencegah trypase menerima selain variabel cth.double,isi sesuai var, jika tidk hasil ttp null
      bil2 = double.tryParse(input?.trim() ?? "");
      if(bil2 == null) {
        print("Nilai input tidak valid!");
      }
    }

    print("\nPilih Operasi =");
    print("[1] Tambah");
    print("[2] Kurang");
    print("[3] Kali");
    print("[4] Bagi");

    stdout.write("Masukkan pilihan (1/2/3/4) =");
    var pilihan = stdin.readLineSync();

    double hasil;
    try{
      switch (pilihan){
        case "1":
          hasil = kalkulator.tambah(bil1, bil2);
          print("Hasil = $hasil");
          break;
        case "2":
          hasil = kalkulator.kurang(bil1, bil2);
          print("Hasil = $hasil");
          break;
        case "3":
          hasil = kalkulator.kali(bil1, bil2);
          print("Hasil = $hasil");
          break;
        case "4":
          hasil = kalkulator.bagi(bil1, bil2);
          print("Hasil = $hasil");
          break;
        default:
          print("Pilihan Tidak Tersedia!");
          break;
      }
    } catch (e){
      print("Terjadi eror: $e");
    }

    stdout.write("\nApakah Anda Ingin Mengulang Program? (Y/T) =");
    //stdin.readLineSync(), membaca jawaban dr user
    var ulang= stdin.readLineSync();
    if (ulang == null || ulang.toUpperCase() != "Y"){
      ulangProgram = false;
      print("Program Selesai!");
    }
  }
}
