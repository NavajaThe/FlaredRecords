//global_footer.dart

import 'package:flutter/material.dart';
import 'package:flared_records/l10n/app_localizations.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});
  
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      color: Theme.of(context).appBarTheme.backgroundColor, 
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
      alignment: Alignment.center,
      child:  Text(
        '© ${DateTime.now().year} - FlaredRecords - ${l10n.allrightsreserved}',
        style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
      ),
    );
  }
}