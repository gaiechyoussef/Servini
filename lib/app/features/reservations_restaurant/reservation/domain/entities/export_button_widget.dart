import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/config/images/app_images.dart';

import 'export_utils.dart';

/// A simple button that exports reservation statistics to an Excel file.
///
/// Usage:
/// ```dart
/// ExportExcelButton(fileName: 'reservation_stats.xlsx')
/// ```
class ExportExcelButton extends StatefulWidget {
  final String? fileName;
  final String? label;

  const ExportExcelButton({super.key, this.fileName, this.label});

  @override
  State<ExportExcelButton> createState() => _ExportExcelButtonState();
}

class _ExportExcelButtonState extends State<ExportExcelButton> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: _isLoading ? null : _onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(12),
        minimumSize: const Size(40, 40),
      ),
      child: _isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : SvgPicture.asset(
              AppImages.excelIconPath,
              width: 30,
              height: 30,
            ),
    );
  }

  Future<void> _onPressed() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final path =
          await exportReservationStatsToExcel(fileName: widget.fileName);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Excel sauvegardé: $path')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Échec de l\'export: $e')),
      );
    } finally {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
    }
  }
}
