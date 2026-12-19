import 'package:flowbase/exports.dart';

class EditProfileForm extends StatefulWidget {
  const EditProfileForm({
    super.key,
    required this.information,
    required this.isSaving,
  });

  final PersonalInformationModelResponse information;
  final bool isSaving;

  @override
  State<EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends State<EditProfileForm> {
  static const List<(String, String)> _genders = [
    ('male', AppStrings.male),
    ('female', AppStrings.female),
  ];
  static const List<(String, String)> _maritalStatuses = [
    ('single', AppStrings.single),
    ('married', AppStrings.married),
  ];

  final _formKey = GlobalKey<FormState>();
  late final PersonalDetailsModel? _details = widget.information.personalData;
  late final _nameController = TextEditingController(text: _details?.name);
  late final _emailController = TextEditingController(text: _details?.email);
  late final _phoneController = TextEditingController(text: _details?.phone);
  late final _addressController = TextEditingController(
    text: _details?.address,
  );
  late final _educationController = TextEditingController(
    text: widget.information.education?.education,
  );
  late final _universityController = TextEditingController(
    text: widget.information.education?.university,
  );
  late DateTime? _birthday = AppFormatters.tryParseDate(_details?.birthday);
  late final _birthdayController = TextEditingController(
    text: _formatBirthday(_birthday),
  );
  late String? _gender = _known(_details?.gender, _genders);
  late String? _maritalStatus = _known(_details?.status, _maritalStatuses);
  String? _profileImagePath;
  String? _frontIdImagePath;
  String? _backIdImagePath;
  var _frontIdCleared = false;
  var _backIdCleared = false;

  static String? _known(String? value, List<(String, String)> options) {
    final normalized = value?.trim().toLowerCase();
    return options.any((option) => option.$1 == normalized) ? normalized : null;
  }

  static String _formatBirthday(DateTime? date) =>
      date == null ? '' : AppFormatters.displayDate(date);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _birthdayController.dispose();
    _addressController.dispose();
    _educationController.dispose();
    _universityController.dispose();
    super.dispose();
  }

  Future<void> _pickBirthday() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthday ?? DateTime(now.year - 25),
      firstDate: DateTime(now.year - 80),
      lastDate: now,
    );
    if (picked == null) return;
    setState(() => _birthday = picked);
    _birthdayController.text = _formatBirthday(picked);
  }

  Future<void> _pickImage(ValueSetter<String> onPicked) async {
    final path = await pickImage(context);
    if (path != null) setState(() => onPicked(path));
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    final birthday = _birthday;
    context.read<EditProfileCubit>().save(
      UpdateProfileParams(
        name: _nameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        birthday: birthday == null ? null : AppFormatters.apiDate(birthday),
        address: _addressController.text,
        gender: _gender,
        status: _maritalStatus,
        education: _educationController.text,
        university: _universityController.text,
        profileImagePath: _profileImagePath,
        frontIdImagePath: _frontIdImagePath,
        backIdImagePath: _backIdImagePath,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: EdgeInsets.all(16.r),
        children: [
          Center(
            child: ProfilePhotoPicker(
              name: _nameController.text,
              imageUrl: _details?.profileImage,
              localPath: _profileImagePath,
              onTap: () => _pickImage((path) => _profileImagePath = path),
            ),
          ),
          SizedBox(height: 24.h),
          CustomTextFormField(
            controller: _nameController,
            label: AppStrings.name,
            prefixIcon: Icons.person_outline_rounded,
            textInputAction: TextInputAction.next,
            validator: AppValidators.required(AppStrings.fieldRequired),
          ),
          SizedBox(height: 16.h),
          CustomTextFormField(
            controller: _emailController,
            label: AppStrings.email,
            prefixIcon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: AppValidators.email,
          ),
          SizedBox(height: 16.h),
          CustomTextFormField(
            controller: _phoneController,
            label: AppStrings.phone,
            prefixIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
          ),
          SizedBox(height: 16.h),
          CustomTextFormField(
            controller: _birthdayController,
            label: AppStrings.birthday,
            prefixIcon: Icons.cake_outlined,
            readOnly: true,
            onTap: _pickBirthday,
          ),
          SizedBox(height: 16.h),
          CustomTextFormField(
            controller: _addressController,
            label: AppStrings.address,
            prefixIcon: Icons.home_outlined,
            textInputAction: TextInputAction.next,
          ),
          SizedBox(height: 16.h),
          _OptionField(
            label: AppStrings.gender,
            icon: Icons.wc_outlined,
            value: _gender,
            options: _genders,
            onChanged: (value) => setState(() => _gender = value),
          ),
          SizedBox(height: 16.h),
          _OptionField(
            label: AppStrings.maritalStatus,
            icon: Icons.favorite_border_rounded,
            value: _maritalStatus,
            options: _maritalStatuses,
            onChanged: (value) => setState(() => _maritalStatus = value),
          ),
          SizedBox(height: 16.h),
          CustomTextFormField(
            controller: _educationController,
            label: AppStrings.education,
            prefixIcon: Icons.school_outlined,
            textInputAction: TextInputAction.next,
          ),
          SizedBox(height: 16.h),
          CustomTextFormField(
            controller: _universityController,
            label: AppStrings.university,
            prefixIcon: Icons.account_balance_outlined,
            textInputAction: TextInputAction.done,
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              Expanded(
                child: IdImagePicker(
                  label: AppStrings.idFront,
                  imageUrl: _frontIdCleared ? null : _details?.frontIdImage,
                  localPath: _frontIdImagePath,
                  onTap: () => _pickImage((path) {
                    _frontIdImagePath = path;
                    _frontIdCleared = false;
                  }),
                  onClear: () => setState(() {
                    _frontIdImagePath = null;
                    _frontIdCleared = true;
                  }),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: IdImagePicker(
                  label: AppStrings.idBack,
                  imageUrl: _backIdCleared ? null : _details?.backIdImage,
                  localPath: _backIdImagePath,
                  onTap: () => _pickImage((path) {
                    _backIdImagePath = path;
                    _backIdCleared = false;
                  }),
                  onClear: () => setState(() {
                    _backIdImagePath = null;
                    _backIdCleared = true;
                  }),
                ),
              ),
            ],
          ),
          SizedBox(height: 28.h),
          CustomElevatedButton(
            text: AppStrings.save,
            isLoading: widget.isSaving,
            onPressed: _save,
          ),
        ],
      ),
    );
  }
}

class _OptionField extends StatefulWidget {
  const _OptionField({
    required this.label,
    required this.icon,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final IconData icon;
  final String? value;
  final List<(String, String)> options;
  final ValueChanged<String?> onChanged;

  @override
  State<_OptionField> createState() => _OptionFieldState();
}

class _OptionFieldState extends State<_OptionField>
    with SingleTickerProviderStateMixin {
  final _layerLink = LayerLink();
  final _fieldKey = GlobalKey();
  OverlayEntry? _entry;
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 180),
  );
  late final Animation<double> _fade = CurvedAnimation(
    parent: _anim,
    curve: Curves.easeOutCubic,
  );
  late final Animation<Offset> _slide = Tween<Offset>(
    begin: const Offset(0, -0.04),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: _anim, curve: Curves.easeOutCubic));

  bool get _open => _entry != null;

  @override
  void dispose() {
    _removeOverlay(animate: false);
    _anim.dispose();
    super.dispose();
  }

  void _toggle() {
    if (_open) {
      _removeOverlay();
    } else {
      _showOverlay();
    }
  }

  void _showOverlay() {
    final box = _fieldKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final width = box.size.width;
    final overlay = Overlay.of(context);

    _entry = OverlayEntry(
      builder: (context) {
        final theme = Theme.of(context);
        final isDark = theme.brightness == Brightness.dark;
        final accent = theme.colorScheme.primary;

        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: _removeOverlay,
              ),
            ),
            CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: Offset(0, box.size.height + 6.h),
              child: FadeTransition(
                opacity: _fade,
                child: SlideTransition(
                  position: _slide,
                  child: Material(
                    color: Colors.transparent,
                    child: SizedBox(
                      width: width,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(14.r),
                          border: Border.all(
                            color: Color.lerp(
                              AppDecorations.border(context),
                              accent,
                              isDark ? 0.35 : 0.22,
                            )!,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: accent.withValues(
                                alpha: isDark ? 0.22 : 0.12,
                              ),
                              blurRadius: 24,
                              offset: const Offset(0, 10),
                            ),
                            BoxShadow(
                              color: Colors.black.withValues(
                                alpha: isDark ? 0.35 : 0.08,
                              ),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14.r),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              for (var i = 0; i < widget.options.length; i++) ...[
                                if (i > 0)
                                  Divider(
                                    height: 1,
                                    thickness: 1,
                                    color: AppDecorations.border(context),
                                  ),
                                _DropdownOptionTile(
                                  label: widget.options[i].$2,
                                  selected:
                                      widget.value == widget.options[i].$1,
                                  onTap: () {
                                    widget.onChanged(widget.options[i].$1);
                                    _removeOverlay();
                                  },
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );

    overlay.insert(_entry!);
    _anim.forward(from: 0);
    setState(() {});
  }

  Future<void> _removeOverlay({bool animate = true}) async {
    final entry = _entry;
    if (entry == null) return;
    if (animate && mounted) {
      await _anim.reverse();
    }
    entry.remove();
    _entry = null;
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final display = widget.options
        .where((option) => option.$1 == widget.value)
        .map((option) => option.$2)
        .firstOrNull;

    return CompositedTransformTarget(
      link: _layerLink,
      child: InkWell(
        key: _fieldKey,
        borderRadius: AppDecorations.fieldBorderRadius,
        onTap: _toggle,
        child: InputDecorator(
          isEmpty: display == null,
          isFocused: _open,
          decoration: InputDecoration(
            labelText: widget.label,
            prefixIcon: Icon(widget.icon),
            suffixIcon: AnimatedRotation(
              turns: _open ? 0.5 : 0,
              duration: const Duration(milliseconds: 180),
              child: Icon(
                Icons.expand_more_rounded,
                color: _open ? accent : AppDecorations.muted(context),
              ),
            ),
            enabledBorder: _open
                ? OutlineInputBorder(
                    borderRadius: AppDecorations.fieldBorderRadius,
                    borderSide: BorderSide(color: accent, width: 1.5),
                  )
                : null,
          ),
          child: Text(
            display ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.2),
          ),
        ),
      ),
    );
  }
}

class _DropdownOptionTile extends StatelessWidget {
  const _DropdownOptionTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: selected
          ? accent.withValues(alpha: isDark ? 0.18 : 0.1)
          : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? accent : null,
                  ),
                ),
              ),
              if (selected)
                Icon(Icons.check_rounded, size: 18.r, color: accent),
            ],
          ),
        ),
      ),
    );
  }
}
