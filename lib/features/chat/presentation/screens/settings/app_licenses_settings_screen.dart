import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:yes_no_app/features/chat/presentation/providers/settings/settings_providers.dart';
import 'package:yes_no_app/features/chat/presentation/widgets/widgets.dart';
import 'package:yes_no_app/features/shared/widgets/shared_widgets.dart';

class AppLicensesSettingsScreen extends StatelessWidget {
  static const String routeName = 'app_licenses';

  const AppLicensesSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AppLicensesProvider(),
          lazy: false,
        ),
      ],
      child: Consumer<AppLicensesProvider>(
        builder: (context, provider, child) {
          return SettingsScaffold(
            title: 'Licencias',
            loading: provider.areLicensesLoading,
            body: [
              CustomList(
                children: provider.licenses.map((LicenseEntry license) {
                  return CustomListItem(
                    label: license.packages.join(', '),
                    icon: Icons.book_outlined,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => _LicensePage(license),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _LicensePage extends StatelessWidget {
  final LicenseEntry license;

  const _LicensePage(this.license);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('License details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: license.paragraphs.map((parragraph) {
            return Text(parragraph.text);
          }).toList(),
        ),
      ),
    );
  }
}
