import 'package:flowbase/exports.dart';

/// Primary shell tabs. [more] is a full screen module directory.
enum HomeNavTab { home, attendance, leave, wallet, more }

class _HomeNavItem {
  const _HomeNavItem({
    required this.id,
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final HomeNavTab id;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// Floating dock shared by the main shell tabs.
class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  final HomeNavTab selected;
  final ValueChanged<HomeNavTab> onSelect;

  /// Space to keep scroll content / FABs clear of the floating dock.
  static double clearance(BuildContext context) =>
      68.h + 28.h + MediaQuery.paddingOf(context).bottom;

  static List<_HomeNavItem> _itemsFor(UserAccess access) {
    final items = <_HomeNavItem>[
      const _HomeNavItem(
        id: HomeNavTab.home,
        label: AppStrings.navHome,
        icon: Icons.home_outlined,
        selectedIcon: Icons.home_rounded,
      ),
    ];

    if (_visible(access, AppRoutes.punch)) {
      items.add(
        const _HomeNavItem(
          id: HomeNavTab.attendance,
          label: AppStrings.navAttendance,
          icon: Icons.fingerprint_outlined,
          selectedIcon: Icons.fingerprint_rounded,
        ),
      );
    }

    if (_visible(access, AppRoutes.vacations)) {
      items.add(
        const _HomeNavItem(
          id: HomeNavTab.leave,
          label: AppStrings.navLeave,
          icon: Icons.beach_access_outlined,
          selectedIcon: Icons.beach_access_rounded,
        ),
      );
    }

    if (_visible(access, AppRoutes.wallet)) {
      items.add(
        const _HomeNavItem(
          id: HomeNavTab.wallet,
          label: AppStrings.navWallet,
          icon: Icons.account_balance_wallet_outlined,
          selectedIcon: Icons.account_balance_wallet_rounded,
        ),
      );
    }

    items.add(
      const _HomeNavItem(
        id: HomeNavTab.more,
        label: AppStrings.navMore,
        icon: Icons.apps_outlined,
        selectedIcon: Icons.apps_rounded,
      ),
    );
    return items;
  }

  static bool _visible(UserAccess access, String route) => AppModules.all.any(
    (module) => module.route == route && module.isVisibleTo(access),
  );

  static bool isAvailable(UserAccess access, HomeNavTab tab) {
    return switch (tab) {
      HomeNavTab.home || HomeNavTab.more => true,
      HomeNavTab.attendance => _visible(access, AppRoutes.punch),
      HomeNavTab.leave => _visible(access, AppRoutes.vacations),
      HomeNavTab.wallet => _visible(access, AppRoutes.wallet),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final access = context.select((SessionCubit cubit) => cubit.state.access);
    final items = _itemsFor(access);

    return ColoredBox(
      color: Colors.transparent,
      child: SafeArea(
        top: false,
        minimum: EdgeInsets.fromLTRB(16.w, 0, 16.w, 10.h),
        child: Material(
          color: Colors.transparent,
          child: Container(
            height: 68.h,
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: Color.lerp(
                theme.colorScheme.surface,
                theme.colorScheme.primary,
                isDark ? 0.12 : 0.04,
              ),
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(
                color: Color.lerp(
                  AppDecorations.border(context),
                  theme.colorScheme.primary,
                  isDark ? 0.28 : 0.14,
                )!,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.08),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
                BoxShadow(
                  color: theme.colorScheme.primary.withValues(
                    alpha: isDark ? 0.12 : 0.08,
                  ),
                  blurRadius: 18,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                for (final item in items)
                  Expanded(
                    child: _NavSlot(
                      item: item,
                      selected: item.id == selected,
                      onTap: () => onSelect(item.id),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavSlot extends StatefulWidget {
  const _NavSlot({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final _HomeNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_NavSlot> createState() => _NavSlotState();
}

class _NavSlotState extends State<_NavSlot> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selected = widget.selected;
    final accent = theme.colorScheme.primary;
    final muted = AppDecorations.muted(context);

    return Tooltip(
      message: widget.item.label == AppStrings.navMore
          ? AppStrings.allTools
          : widget.item.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed ? 0.92 : 1,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            margin: EdgeInsets.symmetric(horizontal: 2.w),
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: selected
                  ? accent.withValues(alpha: 0.16)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(18.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  child: Icon(
                    selected ? widget.item.selectedIcon : widget.item.icon,
                    key: ValueKey(selected),
                    size: 22.r,
                    color: selected ? accent : muted,
                  ),
                ),
                SizedBox(height: 4.h),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 180),
                  style: (theme.textTheme.labelSmall ?? const TextStyle())
                      .copyWith(
                        color: selected ? accent : muted,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                        fontSize: 10.sp,
                        height: 1.1,
                      ),
                  child: Text(
                    widget.item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
