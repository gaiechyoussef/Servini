import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/assist_request.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';
import 'package:srp/config/colors/app_colors.dart';

class AssistPage extends StatelessWidget {
  const AssistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TableBloc, TableState>(
      builder: (context, tableState) {
        if (tableState is! TableActive || tableState.selectedTable == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final tableNumber = tableState.selectedTable!;

        return BlocBuilder<AssistBloc, AssistState>(
          builder: (context, assistState) {
            if (assistState is! AssistActive) {
              return const Center(child: CircularProgressIndicator());
            }

            final assistRequests = assistState.requests.values
                .where((request) =>
                    request.tableNumber == tableNumber && !request.isCompleted)
                .toList();

            if (assistRequests.isEmpty) {
              return Container(
                color: AppColors.black0E0E0E,
                child: Center(
                  child: Text(
                    'No assist requests',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.whiteColor.withOpacity(0.7),
                        ),
                  ),
                ),
              );
            }

            return Container(
              color: AppColors.black0E0E0E,
              padding: EdgeInsets.all(16.w),
              child: ListView.builder(
                itemCount: assistRequests.length,
                itemBuilder: (context, index) {
                  final request = assistRequests[index];
                  return _buildAssistRequestCard(context, request);
                },
              ),
            );
          },
        );
      },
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
