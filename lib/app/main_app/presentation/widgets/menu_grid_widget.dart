import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/main_app/presentation/widgets/menu_grid_item.dart';
import 'package:srp/core/controllers/menu_app_bloc.dart';

class MenuGridWidget extends StatelessWidget {
  final List<MenuItemData> menuItems;
  final String selectedItem;

  const MenuGridWidget({
    Key? key,
    required this.menuItems,
    required this.selectedItem,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 1.0,
        ),
        itemCount: menuItems.length,
        itemBuilder: (_, index) {
          final item = menuItems[index];
          final isSelected = selectedItem == item.name;

          return MenuGridItem(
            title: item.name,
            iconPath: item.iconPath,
            isSelected: isSelected,
            onTap: () {
              context.read<MenuAppBloc>().add(
                    SelectMenuItem(item.name),
                  );
              Navigator.of(context).pop();
            },
          );
        },
      ),
    );
  }
}
