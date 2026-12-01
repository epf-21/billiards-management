import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pos/core/config/app_config.dart';
import 'package:pos/domain/reports/entities/report_close.dart';
import 'package:pos/domain/reports/entities/report_filter.dart';
import 'package:pos/domain/reports/entities/report_sale.dart';
import 'package:pos/domain/reports/entities/report_summary.dart';

abstract final class ReportPdfBuilder {
  static Future<Uint8List> summary(
    ReportSummary summary,
    ReportFilter filter, {
    ReportClose? close,
  }) async {
    final document = pw.Document();
    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        footer: _footer,
        build: (context) => [
          _businessHeader('REPORTE DE OPERACIÓN'),
          pw.SizedBox(height: 8),
          pw.Text(
            '${_date(filter.from)} — ${_date(filter.to)}',
            style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
          ),
          pw.SizedBox(height: 20),
          _section('RESUMEN'),
          _metricRow('Total cobrado', summary.totalCents),
          _metricRow('Tiempo cobrado', summary.timeCents),
          _metricRow('Productos cobrados', summary.productCents),
          _metricRow('Descuentos', summary.discountsCents),
          _metricRow('Ticket promedio', summary.averageTicketCents),
          pw.SizedBox(height: 16),
          _section('MÉTODOS DE PAGO'),
          _metricRow('Efectivo', summary.cashCents),
          _metricRow('QR', summary.qrCents),
          _metricRow('Transferencia', summary.transferCents),
          if (summary.products.isNotEmpty) ...[
            pw.SizedBox(height: 16),
            _section('PRODUCTOS MÁS VENDIDOS'),
            for (final product in summary.products)
              _metricRow(
                '${product.name} · ${product.quantity} u.',
                product.amountCents,
              ),
          ],
          if (close != null) ...[
            pw.SizedBox(height: 16),
            _section('CIERRE DE CAJA'),
            _metricRow('Fondo de apertura', close.openingCents),
            _metricRow('Ingresos', close.incomeCents),
            _metricRow('Retiros', close.withdrawalCents),
            _metricRow('Gastos', close.expenseCents),
            _metricRow('Devoluciones', close.refundCents),
            _metricRow('Efectivo esperado', close.expectedCents),
            if (close.countedCents != null)
              _metricRow('Efectivo contado', close.countedCents!),
            if (close.differenceCents != null)
              _metricRow('Diferencia', close.differenceCents!),
          ],
        ],
      ),
    );
    return document.save();
  }

  static Future<Uint8List> close(ReportClose close) async {
    final document = pw.Document();
    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        footer: _footer,
        build: (context) => [
          _businessHeader('CIERRE DE CAJA'),
          pw.SizedBox(height: 8),
          pw.Text(
            'Turno #${close.shift.id} · ${close.shift.userName}',
            style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
          ),
          pw.Text(
            'Apertura ${_dateTime(close.shift.openedAt)}'
            '${close.shift.closedAt == null ? '' : ' · Cierre ${_dateTime(close.shift.closedAt!)}'}',
            style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
          ),
          pw.SizedBox(height: 20),
          _section('MOVIMIENTOS'),
          _metricRow('Fondo de apertura', close.openingCents),
          _metricRow('Ingresos', close.incomeCents),
          _metricRow('Retiros', close.withdrawalCents),
          _metricRow('Gastos', close.expenseCents),
          _metricRow('Devoluciones', close.refundCents),
          pw.Divider(),
          _metricRow('Efectivo esperado', close.expectedCents, strong: true),
          if (close.countedCents != null)
            _metricRow('Efectivo contado', close.countedCents!, strong: true),
          if (close.differenceCents != null)
            _metricRow('Diferencia', close.differenceCents!, strong: true),
          pw.SizedBox(height: 16),
          _section('COBROS'),
          _metricRow('Efectivo', close.cashCents),
          _metricRow('QR', close.qrCents),
          _metricRow('Transferencia', close.transferCents),
          _metricRow('Tiempo', close.timeCents),
          _metricRow('Productos', close.productCents),
        ],
      ),
    );
    return document.save();
  }

  static Future<Uint8List> sale(ReportSale sale) async {
    final document = pw.Document();
    document.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.roll80,
        margin: const pw.EdgeInsets.all(10),
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Center(
              child: pw.Text(
                AppConfig.businessName,
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.Center(
              child: pw.Text(
                'TICKET DE VENTA #${sale.id}',
                style: const pw.TextStyle(fontSize: 10),
              ),
            ),
            pw.SizedBox(height: 6),
            pw.Text(
              _dateTime(sale.createdAt),
              style: const pw.TextStyle(fontSize: 9),
            ),
            pw.Text(
              'Cajero: ${sale.cashier}',
              style: const pw.TextStyle(fontSize: 9),
            ),
            pw.Divider(),
            for (final item in sale.items) ...[
              pw.Text(item.name, style: const pw.TextStyle(fontSize: 9)),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    '${item.quantity} x ${AppConfig.formatMoney(item.unitPriceCents)}',
                    style: const pw.TextStyle(fontSize: 9),
                  ),
                  pw.Text(
                    AppConfig.formatMoney(item.subtotalCents),
                    style: const pw.TextStyle(fontSize: 9),
                  ),
                ],
              ),
            ],
            pw.Divider(),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'TOTAL',
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  AppConfig.formatMoney(sale.totalCents),
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ],
            ),
            pw.SizedBox(height: 10),
            pw.Center(
              child: pw.Text(
                AppConfig.ticketFooter,
                style: const pw.TextStyle(fontSize: 9),
              ),
            ),
          ],
        ),
      ),
    );
    return document.save();
  }

  static pw.Widget _businessHeader(String title) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          AppConfig.ticketHeader,
          style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
        ),
        pw.Text(
          title,
          style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
        ),
      ],
    );
  }

  static pw.Widget _section(String title) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Text(
        title,
        style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
      ),
    );
  }

  static pw.Widget _metricRow(String label, int cents, {bool strong = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: 10,
              fontWeight: strong ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
          pw.Text(
            AppConfig.formatMoney(cents),
            style: pw.TextStyle(
              fontSize: 10,
              fontWeight: strong ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _footer(pw.Context context) {
    return pw.Align(
      alignment: pw.Alignment.centerRight,
      child: pw.Text(
        '${AppConfig.ticketFooter} · Página ${context.pageNumber}',
        style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
      ),
    );
  }

  static String _date(DateTime value) =>
      DateFormat('dd/MM/yyyy').format(value.toLocal());

  static String _dateTime(DateTime value) =>
      DateFormat('dd/MM/yyyy HH:mm').format(value.toLocal());
}
