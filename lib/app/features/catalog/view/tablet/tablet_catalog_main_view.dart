import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_bloc.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_event.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_state.dart';
import 'package:srp/app/features/catalog/view/tablet/tablet_add_catalog_view.dart';
import 'package:srp/app/features/catalog/view/tablet/tablet_catalog_details_view.dart';
import 'package:srp/app/features/catalog/view/widgets/tablet/tablet_catalog_details_widget.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';

class TabletCatalogMainView extends StatefulWidget {
  const TabletCatalogMainView({super.key});

  @override
  State<TabletCatalogMainView> createState() => _TabletCatalogMainViewState();
}

class _TabletCatalogMainViewState extends State<TabletCatalogMainView> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  CatalogEntity? selectedCatalog;
  late final CatalogBloc _catalogBloc;

  @override
  void initState() {
    super.initState();
    _catalogBloc = sl<CatalogBloc>()..add(LoadCatalogsEvent());
  }

  @override
  void dispose() {
    _catalogBloc.close();
    super.dispose();
  }

  void _openAddCatalogDrawer() {
    _scaffoldKey.currentState?.openEndDrawer();
  }

  void _openCatalogDetails(BuildContext context, CatalogEntity catalog) {
    context
        .read<CatalogBloc>()
        .add(LoadCatalogCategoriesEvent(menuId: catalog.id ?? emptyString));

    setState(() {
      selectedCatalog = catalog;
    });
  }

  void _closeCatalogDetails() {
    setState(() {
      selectedCatalog = null;
    });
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

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CatalogBloc>.value(
      value: _catalogBloc,
      child: selectedCatalog != null
          ? Scaffold(
              key: _scaffoldKey,
              body: TabletCatalogDetailsView(
                initialCatalog: selectedCatalog,
                onBack: _closeCatalogDetails,
              ),
            )
          : Scaffold(
              key: _scaffoldKey,
              endDrawer: const TabletAddCatalogView(),
              body: BlocBuilder<CatalogBloc, CatalogState>(
                builder: (context, state) {
                  final catalogBloc = context.read<CatalogBloc>();

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      children: [
                        16.h.verticalSpace,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              Localized.of(context).catalog,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            SizedBox(
                              width: 220.w,
                              child: ElevatedButton.icon(
                                onPressed: _openAddCatalogDrawer,
                                icon: const ThemedSvg(AppImages.addIconPath),
                                label: Text(Localized.of(context).add_catalog),
                              ),
                            ),
                          ],
                        ),
                        16.h.verticalSpace,
                        Expanded(
                          child: _buildCatalogContent(
                            context,
                            state,
                            catalogBloc,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
    );
  }

  Widget _buildCatalogContent(
    BuildContext context,
    CatalogState state,
    CatalogBloc catalogBloc,
  ) {
    // Loading state
    if (state is CatalogLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Error state
    if (state is CatalogFailure) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64.r,
              color: Theme.of(context).colorScheme.error,
            ),
            16.h.verticalSpace,
            Text(
              Localized.of(context).something_went_wrong,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            8.h.verticalSpace,
            Text(
              state.error,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    // Empty state
    if (catalogBloc.catalogs.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 64.r,
              color:
                  Theme.of(context).colorScheme.onSurface.withValues(alpha: .5),
            ),
            16.h.verticalSpace,
            Text(
              'Localized.of(context).no_catalogs_available',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            8.h.verticalSpace,
            Text(
              'Localized.of(context).add_your_first_catalog',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            16.h.verticalSpace,
            ElevatedButton.icon(
              onPressed: _openAddCatalogDrawer,
              icon: const ThemedSvg(AppImages.addIconPath),
              label: Text(Localized.of(context).add_catalog),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<CatalogBloc>().add(LoadCatalogsEvent());
      },
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: (MediaQuery.of(context).size.width / 366).floor(),
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
          childAspectRatio: 366 / 200,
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
            onOpenPressed: (catalog) => _openCatalogDetails(context, catalog),
            onDuplicatePressed: (catalog) {
              context.read<CatalogBloc>().add(
                    DuplicateCatalogEvent(
                      catalogName: catalog.catalogName ?? placeHolder,
                      catalogId: catalog.id ?? '',
                    ),
                  );
            },
          );
        },
      ),
    );
  }
}
