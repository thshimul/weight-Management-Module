
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';

class PdfViewerPage extends StatefulWidget {
  final String assetPath;

  const PdfViewerPage({
    super.key,
    required this.assetPath,
  });

  @override
  State<PdfViewerPage> createState() => _PdfViewerPageState();
}

class _PdfViewerPageState extends State<PdfViewerPage> {
  String? localPath;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadPdf();
  }

  Future<void> _loadPdf() async {
    final bytes = await rootBundle.load(widget.assetPath);
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/${widget.assetPath.split('/').last}');
    await file.writeAsBytes(bytes.buffer.asUint8List());

    setState(() {
      localPath = file.path;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    /// ✅ FORCE PDF TO START FROM TOP
    return SizedBox.expand(
      child: PDFView(
        filePath: localPath!,
        enableSwipe: true,
        swipeHorizontal: false,
        autoSpacing: true,
        pageSnap: true,
      ),
    );
  }
}


// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_pdfview/flutter_pdfview.dart';
// import 'package:path_provider/path_provider.dart';
//
// class PdfViewerPage extends StatefulWidget {
//   final String assetPath;
//
//   const PdfViewerPage({
//     super.key,
//     required this.assetPath,
//   });
//
//   @override
//   State<PdfViewerPage> createState() => _PdfViewerPageState();
// }
//
// class _PdfViewerPageState extends State<PdfViewerPage> {
//   String? localPath;
//   bool loading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadPdf();
//   }
//
//   Future<void> _loadPdf() async {
//     final bytes = await rootBundle.load(widget.assetPath);
//     final dir = await getTemporaryDirectory();
//     final file = File('${dir.path}/${widget.assetPath.split('/').last}');
//     await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
//
//     setState(() {
//       localPath = file.path;
//       loading = false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (loading) {
//       return const Center(child: CircularProgressIndicator());
//     }
//
//     return PDFView(
//       filePath: localPath!,
//       enableSwipe: true,
//       swipeHorizontal: false,
//       autoSpacing: true,
//       pageSnap: true,
//     );
//   }
// }
