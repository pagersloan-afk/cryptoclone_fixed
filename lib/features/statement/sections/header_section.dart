import 'package:pdf/widgets.dart' as pw;

pw.Widget buildHeaderSection() {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(
        "Investors Solution LLC",
        style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
      ),
      pw.SizedBox(height: 4),
      pw.Text("www.igegvault.com", style: const pw.TextStyle(fontSize: 10)),
      pw.Text(
        "2972 Nostrand Ave, Brooklyn, NY 11229",
        style: const pw.TextStyle(fontSize: 10),
      ),
      pw.Text(
        "PO Box 1612, Southampton, NY 11969",
        style: const pw.TextStyle(fontSize: 10),
      ),
      pw.Text(
        "Mobile: (917) 336-2521",
        style: const pw.TextStyle(fontSize: 10),
      ),
      pw.SizedBox(height: 24),
      pw.Text(
        "Loan Statement",
        style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
      ),
      pw.Divider(),
    ],
  );
}
