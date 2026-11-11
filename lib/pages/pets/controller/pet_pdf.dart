import 'package:flutter/foundation.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/pet_format.dart';
import 'package:smart_pet_care/common/utils/constants.dart';

// same blue as AppColors.primaryElement (light) , a PDF is always light
const _primary = PdfColor.fromInt(0xFF3D3DD8);
const _muted = PdfColor.fromInt(0xFF666666);
const _line = PdfColor.fromInt(0xFFDDDDDD);

// "Milo the Corgi!" -> "Milo_the_Corgi" , safe as a file name
String pdfFileName(String name) {
  String safe = name
      .replaceAll(RegExp(r'[^\w一-鿿-]+'), '_')
      .replaceAll(RegExp(r'^_+|_+$'), '');
  return safe.isEmpty ? 'pet' : safe;
}

// Noto Sans (+ Noto Sans SC for Chinese) from Google Fonts , cached by printing after the first time
// offline the first time : the built-in font , Chinese letters will be missing
Future<pw.ThemeData> _theme() async {
  try {
    final regular = await PdfGoogleFonts.notoSansRegular();
    final bold = await PdfGoogleFonts.notoSansBold();
    final chinese = await PdfGoogleFonts.notoSansSCRegular();
    return pw.ThemeData.withFont(
      base: regular,
      bold: bold,
      fontFallback: [chinese],
    );
  } catch (e) {
    if (kDebugMode) {
      print("Load pdf fonts failed: $e");
    }
    return pw.ThemeData.base();
  }
}

Future<pw.ImageProvider?> _photo(String? url) async {
  if (url == null || url.isEmpty) return null;
  try {
    return await networkImage(AppConstants.fileUrl(url));
  } catch (e) {
    if (kDebugMode) {
      print("Load pet photo for pdf failed: $e");
    }
    return null;
  }
}

// A4 : pet profile + vaccination records , in the app's language
Future<Uint8List> buildPetPdf(
  PetItem pet,
  List<VaccinationItem> vaccinations,
) async {
  final theme = await _theme();
  final photo = await _photo(pet.photo_url);
  String date(DateTime? value) => value == null ? "-" : formatFullDate(value);

  final details = <(String, String)>[
    (tr.species, speciesLabel(pet.species)),
    (tr.breed, (pet.breed ?? "").isEmpty ? "-" : pet.breed!),
    (tr.gender, genderLabel(pet.gender)),
    (tr.birthday, date(pet.dobDate)),
    (tr.age, pet.dob == null ? "-" : pet.ageText),
    (tr.weight, pet.weight_kg == null ? "-" : weightText(pet.weight_kg!)),
  ];

  final doc = pw.Document(title: pet.name, author: tr.appTitle);
  doc.addPage(
    pw.MultiPage(
      theme: theme,
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(40),
      footer: (context) => pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            tr.pdfGenerated(formatFullDate(DateTime.now())),
            style: const pw.TextStyle(fontSize: 9, color: _muted),
          ),
          pw.Text(
            "${context.pageNumber} / ${context.pagesCount}",
            style: const pw.TextStyle(fontSize: 9, color: _muted),
          ),
        ],
      ),
      build: (context) => [
        pw.Text(
          tr.appTitle.toUpperCase(),
          style: pw.TextStyle(
            fontSize: 10,
            color: _primary,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          tr.petProfile,
          style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 20),
        pw.Row(
          children: [
            if (photo != null) ...[
              pw.ClipOval(
                child: pw.Image(
                  photo,
                  width: 90,
                  height: 90,
                  fit: pw.BoxFit.cover,
                ),
              ),
              pw.SizedBox(width: 20),
            ],
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    pet.name ?? "",
                    style: pw.TextStyle(
                      fontSize: 26,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    [
                      speciesLabel(pet.species),
                      pet.breed,
                    ].where((s) => s != null && s.isNotEmpty).join(" · "),
                    style: const pw.TextStyle(fontSize: 13, color: _muted),
                  ),
                ],
              ),
            ),
          ],
        ),
        pw.SizedBox(height: 20),
        // details , two columns
        pw.Table(
          border: const pw.TableBorder(
            horizontalInside: pw.BorderSide(color: _line, width: 0.5),
            top: pw.BorderSide(color: _line, width: 0.5),
            bottom: pw.BorderSide(color: _line, width: 0.5),
          ),
          columnWidths: const {
            0: pw.FlexColumnWidth(1),
            1: pw.FlexColumnWidth(2),
          },
          children: [
            for (var (label, value) in details)
              pw.TableRow(
                children: [
                  _cell(label, color: _muted),
                  _cell(value, bold: true),
                ],
              ),
          ],
        ),
        pw.SizedBox(height: 28),
        pw.Text(
          tr.vaccinationRecords,
          style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 10),
        if (vaccinations.isEmpty)
          pw.Text(
            tr.noVaccinations,
            style: const pw.TextStyle(fontSize: 11, color: _muted),
          )
        else
          pw.Table(
            border: const pw.TableBorder(
              horizontalInside: pw.BorderSide(color: _line, width: 0.5),
              bottom: pw.BorderSide(color: _line, width: 0.5),
            ),
            columnWidths: const {
              0: pw.FlexColumnWidth(2.2),
              1: pw.FlexColumnWidth(2),
              2: pw.FlexColumnWidth(2),
              3: pw.FlexColumnWidth(3),
            },
            children: [
              pw.TableRow(
                decoration: const pw.BoxDecoration(
                  color: PdfColor.fromInt(0xFFEFEFFB),
                ),
                children: [
                  _cell(tr.vaccine, bold: true),
                  _cell(tr.dateGiven, bold: true),
                  _cell(tr.nextDue, bold: true),
                  _cell(tr.notes, bold: true),
                ],
              ),
              for (var v in vaccinations)
                pw.TableRow(
                  children: [
                    _cell(v.vaccine ?? ""),
                    _cell(date(v.dateGiven)),
                    _cell(date(v.nextDue)),
                    _cell((v.notes ?? "").isEmpty ? "-" : v.notes!),
                  ],
                ),
            ],
          ),
      ],
    ),
  );
  return doc.save();
}

pw.Widget _cell(String text, {bool bold = false, PdfColor? color}) {
  return pw.Padding(
    padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 7),
    child: pw.Text(
      text,
      style: pw.TextStyle(
        fontSize: 11,
        color: color,
        fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
      ),
    ),
  );
}
