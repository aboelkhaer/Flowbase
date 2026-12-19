import 'package:flowbase/exports.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoOpacity;
  late final Animation<double> _copyOpacity;
  late final Animation<Offset> _copySlide;
  late final Animation<double> _pulse;
  late final Animation<double> _bar;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..forward();

    _logoOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.35, curve: Curves.easeOut),
    );
    _logoScale = Tween<double>(begin: 0.72, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0, 0.45, curve: Curves.easeOutBack),
      ),
    );
    _copyOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.28, 0.62, curve: Curves.easeOut),
    );
    _copySlide = Tween<Offset>(begin: const Offset(0, 0.18), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.28, 0.62, curve: Curves.easeOutCubic),
          ),
        );
    _pulse = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0, end: 1), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 1, end: 0), weight: 1),
    ]).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 1, curve: Curves.easeInOut),
      ),
    );
    _bar = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.45, 1, curve: Curves.easeInOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onState(BuildContext context, SplashState state) {
    switch (state) {
      case SplashInitial():
        break;
      case SplashAuthenticated(:final user):
        context.read<SessionCubit>().start(user);
        Navigator.of(context).pushReplacementNamed(AppRoutes.home);
      case SplashNeedsOnboarding():
        Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
      case SplashUnauthenticated(:final message):
        if (message != null) {
          showAppSnackBar(context, message, type: SnackBarType.error);
        }
        Navigator.of(context).pushReplacementNamed(AppRoutes.signIn);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocListener<SplashCubit, SplashState>(
      listener: _onState,
      child: Scaffold(
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: AppColors.brandGradient,
              stops: AppColors.brandGradientStops,
            ),
          ),
          child: Stack(
            children: [
              SplashAtmosphere(pulse: _pulse),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.w),
                  child: Column(
                    children: [
                      const Spacer(flex: 3),
                      FadeTransition(
                        opacity: _logoOpacity,
                        child: ScaleTransition(
                          scale: _logoScale,
                          child: BrandMark(size: 108.r),
                        ),
                      ),
                      SizedBox(height: 28.h),
                      SlideTransition(
                        position: _copySlide,
                        child: FadeTransition(
                          opacity: _copyOpacity,
                          child: Column(
                            children: [
                              Text(
                                AppStrings.appName,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.headlineLarge?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.6,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              Text(
                                AppStrings.appTagline,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.72),
                                  fontWeight: FontWeight.w400,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Spacer(flex: 4),
                      FadeTransition(
                        opacity: _bar,
                        child: _SplashProgress(progress: _bar),
                      ),
                      SizedBox(height: 28.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SplashProgress extends StatelessWidget {
  const _SplashProgress({required this.progress});

  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            width: 120.w,
            height: 3.h,
            child: AnimatedBuilder(
              animation: progress,
              builder: (context, _) => LinearProgressIndicator(
                value: progress.value.clamp(0.08, 1),
                backgroundColor: Colors.white.withValues(alpha: 0.12),
                color: Colors.white.withValues(alpha: 0.9),
                minHeight: 3.h,
              ),
            ),
          ),
        ),
        SizedBox(height: 14.h),
        Text(
          AppStrings.splashPreparing,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.white.withValues(alpha: 0.5),
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}
