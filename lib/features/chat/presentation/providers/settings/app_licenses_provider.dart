import 'package:flutter/foundation.dart';

class AppLicensesProvider extends ChangeNotifier {
  final Stream<LicenseEntry> licenseEntries = LicenseRegistry.licenses;
  final List<LicenseEntry> licenses = [];
  bool areLicensesLoading = true;

  AppLicensesProvider() {
    _loadLicenses();
  }

  Future<void> _loadLicenses() async {
    // Add licenses from a stream.
    final licenseList = await LicenseRegistry.licenses.toList();
    licenses.addAll(licenseList);

    areLicensesLoading = false;
    notifyListeners();
  }
}
