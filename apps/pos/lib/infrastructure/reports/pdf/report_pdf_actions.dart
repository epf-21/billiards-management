import 'dart:typed_data';

import 'package:printing/printing.dart';

abstract final class ReportPdfActions {
  static Future<void> share(Uint8List bytes, String filename) {
    return Printing.sharePdf(bytes: bytes, filename: filename);
  }

  static Future<void> print(Uint8List bytes, String name) {
    return Printing.layoutPdf(name: name, onLayout: (_) async => bytes);
  }
}
