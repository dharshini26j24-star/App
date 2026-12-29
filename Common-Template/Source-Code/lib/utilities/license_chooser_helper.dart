import '../models/cc_license.dart';

class LicenseChooserHelper {
  LicenseChooserHelper._();

  /// Recommends the exact Creative Commons license based on creator preferences.
  static CcLicense recommendLicense({
    required List<CcLicense> allLicenses,
    required bool requireAttribution,
    required bool allowCommercial,
    required bool allowDerivatives,
    required bool requireShareAlike,
  }) {
    if (!requireAttribution) {
      return allLicenses.firstWhere((l) => l.id == 'cc0');
    }

    if (allowCommercial && allowDerivatives && !requireShareAlike) {
      return allLicenses.firstWhere((l) => l.id == 'cc-by');
    }
    if (allowCommercial && allowDerivatives && requireShareAlike) {
      return allLicenses.firstWhere((l) => l.id == 'cc-by-sa');
    }
    if (allowCommercial && !allowDerivatives) {
      return allLicenses.firstWhere((l) => l.id == 'cc-by-nd');
    }
    if (!allowCommercial && allowDerivatives && !requireShareAlike) {
      return allLicenses.firstWhere((l) => l.id == 'cc-by-nc');
    }
    if (!allowCommercial && allowDerivatives && requireShareAlike) {
      return allLicenses.firstWhere((l) => l.id == 'cc-by-nc-sa');
    }
    return allLicenses.firstWhere((l) => l.id == 'cc-by-nc-nd');
  }

  /// Generates a clean TASL (Title, Author, Source, License) attribution string.
  static String buildAttribution({
    required String title,
    required String author,
    required String sourceUrl,
    required CcLicense license,
  }) {
    final safeTitle = title.trim().isEmpty ? 'Untitled Work' : title.trim();
    final safeAuthor = author.trim().isEmpty ? 'Unknown Creator' : author.trim();
    final safeSource = sourceUrl.trim().isEmpty ? '' : ' ($sourceUrl)';

    if (license.id == 'cc0') {
      return '"$safeTitle" by $safeAuthor$safeSource is marked with ${license.code} '
          '(${license.legalUrl}). No rights reserved.';
    }

    return '"$safeTitle" by $safeAuthor$safeSource is licensed under '
        '${license.code} 4.0 (${license.legalUrl}).';
  }
}
