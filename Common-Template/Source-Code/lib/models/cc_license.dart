class CcLicense {
  const CcLicense({
    required this.id,
    required this.code,
    required this.name,
    required this.tagline,
    required this.summary,
    required this.elements,
    required this.allowsCommercial,
    required this.allowsDerivatives,
    required this.requiresShareAlike,
    required this.requiresAttribution,
    required this.permissions,
    required this.conditions,
    required this.limitations,
    required this.idealFor,
    required this.legalUrl,
  });

  final String id;
  final String code;
  final String name;
  final String tagline;
  final String summary;
  final List<String> elements;
  final bool allowsCommercial;
  final bool allowsDerivatives;
  final bool requiresShareAlike;
  final bool requiresAttribution;
  final List<String> permissions;
  final List<String> conditions;
  final List<String> limitations;
  final List<String> idealFor;
  final String legalUrl;
}
