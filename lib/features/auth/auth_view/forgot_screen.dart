import 'package:chadanenglish/core/constants/app_images.dart';
import 'package:chadanenglish/core/constants/app_spacing.dart';
import 'package:chadanenglish/core/constants/app_strings/auth_strings.dart';
import 'package:chadanenglish/core/constants/extension/size_extension.dart';
import 'package:chadanenglish/core/utils/flushbaar.dart';
import 'package:chadanenglish/core/utils/validators.dart';
import 'package:chadanenglish/features/auth/auth_common_widget/auth_button.dart';
import 'package:chadanenglish/features/auth/auth_common_widget/auth_dialog.dart';
import 'package:chadanenglish/features/auth/auth_common_widget/auth_text.dart';
import 'package:chadanenglish/features/auth/auth_common_widget/auth_textfield.dart';
import 'package:chadanenglish/features/auth/auth_view_model/auth_state.dart';
import 'package:chadanenglish/features/auth/auth_view_model/forget_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotScreen extends StatelessWidget {
  ForgotScreen({super.key});
  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final ValueNotifier<String> emailValueNotifier = ValueNotifier("");

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgetCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthLoadingState) {
          showDialog(
            context: context,
            builder: (context) {
              return Center(child: CircularProgressIndicator());
            },
          );
        }
        if (state is AuthErrorState) {
          Navigator.pop(context);
          FlushBaar.flusBaar(Message: state.error.toString(), context: context);
        }
        if (state is AuthSuccessfulState) {
          Navigator.pop(context);
          showDialog(
            barrierDismissible: true,
            context: context,
            builder: (context) {
              return Center(child: DialogWidget());
            },
          );
        }
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.yellow,
            leading: InkWell(
              onTap:(){ Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back, color: Colors.black),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Stack(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    context.screenHeight > 575
                        ? Image.asset(AppImages.logo, width: 120)
                        : Image.asset(AppImages.logo, width: 100),

                    const SizedBox(height: AppSpacing.md),

                    AuthHeadingText(textString: AuthStrings.forgotPassword),
                    AuthParaGraphText(textString: AuthStrings.forgotTitle),

                    const SizedBox(height: AppSpacing.md),

                    Focus(
                      onFocusChange: (hasFocus) {
                        if (!hasFocus) {
                          emailValueNotifier.value = Validators.email(
                            emailController.text.toString(),
                          );
                        }
                      },
                      child: AuthTextField(
                        textFieldFocusNode: emailFocusNode,
                        textEditingController: emailController,
                        labelText: AuthStrings.emailHint,
                      ),
                    ),

                    ValueListenableBuilder(
                      valueListenable: emailValueNotifier,
                      builder: (context, value, widget) {
                        return Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            value == 'Pass' ? '' : value,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.red,
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: AppSpacing.md),

                    AuthButton(
                      onPressed: () {
                        emailFocusNode.unfocus();

                        emailValueNotifier.value = Validators.email(
                          emailController.text.toString(),
                        );

                        if (emailValueNotifier.value == 'Pass') {
                          BlocProvider.of<ForgetCubit>(
                            context,
                          ).forget(email: emailController.text.toString());
                        }
                      },
                      childText: AuthStrings.forgetButton,
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: AuthStrings.forgetPasswordRichTextString1,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                          TextSpan(
                            text: AuthStrings.forgetPasswordRichTextString2,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// home screen pe chalye ha aisa hi hai okay h nice h
