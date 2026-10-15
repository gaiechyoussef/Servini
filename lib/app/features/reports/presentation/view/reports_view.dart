import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reports/presentation/bloc/reports_bloc.dart';
import 'package:srp/app/features/reports/presentation/view/mobile/mobile_reports_view.dart';
import 'package:srp/app/features/reports/presentation/view/tablet/tablet_reports_view.dart';
import 'package:srp/config/utils/responsive.dart';
import 'package:srp/injection_container.dart';

class ReportsView extends StatelessWidget {
  const ReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ReportsBloc>(),
      child: const Responsive(
        mobile: MobileReportsView(),
        tablet: TabletReportsView(),
        desktop: TabletReportsView(),
      ),
    );
  }
}

