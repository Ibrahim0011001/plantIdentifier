

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:plantidentifier/core/core.dart';
import 'package:plantidentifier/features/community/data/model/community_post_model.dart';
import 'package:plantidentifier/features/community/presentaion/cubit/community_cubit.dart';
import 'package:plantidentifier/features/community/presentaion/screens/widgets/image.field.dart';
import 'package:plantidentifier/features/community/presentaion/screens/widgets/user_header.dart';
import 'package:plantidentifier/features/community/presentaion/screens/widgets/post_description_field.dart';
import 'package:plantidentifier/features/community/presentaion/screens/widgets/post_submit_button.dart';



class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final descController = TextEditingController();
  final imageController = TextEditingController();
  bool isPosting = false;

  @override
  void dispose() {
    descController.dispose();
    imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CommunityCubit>();
    final currentUser = cubit.getCurrentUser();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Add New Post"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // User Header
            if (currentUser != null) UseerHeader(user: currentUser),
            const SizedBox(height: 16),

            // Description Field
            PostDescriptionField(controller: descController),
            const SizedBox(height: 16),

            // Image Field
            ImageField(
              controller: imageController,
              onRefresh: () {},
            ),
            const SizedBox(height: 24),

            // Submit Button
            PostSubmitButton(
              isLoading: isPosting,
              onPressed: () => _handlePostSubmit(context, cubit, currentUser),
            ),
          ],
        ),
      ),
    );
  }

  /// Handle post submission

  Future<void> _handlePostSubmit(
    BuildContext context,
    CommunityCubit cubit,
    dynamic currentUser,
  ) async {
    // Validate inputs
    if (descController.text.trim().isEmpty) {
      showWarningSnackBar(context, 'Please enter a description');
      return;
    }

    if (currentUser == null) {
      showWarningSnackBar(context, 'Please login to create a post');
      return;
    }

    // Create post
    setState(() {
      isPosting = true;
    });

    try {
      final post = CommunityPostModel(
        id: "",
        userId: currentUser.uid,
        userName: currentUser.displayName ??
            currentUser.email?.split('@').first ??
            "User",
        description: descController.text.trim(),
        imageUrl: imageController.text.trim().isEmpty
            ? null
            : imageController.text.trim(),
        votes: const {
          "poisonous": 0,
          "notPoisonous": 0,
          "allergic": 0,
        },
        userVotes: const {},
        timestamp: DateTime.now(),
      );

      await cubit.createPost(post);

      if (mounted) {
        Navigator.pop(context);
        showSuccessSnackBar(context, "Post added successfully!");
      }
    } catch (e) {
      if (mounted) {
        showErrorSnackBar(context, "Error adding post: $e");
      }
    } finally {
      if (mounted) {
        setState(() {
          isPosting = false;
        });
      }
    }
  }}

