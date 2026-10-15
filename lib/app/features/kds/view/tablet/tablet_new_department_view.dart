import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/kds/domain/kds_department_entity.dart';
import 'package:srp/app/features/kds/view/bloc/kds_bloc.dart';
import 'package:srp/app/features/kds/view/bloc/kds_event.dart';
import 'package:srp/app/features/kds/view/bloc/kds_state.dart';
import 'package:srp/app/features/kds/view/widgets/tablet_chief_special_category_widget.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class TabletNewDepartmentView extends StatefulWidget {
  final TabController tabController;
  final VoidCallback? onBack;
  final VoidCallback? onSave;
  final KdsDepartmentEntity? departmentToEdit;
  final int? departmentIndex;

  const TabletNewDepartmentView({
    super.key,
    required this.tabController,
    this.onBack,
    this.onSave,
    this.departmentToEdit,
    this.departmentIndex,
  });

  @override
  State<TabletNewDepartmentView> createState() =>
      _TabletNewDepartmentViewState();
}

class _TabletNewDepartmentViewState extends State<TabletNewDepartmentView> {
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final FocusNode _nameFocusNode;
  late final FocusNode _descriptionFocusNode;

  final List<bool> _selectedChiefs = [
    false,
    false,
    false,
  ];
  final List<String> _chiefNames = [
    'Wassef Hassine',
    'Hassine Wassef',
    'Wassef Hassine'
  ];

  bool get isEditMode => widget.departmentToEdit != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _descriptionController = TextEditingController();
    _nameFocusNode = FocusNode();
    _descriptionFocusNode = FocusNode();

    if (isEditMode) {
      _nameController.text = widget.departmentToEdit!.departmentName ?? '';
      _descriptionController.text = widget.departmentToEdit!.description ?? '';

      // Pre-select chiefs based on saved data
      final savedChiefName = widget.departmentToEdit!.chiefName ?? '';
      for (int i = 0; i < _chiefNames.length; i++) {
        if (savedChiefName.contains(_chiefNames[i])) {
          _selectedChiefs[i] = true;
        }
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _nameFocusNode.dispose();
    _descriptionFocusNode.dispose();
    super.dispose();
  }

  void _saveDepartment(BuildContext context, KdsBloc kdsBloc) {
    final name = _nameController.text.trim();
    final description = _descriptionController.text.trim();

    // Get selected chief names
    final selectedChiefNames = <String>[];
    for (int i = 0; i < _selectedChiefs.length; i++) {
      if (_selectedChiefs[i]) {
        selectedChiefNames.add(_chiefNames[i]);
      }
    }

    // Join multiple chiefs with comma, or use 'No Chief Assigned' if none selected
    final chiefName = selectedChiefNames.isEmpty
        ? 'No Chief Assigned'
        : selectedChiefNames.join(', ');

    if (isEditMode && widget.departmentIndex != null) {
      // Update existing department
      kdsBloc.add(
        UpdateKdsDepartment(
          index: widget.departmentIndex!,
          departmentName: name,
          description: description,
          chiefName: chiefName,
        ),
      );
    } else {
      // Add new department
      kdsBloc.add(
        AddKdsDepartment(
          departmentName: name,
          description: description,
          chiefName: chiefName,
        ),
      );
    }

    // Use callback if provided, otherwise use tab controller
    if (widget.onSave != null) {
      widget.onSave!();
    } else {
      widget.tabController.animateTo(0);
    }
  }

  Widget _buildCustomCheckbox(int index) {
    final isChecked = _selectedChiefs[index];

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedChiefs[index] = !_selectedChiefs[index];
        });
      },
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isChecked ? Colors.grey.shade400 : Colors.transparent,
              border: Border.all(
                color: isChecked ? Colors.grey.shade400 : Colors.grey.shade300,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: isChecked
                ? const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 20,
                  )
                : null,
          ),
          const SizedBox(width: 12),
          Text(
            _chiefNames[index],
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontSize: 18.sp),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<KdsBloc, KdsState>(
      builder: (context, state) {
        final kdsBloc = context.read<KdsBloc>();

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: widget.onBack ??
                            () => widget.tabController.animateTo(0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.9),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(20.r),
                            child: SvgPicture.asset(
                              AppImages.backIconPath,
                              width: 20.w,
                              height: 20.h,
                            ),
                          ),
                        ),
                      ),
                      12.w.horizontalSpace,
                      Text(
                        isEditMode
                            ? Localized.of(context).edit_department
                            : Localized.of(context).create_new_department,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 216.w,
                    child: ElevatedButton(
                      onPressed: () => _saveDepartment(context, kdsBloc),
                      child: Text(
                        Localized.of(context).save,
                      ),
                    ),
                  ),
                ],
              ),
              20.h.verticalSpace,
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.6,
                child: InputTextField(
                  controller: _nameController,
                  focusNode: _nameFocusNode,
                  hintText: Localized.of(context).department_name,
                  keyboardType: TextInputType.text,
                  label: Localized.of(context).department_name,
                ),
              ),
              20.h.verticalSpace,
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.6,
                child: InputTextField(
                  controller: _descriptionController,
                  focusNode: _descriptionFocusNode,
                  hintText: Localized.of(context).department_description,
                  keyboardType: TextInputType.text,
                  label: Localized.of(context).department_description,
                ),
              ),
              20.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    Localized.of(context).department_chief,
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontSize: 22.sp),
                  ),
                  SizedBox(
                    width: 280.w,
                    child: InputTextField(
                      controller: TextEditingController(),
                      focusNode: FocusNode(),
                      hintText: Localized.of(context).search_here,
                      keyboardType: TextInputType.text,
                      label: emptyString,
                      prefixIcon: SvgPicture.asset(
                        AppImages.searchIconPath,
                        colorFilter: const ColorFilter.mode(
                          AppColors.primaryColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  )
                ],
              ),
              12.h.verticalSpace,
              Row(
                children: [
                  _buildCustomCheckbox(0),
                  const SizedBox(width: 24),
                  _buildCustomCheckbox(1),
                  const SizedBox(width: 24),
                  _buildCustomCheckbox(2),
                ],
              ),
              20.h.verticalSpace,
              Text(
                Localized.of(context)
                    .choose_chef_specialist_categories_optional,
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontSize: 22.sp),
              ),
              14.h.verticalSpace,
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount:
                        (MediaQuery.of(context).size.width / 200).floor(),
                    crossAxisSpacing: 16.w,
                    mainAxisSpacing: 16.h,
                  ),
                  itemCount: kdsBloc.specialCategories.length,
                  itemBuilder: (context, index) {
                    final currentItem = kdsBloc.specialCategories[index];
                    return TabletChiefSpecialCategoryWidget(
                      category: currentItem,
                      onCategoryTapped: () {
                        kdsBloc.add(ToggleSpecialCategory(index: index));
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
