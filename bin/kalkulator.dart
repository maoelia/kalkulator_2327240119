class Kalkulator {
  double bil1;
  double bil2;

  Kalkulator(this.bil1, this.bil2);

  double tambah(double bil1, double bil2) => bil1 + bil2;
  double kurang(double bil1, double bil2) => bil1 - bil2;
  double kali(double bil1, double bil2) => bil1 * bil2;
  double bagi(double bil1, double bil2) {
    if(bil2 == 0) throw Exception("Eror: tidak bisa bagi dengan 0!");
    return bil1/bil2;
  }
}