import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_bloc.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_event.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_state.dart';
import 'package:srp/app/features/catalog/view/widgets/tablet/tablet_catalog_details_widget.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';

class MobileCatalogMainView extends StatefulWidget {
  const MobileCatalogMainView({super.key});

  @override
  State<MobileCatalogMainView> createState() => _MobileCatalogMainViewState();
}

class _MobileCatalogMainViewState extends State<MobileCatalogMainView> {
  final TextEditingController _catalogNameController = TextEditingController();

  @override
  void dispose() {
    _catalogNameController.dispose();
    super.dispose();
  }

  void _showCreateCatalogModal(BuildContext context) {
    _catalogNameController.clear();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _CreateCatalogModal(
        onCreatePressed: (catalogName) {
          Navigator.pop(context);
          _showImportCsvModal(context, catalogName);
        },
        catalogNameController: _catalogNameController,
      ),
    );
  }

  void _showCatalogStatusConfirmationDialog(
    BuildContext context,
    CatalogEntity catalog,
    bool isActive,
  ) {
    final action = isActive ? 'enable' : 'disable';
    final catalogBloc = context.read<CatalogBloc>();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          Localized.of(dialogContext).confirm,
        ),
        content: Text(
          'Are you sure you want to $action "${catalog.catalogName ?? placeHolder}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(Localized.of(dialogContext).cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              if (isActive) {
                catalogBloc.add(
                  EnableCatalogEvent(
                    catalogName: catalog.catalogName ?? placeHolder,
                    catalogId: catalog.id ?? '',
                  ),
                );
              } else {
                catalogBloc.add(
                  UpdateCatalogStatusEvent(
                    catalogName: catalog.catalogName ?? placeHolder,
                    catalogId: catalog.id ?? '',
                    isActive: isActive,
                  ),
                );
              }
            },
            child: Text(Localized.of(dialogContext).confirm),
          ),
        ],
      ),
    );
  }

  void _showImportCsvModal(BuildContext context, String catalogName) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _ImportCsvModal(
        catalogName: catalogName,
        onImportPressed: (filePath) {
          Navigator.pop(context);
          // Handle CSV import with catalog name
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CatalogBloc>(),
      child: BlocBuilder<CatalogBloc, CatalogState>(
        builder: (context, state) {
          final catalogBloc = context.read<CatalogBloc>();

          return SafeArea(
            child: Scaffold(
              body: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => context.pop(),
                              child: SvgPicture.asset(
                                AppImages.arrowBackIconPath,
                                width: 16.w,
                                height: 14.h,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.whiteColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            8.w.horizontalSpace,
                            Text(
                              Localized.of(context).catalog,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Stack(
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.notifications_outlined,
                                    color: Colors.white,
                                  ),
                                  onPressed: () {},
                                ),
                                Positioned(
                                  right: 12,
                                  top: 12,
                                  child: Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            IconButton(
                              icon: const Icon(Icons.menu, color: Colors.white),
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                    InputTextField(
                      controller: TextEditingController(),
                      focusNode: FocusNode(),
                      keyboardType: TextInputType.text,
                      hintText: Localized.of(context).search,
                      label: emptyString,
                      prefixIcon: SvgPicture.asset(
                        AppImages.searchIconPath,
                        colorFilter: const ColorFilter.mode(
                          AppColors.grey8C8C8C,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    16.h.verticalSpace,
                    Expanded(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount:
                              (MediaQuery.of(context).size.width / 366).floor(),
                          crossAxisSpacing: 16.w,
                          mainAxisSpacing: 16.h,
                          childAspectRatio: 366 / 160,
                        ),
                        itemCount: catalogBloc.catalogs.length,
                        itemBuilder: (context, index) {
                          final catalog = catalogBloc.catalogs[index];
                          return TabletCatalogDetailsWidget(
                            catalog: catalog,
                            onCatalogStatusUpdate: (isActive) {
                              _showCatalogStatusConfirmationDialog(
                                context,
                                catalog,
                                isActive,
                              );
                            },
                            onOpenPressed: (selectedCatalog) => context.push(
                              AppRouter.mobileCatalogSettingsViewScreenPath,
                              extra: selectedCatalog,
                            ),
                            onDuplicatePressed: (catalog) {
                              final catalogBloc = context.read<CatalogBloc>();
                              catalogBloc.add(
                                DuplicateCatalogEvent(
                                  catalogName:
                                      catalog.catalogName ?? placeHolder,
                                  catalogId: catalog.id ?? '',
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              floatingActionButton: FloatingActionButton(
                backgroundColor: AppColors.secondaryColor,
                child: SvgPicture.asset(AppImages.addIconPath),
                onPressed: () => _showCreateCatalogModal(context),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CreateCatalogModal extends StatefulWidget {
  final Function(String catalogName) onCreatePressed;
  final TextEditingController catalogNameController;

  const _CreateCatalogModal({
    required this.onCreatePressed,
    required this.catalogNameController,
  });

  @override
  State<_CreateCatalogModal> createState() => _CreateCatalogModalState();
}

class _CreateCatalogModalState extends State<_CreateCatalogModal> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: 24.w,
          right: 24.w,
          top: 24.h,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24.h,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    Localized.of(context).create_new_catalog,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
              24.h.verticalSpace,
              Text(
                Localized.of(context).choose_name,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              12.h.verticalSpace,
              TextField(
                controller: widget.catalogNameController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: Localized.of(context).choose_name,
                  hintStyle: const TextStyle(
                    color: Color(0xFF888888),
                  ),
                  filled: true,
                  fillColor: const Color(0xFF2a2a2a),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: const BorderSide(
                      color: Color(0xFF444444),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: const BorderSide(
                      color: Color(0xFF444444),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: const BorderSide(
                      color: Color(0xFF666666),
                    ),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                ),
              ),
              24.h.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        Localized.of(context).cancel,
                      ),
                    ),
                  ),
                  12.w.horizontalSpace,
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (widget.catalogNameController.text.isNotEmpty) {
                          widget.onCreatePressed(
                            widget.catalogNameController.text,
                          );
                        }
                      },
                      child: Text(
                        Localized.of(context).create,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ImportCsvModal extends StatefulWidget {
  final String catalogName;
  final Function(String filePath) onImportPressed;

  const _ImportCsvModal({
    required this.catalogName,
    required this.onImportPressed,
  });

  @override
  State<_ImportCsvModal> createState() => _ImportCsvModalState();
}

class _ImportCsvModalState extends State<_ImportCsvModal> {
  String? _selectedFilePath;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: 24.w,
          right: 24.w,
          top: 24.h,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24.h,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Localized.of(context).import_csv_file,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      4.h.verticalSpace,
                      Text(
                        widget.catalogName,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
              24.h.verticalSpace,
              Text(
                Localized.of(context).import_csv_info,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              16.h.verticalSpace,
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Add file picker logic here
                    // For now, placeholder functionality
                  },
                  child: Text(
                    Localized.of(context).import_csv_file,
                  ),
                ),
              ),
              if (_selectedFilePath != null) ...[
                16.h.verticalSpace,
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2a2a2a),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    _selectedFilePath!,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
              24.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
