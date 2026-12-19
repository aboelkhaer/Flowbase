import 'package:flowbase/exports.dart';

/// Compact gradient header for feature pages.
class FeatureHero extends StatelessWidget {
  const FeatureHero({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.trailing,
    this.showBack = true,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final Widget? trailing;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final canPop = Navigator.of(context).canPop();

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: AppDecorations.brandHeroGradient(context),
        borderRadius: AppDecorations.heroBottomBorderRadius,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.22),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(8.w, 2.h, 12.w, 28.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (showBack && canPop)
                    IconButton(
                      tooltip: MaterialLocalizations.of(
                        context,
                      ).backButtonTooltip,
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                      ),
                      onPressed: () => Navigator.of(context).maybePop(),
                    )
                  else
                    SizedBox(width: 8.w),
                  const Spacer(),
                  ?trailing,
                ],
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(12.w, 2.h, 8.w, 0),
                child: Row(
                  children: [
                    if (icon != null) ...[
                      Container(
                        width: 48.r,
                        height: 48.r,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(14.r),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.18),
                          ),
                        ),
                        child: Icon(icon, color: Colors.white, size: 24.r),
                      ),
                      SizedBox(width: 14.w),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.4,
                              height: 1.15,
                            ),
                          ),
                          if (subtitle case final text?) ...[
                            SizedBox(height: 6.h),
                            Text(
                              text,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.white.withValues(alpha: 0.78),
                                height: 1.35,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Scaffold with a branded hero and a clear gap before the body — content
/// never sits on the hero's curved edge.
class FeatureScaffold extends StatelessWidget {
  const FeatureScaffold({
    super.key,
    required this.title,
    required this.body,
    this.subtitle,
    this.icon,
    this.trailing,
    this.floatingActionButton,
    this.showBack = true,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final Widget? trailing;
  final Widget body;
  final Widget? floatingActionButton;
  final bool showBack;

  /// Space between the hero curve and the first body content.
  static double bodyTopGap(BuildContext context) => 20.h;

  @override
  Widget build(BuildContext context) {
    // Shell tabs inflate MediaQuery.padding.bottom for the floating dock;
    // honor it here so list content and FABs never sit under the nav.
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: AppDecorations.screenBg(context),
      floatingActionButton: floatingActionButton == null
          ? null
          : Padding(
              padding: EdgeInsets.only(bottom: bottomInset),
              child: floatingActionButton,
            ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FeatureHero(
            title: title,
            subtitle: subtitle,
            icon: icon,
            trailing: trailing,
            showBack: showBack,
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                top: bodyTopGap(context),
                bottom: bottomInset,
              ),
              child: MediaQuery.removePadding(
                context: context,
                removeBottom: true,
                child: body,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
