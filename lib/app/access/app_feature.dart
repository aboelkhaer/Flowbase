import 'package:flowbase/exports.dart';

/// Menu sections. Every tenant feature belongs to exactly one.
enum AppSection {
  organization(AppStrings.sectionOrganization),
  hr(AppStrings.sectionHr),
  operations(AppStrings.sectionOperations),
  quality(AppStrings.sectionQuality),
  finance(AppStrings.sectionFinance),
  integrations(AppStrings.sectionIntegrations);

  const AppSection(this.title);

  final String title;
}

/// Modules a tenant can subscribe to, keyed by the values of `features`
/// returned by `/mobile/login`, `/mobile/permissions`, and bootstrap.
///
/// Never infer these from the plan name: tenants can pick keys one by one.
enum AppFeature {
  /// Always present. Means account and organization, not "all modules".
  users('users', AppSection.organization),
  attendance('attendance', AppSection.hr),
  salaries('salaries', AppSection.hr),
  complaints('complaints', AppSection.hr),
  programs('programs', AppSection.operations),
  messages('messages', AppSection.operations),
  teamPerformance('team_performance', AppSection.operations),
  tasks('tasks', AppSection.operations),
  reports('reports', AppSection.operations),
  salesTargets('sales_targets', AppSection.operations),
  crm('crm', AppSection.operations),
  errors('errors', AppSection.quality),
  customerService('customer_service', AppSection.quality),
  qualityReviews('quality_reviews', AppSection.quality),

  /// No dedicated mobile screen yet; never open an empty module for it.
  transactions('transactions', AppSection.finance),
  multiBranchManagement('multi_branch_management', AppSection.organization),

  /// Enterprise only.
  fitexpert('fitexpert', AppSection.integrations);

  const AppFeature(this.key, this.section);

  final String key;
  final AppSection section;

  /// Keys added on the backend after this build are ignored.
  static AppFeature? fromKey(String key) {
    for (final feature in values) {
      if (feature.key == key) return feature;
    }
    return null;
  }
}
