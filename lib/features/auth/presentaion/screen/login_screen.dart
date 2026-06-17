import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:plantidentifier/core/core.dart';
import 'package:plantidentifier/core/routing/app_routing.dart';
import 'package:plantidentifier/features/auth/presentaion/cubit/auth_cubit.dart';
import 'package:plantidentifier/features/auth/presentaion/cubit/auth_state.dart';
import 'package:plantidentifier/features/auth/presentaion/screen/widgets/custom_field.dart';

import 'widgets/custom_input.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            GoRouter.of(context).pushReplacement(AppRoutes.homescreen);
          }
          if (state is AuthError) {
            showErrorSnackBar(context, state.message);
            log(state.message);
          }
        },
        builder: (context, state) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xfff1f8ee), Color(0xffd7e8c9)],
              ),
            ),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.lock_outline_rounded, size: 70, color: AppColors.primaryGreen),
                        const SizedBox(height: 15),
                        const Text(
                          "Welcome Back",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: AppColors.darkGreen,
                          ),
                        ),
                        const Text(
                          "Sign in to continue your journey",
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        const SizedBox(height: 40),

                        CustomField(
                          label: "Email Address",
                          isPassword: false,
                          controller: emailController,
                        ),
                        const SizedBox(height: 20),

                        CustomField(
                          label: "Password",
                          isPassword: true,
                          controller: passwordController,
                        ),
                        
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: const Text("Forgot Password?", style: TextStyle(color: AppColors.darkGreen)),
                          ),
                        ),
                        const SizedBox(height: 20),

                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: state is AuthLoading
                              ? const Center(child: CircularProgressIndicator(color: AppColors.primaryGreen))
                              : CustomInput(text: 'Login', onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                      context.read<AuthCubit>().login(
                                            emailController.text.trim(),
                                            passwordController.text.trim(),
                                          );
                                    }
                              },)
                        ),

                        const SizedBox(height: 25),

                        /// Sign Up Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("New here? ", style: TextStyle(color: Colors.black54)),
                            GestureDetector(
                              onTap: () => GoRouter.of(context).pushNamed(AppRoutes.signupscreen),
                              child: const Text(
                                "Create Account",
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
            ),
          );
        },
      ),
    );
  }}

