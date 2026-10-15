import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';
import 'package:srp/app/features/pos/data/sample_catalogue_menu.dart';
import 'package:srp/app/features/pos/domain/entities/cart_entry.dart';
import 'package:srp/app/features/pos/domain/entities/catalogue_category_group.dart';
import 'package:srp/app/features/pos/presentation/helpers/catalogue_helper.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/catalogue/cart_widget.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/catalogue/category_tabs_widget.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/catalogue/item_grid_widget.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/catalogue/sub_category_chips_widget.dart';
import 'package:srp/config/colors/app_colors.dart';

class MobileCatalogueSheet extends StatefulWidget {
  final String tableNumber;

  const MobileCatalogueSheet({
    super.key,
    required this.tableNumber,
  });

  @override
  State<MobileCatalogueSheet> createState() => _MobileCatalogueSheetState();
}

class _MobileCatalogueSheetState extends State<MobileCatalogueSheet>
    with SingleTickerProviderStateMixin {
  late final POSCatalogue _catalogue;
  late List<CatalogueCategoryGroup> _groups;
  late TabController _tabController;

  final TextEditingController _searchController = TextEditingController();
  final Map<String, CartEntry> _cart = {};

  String? _selectedSubCategoryId;

  @override
  void initState() {
    super.initState();
    _catalogue = POSCatalogue.fromMapEntry(MapEntry('bowlnroll', bowlnroll));
    _groups = CatalogueHelper.buildGroups(_catalogue);
    if (_groups.isEmpty) {
      _groups = [
        CatalogueCategoryGroup(
            id: 'all', label: 'All', subCategoryIds: const []),
      ];
    }
    _tabController = TabController(length: _groups.length, vsync: this);
    if (_groups.isNotEmpty) {
      _selectedSubCategoryId = _groups.first.subCategoryIds.isNotEmpty
          ? _groups.first.subCategoryIds.first
          : null;
    }
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;
      setState(() {
        final group = _groups[_tabController.index];
        _selectedSubCategoryId =
            group.subCategoryIds.isNotEmpty ? group.subCategoryIds.first : null;
      });
    });
    _searchController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.97,
      decoration: BoxDecoration(
        color: AppColors.black0E0E0E,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
      ),
      child: SafeArea(
        top: false,
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                _buildSearchBar(),
                CategoryTabsWidget(
                  tabController: _tabController,
                  groups: _groups,
                ),
                SubCategoryChipsWidget(
                  groups: _groups,
                  tabController: _tabController,
                  catalogue: _catalogue,
                  selectedSubCategoryId: _selectedSubCategoryId,
                  onSubCategorySelected: (String id) {
                    setState(() => _selectedSubCategoryId = id);
                  },
                ),
                Expanded(
                  child: ItemGridWidget(
                    items: _resolveItems(),
                    onItemTap: _addItemToCart,
                  ),
                ),
              ],
            ),
            if (_cart.isNotEmpty) _buildCartButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: AppColors.black1B1B1B,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_back,
                color: AppColors.whiteColor,
                size: 22.sp,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Text(
            'TABLE ${widget.tableNumber}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          prefixIcon:
              Icon(Icons.search, color: AppColors.whiteColor, size: 20.sp),
          hintText: 'Search',
          hintStyle: TextStyle(
            color: AppColors.whiteColor.withOpacity(0.5),
            fontSize: 14.sp,
          ),
          filled: true,
          fillColor: AppColors.black1B1B1B,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14.r),
            borderSide: BorderSide.none,
          ),
        ),
        style: TextStyle(
          color: AppColors.whiteColor,
          fontSize: 15.sp,
        ),
      ),
    );
  }

  Widget _buildCartButton(BuildContext context) {
    final cartCount =
        _cart.values.fold<int>(0, (sum, entry) => sum + entry.quantity);
    return Positioned(
      bottom: 24.h,
      right: 16.w,
      child: GestureDetector(
        onTap: _openCartSheet,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 54.w,
              height: 54.w,
              decoration: BoxDecoration(
                color: AppColors.blue0066FF,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Icon(
                Icons.shopping_cart_outlined,
                color: AppColors.whiteColor,
                size: 26.sp,
              ),
            ),
            Positioned(
              top: -4.h,
              right: -4.w,
              child: Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$cartCount',
                  style: const TextStyle(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openCartSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (modalContext) => StatefulBuilder(
        builder: (context, setModalState) => CartWidget(
          entries: _cart.values.toList(),
          onIncrement: (id) {
            setState(() {
              _cart[id] =
                  _cart[id]!.copyWith(quantity: _cart[id]!.quantity + 1);
            });
            // Trigger rebuild of modal
            setModalState(() {});
          },
          onDecrement: (id) {
            setState(() {
              final entry = _cart[id];
              if (entry == null) return;
              if (entry.quantity <= 1) {
                _cart.remove(id);
              } else {
                _cart[id] = entry.copyWith(quantity: entry.quantity - 1);
              }
            });
            // Trigger rebuild of modal
            setModalState(() {});
          },
          onRemove: (id) {
            setState(() {
              _cart.remove(id);
            });
            // Trigger rebuild of modal
            setModalState(() {});
          },
          onCancel: () {
            Navigator.pop(context);
          },
          onAccept: () {
            // TODO: Implement pass order logic
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  void _addItemToCart(MenuItem item) {
    setState(() {
      _cart.update(
        item.id,
        (existing) => existing.copyWith(quantity: existing.quantity + 1),
        ifAbsent: () => CartEntry(item: item, quantity: 1),
      );
    });
  }

  List<MenuItem> _resolveItems() {
    return CatalogueHelper.resolveItems(
      catalogue: _catalogue,
      groups: _groups,
      selectedGroupIndex: _tabController.index,
      selectedSubCategoryId: _selectedSubCategoryId,
      searchQuery: _searchController.text,
    );
  }
}
