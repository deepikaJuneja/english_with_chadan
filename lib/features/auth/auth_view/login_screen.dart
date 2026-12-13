import 'package:chadanenglish/core/constants/app_spacing.dart';
import 'package:chadanenglish/core/constants/app_strings/auth_strings.dart';
import 'package:chadanenglish/core/constants/extension/size_extension.dart';
import 'package:chadanenglish/core/utils/flushbaar.dart';
import 'package:chadanenglish/core/utils/validators.dart';
import 'package:chadanenglish/features/auth/auth_common_widget/auth_button.dart';
import 'package:chadanenglish/features/auth/auth_common_widget/auth_richtext.dart';
import 'package:chadanenglish/features/auth/auth_common_widget/auth_textfield.dart';
import 'package:chadanenglish/features/auth/auth_view_model/auth_cubit.dart';
import 'package:chadanenglish/features/auth/auth_view_model/auth_state.dart';
import 'package:chadanenglish/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../auth_common_widget/auth_text.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final ValueNotifier<String> emailValidator = ValueNotifier("");

  final ValueNotifier<String> passwordValidator = ValueNotifier("");

  final FocusNode emailFocusNode = FocusNode();

  final FocusNode passwordFocusNode = FocusNode();

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    emailValidator.dispose();
    passwordValidator.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size.width;
    final isTab = screenSize > 600;
    return BlocListener<AuthCubit, AuthState>(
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

          Navigator.pushNamed(context, RouteName.homeRoute);
        }
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: Colors.white,
          appBar: AppBar(backgroundColor: Colors.yellow, toolbarHeight: 0),
          body: Center(
            child: SingleChildScrollView(
              reverse: true,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: context.screenHeight > 575
                          ? AppSpacing.customSpacing(50)
                          : AppSpacing.customSpacing(10),
                    ),

                    context.screenHeight > 575
                        ? Image.asset("aesstes/logo.jpeg", width: 150)
                        :  Image.asset("aesstes/logo.jpeg", width: 100),

                    SizedBox(height: AppSpacing.md),

                    // hello again text widget
                    AuthHeadingText(textString: AuthStrings.helloAgain),
                    // welcome back widget
                    AuthParaGraphText(textString: AuthStrings.welcomeBack),

                    SizedBox(height: AppSpacing.md),

                    Focus(
                      onFocusChange: (hasFocus) {
                        if (!hasFocus) {
                          emailValidator.value = Validators.email(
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
                      valueListenable: emailValidator,
                      builder: (context, value, widget) {
                        return SizedBox(
                          width: 800,
                          child: Text(
                            value == 'Pass' ? '' : value,
                            style: TextStyle(fontSize: 12, color: Colors.red),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: AppSpacing.md),

                    Focus(
                      onFocusChange: (hasFocus) {
                        passwordValidator.value = Validators.password(
                          passwordController.text.toString(),
                        );
                      },
                      child: AuthTextField(
                        textFieldFocusNode: passwordFocusNode,
                        textEditingController: passwordController,
                        labelText: AuthStrings.passwordHint,
                      ),
                    ),

                    ValueListenableBuilder(
                      valueListenable: passwordValidator,
                      builder: (context, value, widget) {
                        return Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            value == 'Pass' ? '' : value,
                            style: TextStyle(fontSize: 12, color: Colors.red),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: AppSpacing.xs),

                    SizedBox(
                      width: isTab?800:double.infinity,
                      child: Align(
                        alignment: Alignment.topRight,
                        child: InkWell(
                          onTap: () {
                            Navigator.pushNamed(context, RouteName.forgetRoute);
                          },
                          child: Text(
                            textScaler: TextScaler.linear(1.0),
                            "Forgot Password",

                            style: TextStyle(
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: AppSpacing.md),

                    AuthButton(
                      onPressed: () {
                        emailFocusNode.unfocus();
                        passwordFocusNode.unfocus();

                        passwordValidator.value = Validators.password(
                          passwordController.text.toString(),
                        );

                        emailValidator.value = Validators.email(
                          emailController.text.toString(),
                        );

                        if (emailValidator.value == 'Pass' &&
                            passwordValidator.value == 'Pass') {
                          BlocProvider.of<AuthCubit>(context).logIn(
                            email: emailController.text.toString(),
                            password: passwordController.text.toString(),
                          );
                        }
                      },
                      childText: AuthStrings.logInButton,
                    ),

                    SizedBox(height: AppSpacing.md),

                    AuthRichText(
                      callback: () {
                        Navigator.pushNamed(context, RouteName.signUpRoute);
                      },
                      richText1: AuthStrings.notAMember,
                      richText2: AuthStrings.registerNow,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

