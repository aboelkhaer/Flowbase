import 'package:flowbase/exports.dart';

/// Signed-in shell: tab bodies + persistent floating bottom nav.
class MainShellPage extends StatefulWidget {
  const MainShellPage({super.key});

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  HomeNavTab _tab = HomeNavTab.home;
  var _leaveOpened = false;
  var _walletOpened = false;

  Future<void> _onSelect(HomeNavTab tab) async {
    final access = context.read<SessionCubit>().state.access;
    if (!HomeBottomNav.isAvailable(access, tab)) {
      setState(() => _tab = HomeNavTab.home);
      return;
    }

    final leaveWasOpen = _leaveOpened;
    final walletWasOpen = _walletOpened;
    setState(() {
      _tab = tab;
      if (tab == HomeNavTab.leave) _leaveOpened = true;
      if (tab == HomeNavTab.wallet) _walletOpened = true;
    });

    switch (tab) {
      case HomeNavTab.home:
        break;
      case HomeNavTab.attendance:
        await context.read<PunchCubit>().load(silent: true);
      case HomeNavTab.leave:
        await context.read<VacationsCubit>().load(silent: leaveWasOpen);
      case HomeNavTab.wallet:
        await context.read<WalletCubit>().load(silent: walletWasOpen);
      case HomeNavTab.more:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final access = context.select((SessionCubit cubit) => cubit.state.access);
    final selected = HomeBottomNav.isAvailable(access, _tab)
        ? _tab
        : HomeNavTab.home;
    final media = MediaQuery.of(context);
    final clearance = HomeBottomNav.clearance(context);

    return Scaffold(
      backgroundColor: AppDecorations.screenBg(context),
      extendBody: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          MediaQuery(
            data: media.copyWith(
              padding: media.padding.copyWith(bottom: clearance),
              viewPadding: media.viewPadding.copyWith(bottom: clearance),
            ),
            child: IndexedStack(
              index: switch (selected) {
                HomeNavTab.home => 0,
                HomeNavTab.attendance => 1,
                HomeNavTab.leave => 2,
                HomeNavTab.wallet => 3,
                HomeNavTab.more => 4,
              },
              children: [
                const HomePage(),
                const PunchPage(showBack: false),
                _leaveOpened
                    ? const VacationsPage(showBack: false)
                    : const SizedBox.shrink(),
                _walletOpened
                    ? const WalletPage(showBack: false)
                    : const SizedBox.shrink(),
                const MorePage(),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: HomeBottomNav(
              selected: selected,
              onSelect: _onSelect,
            ),
          ),
        ],
      ),
    );
  }
}
