import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/assist_request.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_state.dart';
import 'package:srp/config/colors/app_colors.dart';

class FloatingAssistButton extends StatelessWidget {
  final String tableNumber;
  final VoidCallback? onExpandAssist;

  const FloatingAssistButton({
    super.key,
    required this.tableNumber,
    this.onExpandAssist,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AssistBloc, AssistState>(
      builder: (context, assistState) {
        int assistCount = 0;
        if (assistState is AssistActive) {
          assistCount = assistState.requests.values
              .where((request) =>
                  request.tableNumber == tableNumber && !request.isCompleted)
              .length;
        }

        if (assistCount == 0) {
          return const SizedBox.shrink();
        }

        return Container(
          margin: EdgeInsets.only(bottom: 80.h),
          child: FloatingActionButton(
            onPressed: () {
              if (onExpandAssist != null) {
                onExpandAssist!();
              } else {
                _showAssistModal(context, tableNumber);
              }
            },
            backgroundColor: AppColors.black3A3A3A,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.notifications,
                      color: AppColors.whiteColor,
                      size: 24.sp,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Assist',
                      style: TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),
                if (assistCount > 0)
                  Positioned(
                    right: -4.w,
                    top: -4.h,
                    child: Container(
                      width: 20.w,
                      height: 20.w,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '$assistCount',
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showAssistModal(BuildContext context, String tableNumber) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (modalContext) => BlocProvider.value(
        value: context.read<AssistBloc>(),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: BoxDecoration(
            color: AppColors.black212121,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.r),
              topRight: Radius.circular(20.r),
            ),
          ),
          child: BlocBuilder<AssistBloc, AssistState>(
            builder: (context, assistState) {
              if (assistState is! AssistActive) {
                return const Center(child: CircularProgressIndicator());
              }

              final assistRequests = assistState.requests.values
                  .where((request) =>
                      request.tableNumber == tableNumber &&
                      !request.isCompleted)
                  .toList();

              return Column(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 8.h),
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: AppColors.grey848584,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Assist Requests',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: AppColors.whiteColor,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Icons.close,
                            color: AppColors.whiteColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: assistRequests.isEmpty
                        ? Center(
                            child: Text(
                              'No assist requests',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    color: AppColors.whiteColor.withOpacity(0.7),
                                  ),
                            ),
                          )
                        : ListView.builder(
                            padding: EdgeInsets.all(16.w),
                            itemCount: assistRequests.length,
                            itemBuilder: (context, index) {
                              final request = assistRequests[index];
                              return _buildAssistRequestCard(
                                context,
                                request,
                              );
                            },
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildAssistRequestCard(
    BuildContext context,
    AssistRequest request,
  ) {
    final timeAgo = _getTimeAgo(request.requestedAt);

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.black3A3A3A,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: AppColors.primaryColor,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundColor: AppColors.primaryColor,
                child: Text(
                  request.customerName[0].toUpperCase(),
                  style: TextStyle(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.customerName,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.whiteColor,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      timeAgo,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.whiteColor.withOpacity(0.6),
                            fontSize: 11.sp,
                          ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  context
                      .read<AssistBloc>()
                      .add(CompleteAssistRequest(request.id));
                },
                icon: Icon(
                  Icons.check_circle,
                  color: AppColors.green0BC2AA,
                  size: 24.sp,
                ),
              ),
            ],
          ),
          if (request.note.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: AppColors.black212121,
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Text(
                request.note,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor.withOpacity(0.8),
                    ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}
