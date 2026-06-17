import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:plantidentifier/core/routing/app_routing.dart';
import 'package:plantidentifier/core/widgets/app_colors.dart';
import 'package:plantidentifier/features/auth/presentaion/cubit/auth_cubit.dart';
import 'package:plantidentifier/features/auth/presentaion/cubit/auth_state.dart';

import 'widgets/custom_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final emergencyContactController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    emergencyContactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            // ???? ???????
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Account Created Successfully")),
            );

            Navigator.pushReplacementNamed(context, "/login");
          }

          if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0xffe9f3e4), Color(0xffd7e8c9)],
              ),
            ),
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Text(
                        "Sign Up",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                       const Text(
                          "create an account to continue",
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      const SizedBox(height: 30),

                      CustomField(
                        label: "* Full Name",
                        controller: nameController,
                      ),
                      const SizedBox(height: 12),

                      CustomField(
                        label: "* Email",
                        controller: emailController,
                      ),
                      const SizedBox(height: 12),

                      /// Password
                      CustomField(
                        label: "* Password",
                        isPassword: true,
                        controller: passwordController,
                      ),
                      const SizedBox(height: 12),

                      /// Confirm Password
                      CustomField(
                        label: "* Confirm Password",
                        isPassword: true,
                        controller: confirmPasswordController,
                      ),
                      const SizedBox(height: 12),

                      CustomField(
                        label: "* emergencyContact",
                        isPassword: false,
                        controller: emergencyContactController,
                      ),
                      const SizedBox(height: 20),

                      /// Button
                      state is AuthLoading
                          ? const CircularProgressIndicator()
                          : ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff7fbf73),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 40,
                                vertical: 12,
                              ),
                            ),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                if (passwordController.text !=
                                    confirmPasswordController.text) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Passwords do not match"),
                                    ),
                                  );
                                  return;
                                }

                                context.read<AuthCubit>().signup(
                                  emailController.text.trim(),

                                  passwordController.text.trim(),
                                  nameController.text.trim(),
                                  emergencyContactController.text.trim()
                                );
                              }
                            },
                            child: const Text(
                              "SIGN UP",
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                           const SizedBox(height: 25),
              Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Already have an account? ? ", style: TextStyle(color: Colors.black54)),
                            GestureDetector(
                              onTap: () => GoRouter.of(context).pushNamed(AppRoutes.loginesceen),
                              child:  Text(
                                "Login",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.darkGreen,
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

