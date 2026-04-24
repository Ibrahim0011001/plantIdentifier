 import 'dart:io';



import 'package:firebase_storage/firebase_storage.dart';

import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:image_picker/image_picker.dart';

import 'package:test123/features/community/data/model/community_post_model.dart';

import 'package:test123/features/community/presentaion/cubit/community_cubit.dart';

import 'package:test123/features/home/presntaion/cubit/camera_cubit.dart';

import 'package:test123/features/home/presntaion/cubit/camera_state.dart';



class PostDialogs {

  /// ================== ADD ==================

  static Future<void> showAdd(BuildContext context) async {

    final descController = TextEditingController();

    final imageController = TextEditingController();

    final cubit = context.read<CommunityCubit>();

    final currentUser = cubit.getCurrentUser();



    await showDialog(

      context: context,

      builder: (_) => AlertDialog(

        title: const Text("Add New Post"),

        content: SingleChildScrollView(

          child: Column(

            mainAxisSize: MainAxisSize.min,

            children: [

              if (currentUser != null) _userHeader(currentUser),



              const SizedBox(height: 12),



              _descField(descController),



              const SizedBox(height: 12),



 _imageField(

        imageController ,(){}

          ),          

                    ],

          ),

        ),

        actions: [

          _cancelBtn(context),

          _primaryBtn(

            text: "Add Post",

            onPressed: () async {

              if (descController.text.trim().isEmpty) {

                _snack(context, 'Please enter a description');

                return;

              }



              if (currentUser == null) {

                _snack(context, 'Please login to create a post');

                return;

              }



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

                  "allergic": 0

                },

                userVotes: const {},

                timestamp: DateTime.now(),

              );



              await cubit.createPost(post);

              if (context.mounted) Navigator.pop(context);

            },

          ),

        ],

      ),

    );

  }



  /// ================== EDIT ==================

  static Future<void> showEdit(

    BuildContext context,

    CommunityPostModel post,

  ) async {

    final descController = TextEditingController(text: post.description);

    final imageController =

        TextEditingController(text: post.imageUrl ?? '');



    final cubit = context.read<CommunityCubit>();



    await showDialog(

      context: context,

      builder: (_) => AlertDialog(

        title: const Text("Edit Post"),

        content: Column(

          mainAxisSize: MainAxisSize.min,

          children: [

            _descField(descController),

            const SizedBox(height: 12),

 _imageField(

  imageController,

  (){}

          ),          ],

        ),

        actions: [

          _cancelBtn(context),

          _primaryBtn(

            text: "Update",

            onPressed: () async {

              final updates = <String, dynamic>{};



              if (descController.text.trim() != post.description) {

                updates['description'] = descController.text.trim();

              }



              final newImage = imageController.text.trim().isEmpty

                  ? null

                  : imageController.text.trim();



              if (newImage != post.imageUrl) {

                updates['imageUrl'] = newImage;

              }



              if (updates.isNotEmpty) {

                await cubit.updatePost(post.id, updates);

              }



              if (context.mounted) Navigator.pop(context);

            },

          ),

        ],

      ),

    );

  }



  /// ================== DELETE ==================

  static Future<bool> showDelete(BuildContext context) async {

    return await showDialog<bool>(

          context: context,

          builder: (_) => AlertDialog(

            title: const Text('Delete Post'),

            content:

                const Text('Are you sure you want to delete this post?'),

            actions: [

              _cancelBtn(context, result: false),

              TextButton(

                onPressed: () => Navigator.pop(context, true),

                style: TextButton.styleFrom(

                    foregroundColor: Colors.red),

                child: const Text('Delete'),

              ),

            ],

          ),

        ) ??

        false;

  }



  /// ================== HELPERS ==================



  static Widget _userHeader(dynamic user) {

    final name = user.displayName ?? user.email ?? 'User';



    return Container(

      padding: const EdgeInsets.all(8),

      decoration: BoxDecoration(

        color: Colors.green[50],

        borderRadius: BorderRadius.circular(8),

      ),

      child: Row(

        children: [

          CircleAvatar(

            backgroundColor: Colors.green[200],

            child: Text(

              name.isNotEmpty ? name[0].toUpperCase() : 'U',

            ),

          ),

          const SizedBox(width: 12),

          Expanded(

            child: Text(

              name,

              style: const TextStyle(fontWeight: FontWeight.bold),

            ),

          ),

        ],

      ),

    );

  }



  static Widget _descField(TextEditingController controller) {

    return TextField(

      controller: controller,

      maxLines: 3,

      decoration: const InputDecoration(

        hintText: "Description",

        border: OutlineInputBorder(),

      ),

    );

  }

/////////////////////

static Widget _imageField(TextEditingController controller, VoidCallback onRefresh) {

  return Column(

    children: [

      Row(

        children: [

          Expanded(

            child: TextField(

              controller: controller,

              readOnly: true, // نمنع الكتابة اليدوية لتجنب الأخطاء

              decoration: InputDecoration(

                hintText: controller.text.isEmpty ? "Pick an image" : "Image selected",

                border: const OutlineInputBorder(),

                prefixIcon: controller.text.isNotEmpty ? const Icon(Icons.check_circle, color: Colors.green) : null,

              ),

            ),

          ),

          IconButton(

            icon: const Icon(Icons.photo_library, color: Colors.green),

            onPressed: () async {

              final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);

              if (pickedFile != null) {

                controller.text = pickedFile.path;

                onRefresh(); // لتحديث واجهة الدايلوج فوراً

              }

            },

          ),

          IconButton(

            icon: const Icon(Icons.camera_alt, color: Colors.green),

            onPressed: () async {

              final pickedFile = await ImagePicker().pickImage(source: ImageSource.camera);

              if (pickedFile != null) {

                controller.text = pickedFile.path;

                onRefresh();

              }

            },

          ),

        ],

      ),

      if (controller.text.isNotEmpty) ...[

        const SizedBox(height: 10),

        ClipRRect(

          borderRadius: BorderRadius.circular(8),

          child: Image.file(File(controller.text), height: 100, width: double.infinity, fit: BoxFit.cover),

        ),

      ]

    ],

  );

}

///////////////////

  static Widget _cancelBtn(BuildContext context, {dynamic result}) {

    return TextButton(

      onPressed: () => Navigator.pop(context, result),

      child: const Text("Cancel"),

    );

  }



  static Widget _primaryBtn({

    required String text,

    required VoidCallback onPressed,

  }) {

    return ElevatedButton(

      onPressed: onPressed,

      style: ElevatedButton.styleFrom(

        backgroundColor: Colors.green[700],

      ),

      child: Text(text),

    );

  }



  static void _snack(BuildContext context, String msg) {

    ScaffoldMessenger.of(context)

        .showSnackBar(SnackBar(content: Text(msg)));

  }



  /// ================== DATE FORMAT ==================

  static String formatDate(DateTime date) {

    final diff = DateTime.now().difference(date);



    if (diff.inDays > 7) {

      return '${date.day}/${date.month}/${date.year}';

    } else if (diff.inDays > 0) {

      return '${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago';

    } else if (diff.inHours > 0) {

      return '${diff.inHours} hour${diff.inHours > 1 ? 's' : ''} ago';

    } else if (diff.inMinutes > 0) {

      return '${diff.inMinutes} minute${diff.inMinutes > 1 ? 's' : ''} ago';

    } else {

      return 'Just now';

    }

  }
 
}