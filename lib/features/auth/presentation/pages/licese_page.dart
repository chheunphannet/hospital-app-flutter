

import 'package:material_ui/material_ui.dart';

class LicenseView extends StatelessWidget{
  const LicenseView({super.key});
  @override
  Widget build(BuildContext context) {
   return ListTile(
    leading: const Icon(Icons.description_outlined),
    title: const Text('Open source licenses'),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const LicensePage(
          applicationName: 'Your App Name',
          applicationVersion: '1.0.0',
          applicationLegalese: '© 2026 Your Company',
        ),
      ),
    ),
  );
  }
}