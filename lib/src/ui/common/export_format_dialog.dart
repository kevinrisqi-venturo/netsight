import 'package:netsight/src/model/export_format.dart';
import 'package:netsight/src/model/translation.dart';
import 'package:netsight/src/ui/common/context_ext.dart';
import 'package:netsight/src/ui/common/netsight_general_dialog.dart';
import 'package:netsight/src/ui/common/theme.dart';
import 'package:material_ui/material_ui.dart';

class ExportFormatDialog extends StatelessWidget {
  const ExportFormatDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.i18n(TranslationKey.exportFormatDialogTitle)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            context.i18n(TranslationKey.exportFormatCancel),
            style: const TextStyle(color: NetSightAppTheme.grey),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(ExportFormat.txt),
          child: Text(
            context.i18n(TranslationKey.exportFormatTxt),
            style: const TextStyle(color: NetSightAppTheme.lightRed),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(ExportFormat.har),
          child: Text(
            context.i18n(TranslationKey.exportFormatHar),
            style: const TextStyle(color: NetSightAppTheme.lightRed),
          ),
        ),
      ],
    );
  }

  static Future<ExportFormat?> show(BuildContext context) {
    return NetSightGeneralDialog.showNetSightDialog<ExportFormat>(
      context: context,
      builder: (_) => const ExportFormatDialog(),
    );
  }
}
