const double kUsdToIdr = 16000;

String formatRupiah(double usd) {
  final value = (usd * kUsdToIdr).round();
  final s = value.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp $buf';
}