import 'package:chadanenglish/features/auth/auth_view_model/auth_cubit.dart';
import 'package:chadanenglish/features/auth/auth_view_model/forget_cubit.dart';
import 'package:chadanenglish/features/home/home_first/home_bloc/home_first_cubit.dart';
import 'package:chadanenglish/features/more_details/more_details_widget/purchase_cubit.dart';
import 'package:chadanenglish/features/my_course/my_course_cubit/my_course_cubit.dart';
import 'package:chadanenglish/features/purchase_course/purchase_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../profile/profile_bloc.dart';

class AuthDependencyInjection extends StatelessWidget {
  final Widget child;
  const AuthDependencyInjection({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(create: (_) => ForgetCubit()),
        BlocProvider(create: (_) => PurchaseCubit()),
        BlocProvider(create: (_) => HomeFirstCubit()),
        BlocProvider(create: (_) => PurchaseDataCubit()),
        BlocProvider(create: (_) => MyCourseCubit()),
        BlocProvider(create: (_) => ProfileBloc()),
      ],
      child: child,
    );
  }
}
