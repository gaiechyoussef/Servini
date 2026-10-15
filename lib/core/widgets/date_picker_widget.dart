import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:table_calendar/table_calendar.dart';

class BirthDateCalendar extends StatefulWidget {
  final Function(DateTime) onDateSelected;
  final DateTime firstDate;
  final DateTime lastDate;
  final DateTime? initialDate;

  const BirthDateCalendar({
    super.key,
    required this.onDateSelected,
    required this.firstDate,
    required this.lastDate,
    this.initialDate,
  });

  @override
  State<BirthDateCalendar> createState() => _BirthDateCalendarState();
}

class _BirthDateCalendarState extends State<BirthDateCalendar>
    with TickerProviderStateMixin {
  late DateTime _focusedDay;
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;

  late AnimationController _slideController;
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  // Date range: 1940 to 2003
  static final DateTime _firstDate = DateTime(1940, 1, 1);

  // Device type detection
  bool get isTablet => 1.sw >= 600;
  bool get isLargeTablet => 1.sw >= 900;

  @override
  void initState() {
    super.initState();

    // Use initialDate if provided, otherwise start with 1940
    if (widget.initialDate != null) {
      _focusedDay = widget.initialDate!;
      _selectedDay = widget.initialDate!;
    } else {
      _focusedDay = DateTime(1940, 1);
      _selectedDay = null;
    }

    // Initialize animations
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.95,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));

    // Start animations
    _slideController.forward();
    _fadeController.forward();
    _scaleController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  // Generate list of years from 1940 to current year
  List<int> get _availableYears {
    return List.generate(
      widget.lastDate.year - widget.firstDate.year + 1,
      (index) => widget.firstDate.year + index,
    );
  }

  // Month names - localized
  final List<String> _monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];

  // Responsive dialog dimensions
  double get _dialogWidth {
    if (isLargeTablet) return 0.4.sw;
    if (isTablet) return 0.55.sw;
    return 0.85.sw;
  }

  double get _dialogHeight {
    if (isLargeTablet) return 0.65.sh;
    if (isTablet) return 0.7.sh;
    return 0.75.sh;
  }

  double get _responsiveIconSize {
    if (isLargeTablet) return 24.0;
    if (isTablet) return 22.0;
    return 18.0;
  }

  double get _responsivePadding {
    if (isLargeTablet) return 24.r;
    if (isTablet) return 20.r;
    return 16.r;
  }

  void _showYearPicker() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Center(
          child: Material(
            type: MaterialType.transparency,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.8, end: 1.0).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
              ),
              child: FadeTransition(
                opacity: animation,
                child: Container(
                  width: _dialogWidth,
                  height: _dialogHeight,
                  constraints: BoxConstraints(
                    maxWidth: isTablet ? 500.w : 350.w,
                    maxHeight: isTablet ? 700.h : 600.h,
                    minWidth: 320.w,
                    minHeight: 400.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(isTablet ? 28.r : 24.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: isTablet ? 40.r : 30.r,
                        offset: Offset(0, isTablet ? 15.h : 10.h),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Header
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: _responsivePadding,
                          vertical: isTablet ? 20.h : 16.h,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              AppColors.primaryColor,
                              AppColors.primaryColor.withValues(alpha: 0.8),
                            ],
                          ),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(isTablet ? 28.r : 24.r),
                            topRight: Radius.circular(isTablet ? 28.r : 24.r),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_today,
                              color: Colors.white,
                              size: _responsiveIconSize,
                            ),
                            SizedBox(width: isTablet ? 12.w : 8.w),
                            Flexible(
                              child: Text(
                                'Select year',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isTablet ? 22.sp : 18.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Year List
                      Expanded(
                        child: ListView.builder(
                          padding: EdgeInsets.all(isTablet ? 16.r : 12.r),
                          itemCount: _availableYears.length,
                          itemBuilder: (context, index) {
                            final year = _availableYears[index];
                            final isSelected = year == _focusedDay.year;

                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: EdgeInsets.symmetric(
                                vertical: isTablet ? 4.h : 2.h,
                              ),
                              decoration: BoxDecoration(
                                gradient: isSelected
                                    ? LinearGradient(
                                        colors: [
                                          AppColors.primaryColor
                                              .withValues(alpha: 0.1),
                                          AppColors.primaryColor
                                              .withValues(alpha: 0.05),
                                        ],
                                      )
                                    : null,
                                borderRadius: BorderRadius.circular(
                                  isTablet ? 16.r : 12.r,
                                ),
                                border: isSelected
                                    ? Border.all(
                                        color: AppColors.primaryColor
                                            .withValues(alpha: 0.3),
                                        width: 1.5.w,
                                      )
                                    : null,
                              ),
                              child: ListTile(
                                dense: !isTablet,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: isTablet ? 24.w : 16.w,
                                  vertical: isTablet ? 8.h : 2.h,
                                ),
                                title: Text(
                                  year.toString(),
                                  style: TextStyle(
                                    fontSize: isTablet ? 20.sp : 16.sp,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.w500,
                                    color: isSelected
                                        ? AppColors.primaryColor
                                        : const Color(0xFF333333),
                                  ),
                                ),
                                trailing: isSelected
                                    ? Icon(
                                        Icons.check_circle,
                                        color: AppColors.primaryColor,
                                        size: isTablet ? 24 : 20,
                                      )
                                    : null,
                                onTap: () {
                                  setState(() {
                                    _focusedDay =
                                        DateTime(year, _focusedDay.month);
                                  });
                                  Navigator.of(context).pop();
                                  _triggerPageTransition();
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showMonthPicker() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Center(
          child: Material(
            type: MaterialType.transparency,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.8, end: 1.0).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
              ),
              child: FadeTransition(
                opacity: animation,
                child: Container(
                  width: _dialogWidth,
                  height: _dialogHeight,
                  constraints: BoxConstraints(
                    maxWidth: isTablet ? 500.w : 350.w,
                    maxHeight: isTablet ? 700.h : 600.h,
                    minWidth: 320.w,
                    minHeight: 400.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(isTablet ? 28.r : 24.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: isTablet ? 40.r : 30.r,
                        offset: Offset(0, isTablet ? 15.h : 10.h),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Header
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: _responsivePadding,
                          vertical: isTablet ? 20.h : 16.h,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              AppColors.primaryColor,
                              AppColors.primaryColor.withValues(alpha: 0.8),
                            ],
                          ),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(isTablet ? 28.r : 24.r),
                            topRight: Radius.circular(isTablet ? 28.r : 24.r),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.event,
                              color: Colors.white,
                              size: _responsiveIconSize,
                            ),
                            SizedBox(width: isTablet ? 12.w : 8.w),
                            Flexible(
                              child: Text(
                                'Select month',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isTablet ? 22.sp : 18.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Month Grid
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(_responsivePadding),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              // Improved grid sizing based on screen size
                              int crossAxisCount;
                              double childAspectRatio;

                              if (isLargeTablet) {
                                crossAxisCount = 4;
                                childAspectRatio = 2.0;
                              } else if (isTablet) {
                                crossAxisCount = 3;
                                childAspectRatio = 2.2;
                              } else {
                                crossAxisCount =
                                    constraints.maxWidth > 300 ? 3 : 2;
                                childAspectRatio =
                                    crossAxisCount == 3 ? 2.0 : 2.5;
                              }

                              return GridView.builder(
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,
                                  childAspectRatio: childAspectRatio,
                                  crossAxisSpacing: isTablet ? 12.w : 8.w,
                                  mainAxisSpacing: isTablet ? 12.h : 8.h,
                                ),
                                itemCount: _monthNames.length,
                                itemBuilder: (context, index) {
                                  final monthIndex = index + 1;
                                  final isSelected =
                                      monthIndex == _focusedDay.month;

                                  return AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      gradient: isSelected
                                          ? LinearGradient(
                                              colors: [
                                                AppColors.primaryColor,
                                                AppColors.primaryColor
                                                    .withValues(alpha: 0.8),
                                              ],
                                            )
                                          : LinearGradient(
                                              colors: [
                                                Colors.grey[50]!,
                                                Colors.grey[100]!,
                                              ],
                                            ),
                                      borderRadius: BorderRadius.circular(
                                        isTablet ? 16.r : 12.r,
                                      ),
                                      boxShadow: isSelected
                                          ? [
                                              BoxShadow(
                                                color: AppColors.primaryColor
                                                    .withValues(alpha: 0.3),
                                                blurRadius:
                                                    isTablet ? 8.r : 6.r,
                                                offset: Offset(
                                                    0, isTablet ? 4.h : 3.h),
                                              ),
                                            ]
                                          : [
                                              BoxShadow(
                                                color: Colors.grey
                                                    .withValues(alpha: 0.1),
                                                blurRadius:
                                                    isTablet ? 4.r : 3.r,
                                                offset: Offset(
                                                    0, isTablet ? 2.h : 1.h),
                                              ),
                                            ],
                                    ),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(
                                          isTablet ? 16.r : 12.r,
                                        ),
                                        onTap: () {
                                          setState(() {
                                            _focusedDay = DateTime(
                                                _focusedDay.year, monthIndex);
                                          });
                                          Navigator.of(context).pop();
                                          _triggerPageTransition();
                                        },
                                        child: Center(
                                          child: Text(
                                            _monthNames[index],
                                            style: TextStyle(
                                              fontSize: isLargeTablet
                                                  ? 16.sp
                                                  : isTablet
                                                      ? 14.sp
                                                      : 12.sp,
                                              fontWeight: isSelected
                                                  ? FontWeight.bold
                                                  : FontWeight.w600,
                                              color: isSelected
                                                  ? Colors.white
                                                  : const Color(0xFF333333),
                                            ),
                                            textAlign: TextAlign.center,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _triggerPageTransition() {
    _slideController.reset();
    _fadeController.reset();
    _slideController.forward();
    _fadeController.forward();
  }

  Widget _buildModernButton({
    required String text,
    required VoidCallback onTap,
    required IconData icon,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(isTablet ? 18.r : 14.r),
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 20.w : 12.w,
              vertical: isTablet ? 14.h : 10.h,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white,
                  Colors.grey[50]!,
                ],
              ),
              borderRadius: BorderRadius.circular(isTablet ? 18.r : 14.r),
              border: Border.all(
                color: AppColors.primaryColor.withValues(alpha: 0.2),
                width: 1.w,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryColor.withValues(alpha: 0.1),
                  blurRadius: isTablet ? 8.r : 6.r,
                  offset: Offset(0, isTablet ? 4.h : 3.h),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  color: AppColors.primaryColor,
                  size: isTablet ? 18 : 14,
                ),
                SizedBox(width: isTablet ? 8.w : 4.w),
                Flexible(
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: isTablet ? 16.sp : 13.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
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

  Widget _buildNavButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(isTablet ? 16.r : 12.r),
          onTap: onPressed,
          child: Container(
            padding: EdgeInsets.all(isTablet ? 16.r : 10.r),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primaryColor.withValues(alpha: 0.1),
                  AppColors.primaryColor.withValues(alpha: 0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(isTablet ? 16.r : 12.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryColor.withValues(alpha: 0.1),
                  blurRadius: isTablet ? 6.r : 4.r,
                  offset: Offset(0, isTablet ? 3.h : 2.h),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: AppColors.primaryColor,
              size: isTablet ? 24 : 18,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCustomHeader() {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: _responsivePadding,
            vertical: isTablet ? 18.h : 12.h,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white,
                Colors.grey[50]!,
              ],
            ),
            borderRadius: BorderRadius.circular(isTablet ? 24.r : 18.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.15),
                blurRadius: isTablet ? 12.r : 8.r,
                offset: Offset(0, isTablet ? 6.h : 4.h),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Better responsive layout decisions
              bool hasSpaceForButtons = isTablet || constraints.maxWidth > 300;

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Previous month button
                  _buildNavButton(
                    icon: Icons.chevron_left,
                    onPressed: () {
                      final newDate =
                          DateTime(_focusedDay.year, _focusedDay.month - 1);
                      if (newDate.isAfter(_firstDate) ||
                          newDate.isAtSameMomentAs(_firstDate)) {
                        setState(() {
                          _focusedDay = newDate;
                        });
                        _triggerPageTransition();
                      }
                    },
                  ),

                  // Month and Year selectors
                  Expanded(
                    child: hasSpaceForButtons
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Month selector
                              Flexible(
                                child: _buildModernButton(
                                  text: _monthNames[_focusedDay.month - 1],
                                  onTap: _showMonthPicker,
                                  icon: Icons.event,
                                ),
                              ),

                              SizedBox(width: isTablet ? 12.w : 8.w),

                              // Year selector
                              Flexible(
                                child: _buildModernButton(
                                  text: _focusedDay.year.toString(),
                                  onTap: _showYearPicker,
                                  icon: Icons.calendar_today,
                                ),
                              ),
                            ],
                          )
                        : Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Month selector
                              _buildModernButton(
                                text: _monthNames[_focusedDay.month - 1],
                                onTap: _showMonthPicker,
                                icon: Icons.event,
                              ),

                              SizedBox(height: 6.h),

                              // Year selector
                              _buildModernButton(
                                text: _focusedDay.year.toString(),
                                onTap: _showYearPicker,
                                icon: Icons.calendar_today,
                              ),
                            ],
                          ),
                  ),

                  // Next month button
                  _buildNavButton(
                    icon: Icons.chevron_right,
                    onPressed: () {
                      final newDate =
                          DateTime(_focusedDay.year, _focusedDay.month + 1);
                      if (newDate.isBefore(widget.lastDate) ||
                          newDate.isAtSameMomentAs(widget.lastDate)) {
                        setState(() {
                          _focusedDay = newDate;
                        });
                        _triggerPageTransition();
                      }
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.grey[50]!,
            Colors.white,
          ],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(_responsivePadding),
        child: Column(
          children: [
            // Custom Header with Month/Year Pickers
            _buildCustomHeader(),

            SizedBox(height: _responsivePadding),

            // Calendar
            Expanded(
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(isTablet ? 28.r : 20.r),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white,
                          Colors.grey[50]!,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.15),
                          spreadRadius: isTablet ? 2.r : 1.r,
                          blurRadius: isTablet ? 20.r : 15.r,
                          offset: Offset(0, isTablet ? 8.h : 6.h),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(isTablet ? 28.r : 20.r),
                      child: TableCalendar<DateTime>(
                        firstDay: _firstDate,
                        lastDay: widget.lastDate,
                        focusedDay: _focusedDay,
                        calendarFormat: _calendarFormat,
                        selectedDayPredicate: (day) =>
                            isSameDay(_selectedDay, day),
                        startingDayOfWeek: StartingDayOfWeek.monday,
                        headerVisible: false,
                        rowHeight: isTablet ? 75.h : 55.h,
                        calendarStyle: CalendarStyle(
                          todayDecoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.primaryColor.withValues(alpha: 0.8),
                                AppColors.primaryColor.withValues(alpha: 0.6),
                              ],
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.orange.withValues(alpha: 0.3),
                                blurRadius: isTablet ? 8.r : 6.r,
                                offset: Offset(0, isTablet ? 4.h : 3.h),
                              ),
                            ],
                          ),
                          todayTextStyle: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: isTablet ? 18.sp : 14.sp,
                          ),

                          // Selected day styling
                          selectedDecoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                AppColors.primaryColor,
                                AppColors.primaryColor.withValues(alpha: 0.8),
                              ],
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryColor
                                    .withValues(alpha: 0.4),
                                blurRadius: isTablet ? 10.r : 8.r,
                                offset: Offset(0, isTablet ? 5.h : 4.h),
                              ),
                            ],
                          ),
                          selectedTextStyle: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: isTablet ? 18.sp : 14.sp,
                          ),

                          // Weekend styling
                          weekendTextStyle: TextStyle(
                            color: Colors.pink[400],
                            fontWeight: FontWeight.w600,
                            fontSize: isTablet ? 18.sp : 14.sp,
                          ),

                          // Outside days styling
                          outsideDaysVisible: false,

                          // Default text styling
                          defaultTextStyle: TextStyle(
                            color: const Color(0xFF333333),
                            fontWeight: FontWeight.w500,
                            fontSize: isTablet ? 18.sp : 14.sp,
                          ),

                          // Hover decoration
                          defaultDecoration: const BoxDecoration(
                            shape: BoxShape.circle,
                          ),
                        ),

                        // Days of week styling
                        daysOfWeekStyle: DaysOfWeekStyle(
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                          ),
                          weekdayStyle: TextStyle(
                            color: Colors.grey[700],
                            fontWeight: FontWeight.bold,
                            fontSize: isTablet ? 16.sp : 12.sp,
                          ),
                          weekendStyle: TextStyle(
                            color: Colors.pink[400],
                            fontWeight: FontWeight.bold,
                            fontSize: isTablet ? 16.sp : 12.sp,
                          ),
                        ),

                        // Callbacks
                        onDaySelected: (selectedDay, focusedDay) {
                          setState(() {
                            _selectedDay = selectedDay;
                            _focusedDay = focusedDay;
                          });

                          // Trigger scale animation for selected day
                          _scaleController.reset();
                          _scaleController.forward();

                          // Add a small delay for visual feedback
                          Future.delayed(const Duration(milliseconds: 300), () {
                            widget.onDateSelected(selectedDay);
                          });
                        },

                        onFormatChanged: (format) {
                          setState(() {
                            _calendarFormat = format;
                          });
                        },

                        onPageChanged: (focusedDay) {
                          setState(() {
                            _focusedDay = focusedDay;
                          });
                          _triggerPageTransition();
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Bottom instruction - Responsive layout
            LayoutBuilder(
              builder: (context, constraints) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.5),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(
                    parent: _fadeController,
                    curve: Curves.easeOut,
                  )),
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Container(
                      margin: EdgeInsets.only(top: _responsivePadding),
                      padding: EdgeInsets.symmetric(
                        horizontal: _responsivePadding,
                        vertical: isTablet ? 16.h : 12.h,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primaryColor.withValues(alpha: 0.05),
                            AppColors.primaryColor.withValues(alpha: 0.02),
                          ],
                        ),
                        borderRadius:
                            BorderRadius.circular(isTablet ? 18.r : 14.r),
                        border: Border.all(
                          color: AppColors.primaryColor.withValues(alpha: 0.1),
                        ),
                      ),
                      child: isTablet || constraints.maxWidth > 350
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.touch_app,
                                  color: AppColors.primaryColor
                                      .withValues(alpha: 0.7),
                                  size: isTablet ? 20 : 16,
                                ),
                                SizedBox(width: isTablet ? 12.w : 8.w),
                                Expanded(
                                  child: Text(
                                    'Tap on the month/year for quick selection or on a date',
                                    style: TextStyle(
                                      color: AppColors.primaryColor
                                          .withValues(alpha: 0.8),
                                      fontSize: isTablet ? 16.sp : 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                Icon(
                                  Icons.touch_app,
                                  color: AppColors.primaryColor
                                      .withValues(alpha: 0.7),
                                  size: 16,
                                ),
                                SizedBox(height: 6.h),
                                Text(
                                  'Tap month/year for quick selection',
                                  style: TextStyle(
                                    color: AppColors.primaryColor
                                        .withValues(alpha: 0.8),
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
