/// Extension method pada tipe int untuk memformat harga Rupiah (Chapter 2 - Extensions).
extension CurrencyFormatting on int {
  String toRupiah() {
    final digits = toString();
    final buffer = StringBuffer();
    int counter = 0;

    for (int i = digits.length - 1; i >= 0; i--) {
      buffer.write(digits[i]);
      counter++;
      if (counter == 3 && i != 0) {
        buffer.write('.');
        counter = 0;
      }
    }

    final formatted = buffer.toString().split('').reversed.join();
    return 'Rp $formatted';
  }
}
