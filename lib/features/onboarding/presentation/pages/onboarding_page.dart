import 'package:flowbase/exports.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish(BuildContext context) async {
    await context.read<OnboardingCubit>().finish();
  }

  void _next(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    if (cubit.isLastPage) {
      _finish(context);
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final slides = OnboardingSlide.pages;

    return BlocListener<OnboardingCubit, OnboardingState>(
      listenWhen: (previous, current) =>
          !previous.completed && current.completed,
      listener: (context, state) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.signIn);
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: () => _finish(context),
                  child: Text(
                    AppStrings.skip,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: slides.length,
                  onPageChanged: context.read<OnboardingCubit>().setPage,
                  itemBuilder: (context, index) {
                    final slide = slides[index];
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 28.w),
                      child: Column(
                        children: [
                          Expanded(
                            flex: 6,
                            child: OnboardingIllustration(slide: slide),
                          ),
                          Expanded(
                            flex: 4,
                            child: Column(
                              children: [
                                Text(
                                  slide.title,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.headlineSmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: -0.4,
                                        height: 1.2,
                                      ),
                                ),
                                SizedBox(height: 14.h),
                                Text(
                                  slide.body,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                    height: 1.45,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              BlocBuilder<OnboardingCubit, OnboardingState>(
                buildWhen: (previous, current) =>
                    previous.pageIndex != current.pageIndex,
                builder: (context, state) {
                  final isLast = state.pageIndex >= slides.length - 1;
                  return Padding(
                    padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 20.h),
                    child: Column(
                      children: [
                        OnboardingPageIndicator(
                          count: slides.length,
                          index: state.pageIndex,
                        ),
                        SizedBox(height: 24.h),
                        CustomElevatedButton(
                          text: isLast
                              ? AppStrings.getStarted
                              : AppStrings.next,
                          icon: isLast
                              ? Icons.arrow_forward_rounded
                              : Icons.chevron_right_rounded,
                          onPressed: () => _next(context),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
