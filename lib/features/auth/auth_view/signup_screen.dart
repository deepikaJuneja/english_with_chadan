import 'package:chadanenglish/core/constants/app_spacing.dart';
import 'package:chadanenglish/core/constants/app_strings/auth_strings.dart';
import 'package:chadanenglish/core/constants/extension/size_extension.dart';
import 'package:chadanenglish/features/auth/auth_common_widget/auth_button.dart';
import 'package:chadanenglish/features/auth/auth_common_widget/auth_richtext.dart';
import 'package:chadanenglish/features/auth/auth_common_widget/auth_textfield.dart';
import 'package:chadanenglish/routes/route_name.dart';
import 'package:chadanenglish/core/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../auth_common_widget/auth_text.dart';
import '../auth_view_model/auth_cubit.dart';

class SignUpScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final ValueNotifier<String> emailValidator = ValueNotifier("");
  final ValueNotifier<String> passwordValidator = ValueNotifier("");
  final ValueNotifier<String> nameValidator = ValueNotifier("");

  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode nameFocusNode = FocusNode();
  SignUpScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.white,
        appBar: AppBar(backgroundColor: Colors.yellow, toolbarHeight: 0),
        body: Center(
          child: SingleChildScrollView(
            reverse: true,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,

                children: [


                  SizedBox(
                    height: context.screenHeight > 575
                        ? AppSpacing.customSpacing(50)
                        : AppSpacing.customSpacing(1),
                  ),

                  context.screenHeight > 575
                      ? Image.asset("aesstes/logo.jpeg", width: 150)
                      :  Image.asset("aesstes/logo.jpeg", width: 100),

                  SizedBox(height: AppSpacing.md),

                  AuthHeadingText(textString: AuthStrings.registerButton),

                  AuthParaGraphText(textString: AuthStrings.createAccount),

                  SizedBox(height: AppSpacing.md),

                  Focus(
                    onFocusChange: (hasFocus) {
                      if (!hasFocus) {
                        nameValidator.value = Validators.name(
                          nameController.text.toString(),
                        );
                      }
                    },
                    child: AuthTextField(
                      textFieldFocusNode: nameFocusNode,

                      textEditingController: nameController,
                      labelText: AuthStrings.nameHint,
                    ),
                  ),


                  ValueListenableBuilder(
                    valueListenable: nameValidator,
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
                      return Align(
                        alignment: Alignment.topLeft,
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
                      if (!hasFocus) {
                        passwordValidator.value = Validators.password(
                          passwordController.text.toString(),
                        );
                      }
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

                  SizedBox(height: AppSpacing.md),

                  AuthButton(
                    onPressed: () {
                      nameFocusNode.unfocus();
                      emailFocusNode.unfocus();
                      passwordFocusNode.unfocus();

                      passwordValidator.value = Validators.password(
                        passwordController.text.toString(),
                      );

                      emailValidator.value = Validators.email(
                        emailController.text.toString(),
                      );

                      nameValidator.value = Validators.name(
                        nameController.text.toString(),
                      );

                      if (emailValidator.value == 'Pass' &&
                          passwordValidator.value == 'Pass') {
                        BlocProvider.of<AuthCubit>(context).signUp(
                          email: emailController.text.toString(),
                          password: passwordController.text.toString(),
                          name: nameController.text.toString(),
                        );
                      }
                    },
                    childText: AuthStrings.registerButton,
                  ),

                  SizedBox(height: AppSpacing.md),
                  AuthRichText(
                    callback: () {
                      Navigator.pushNamed(context, RouteName.logInRoute);
                    },
                    richText1: AuthStrings.alreadyAccount,
                    richText2: AuthStrings.logInNow,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

 