import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:plantidentifier/core/core.dart';

import 'package:plantidentifier/core/services/emergency_service.dart';
import 'package:plantidentifier/features/home/data/model/plant_result_model.dart';
import 'package:plantidentifier/features/home/data/repo/plant_repo.dart';
import 'package:plantidentifier/features/home/presntaion/screens/result/widgets/plant_info_card.dart';
import 'package:plantidentifier/features/home/presntaion/screens/result/widgets/plant_location_map.dart';
import 'package:plantidentifier/features/home/presntaion/screens/result/widgets/result_app_bar.dart';
import 'package:plantidentifier/features/home/presntaion/screens/result/widgets/result_advice_section.dart';
import 'package:plantidentifier/features/home/presntaion/screens/result/widgets/result_action_buttons.dart';
import 'package:plantidentifier/features/home/presntaion/screens/result/widgets/plant_image_display.dart';

class ResultScreen extends StatefulWidget {
  final PlantResultModel result;

  const ResultScreen({super.key, required this.result});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late PlantResultModel currentResult;
  late PlantRepo repo;
  bool isSaving = false;
  bool isSaved = false;

  @override
  void initState() {
    super.initState();
    currentResult = widget.result;
    repo = PlantRepo(FirebaseFirestore.instance, FirebaseAuth.instance);
    _checkIfAlreadySaved();
  }

  /// Check if plant is already saved in Firebase
  Future<void> _checkIfAlreadySaved() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final snapshot =
          await FirebaseFirestore.instance
              .collection("plants")
              .where("userId", isEqualTo: user.uid)
              .where("imageUrl", isEqualTo: currentResult.imageUrl)
              .get();

      if (snapshot.docs.isNotEmpty) {
        setState(() {
          isSaved = true;
        });
      }
    } catch (e) {
      debugPrint("Error checking saved status: $e");
    }
  }

  /// Called when location is saved from map widget
  void _onLocationSaved(PlantResultModel updatedResult) {
    setState(() {
      currentResult = updatedResult;
    });

    if (isSaved) {
      _updateLocationOnly(updatedResult.location);
    } else {
      _savePlantToFirebase(updatedResult);
    }
  }

  /// Update only the location of an already saved plant
  Future<void> _updateLocationOnly(Map<String, dynamic>? location) async {
    if (location == null) return;

    setState(() {
      isSaving = true;
    });

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final snapshot =
          await FirebaseFirestore.instance
              .collection("plants")
              .where("userId", isEqualTo: user.uid)
              .where("imageUrl", isEqualTo: currentResult.imageUrl)
              .get();

      if (snapshot.docs.isNotEmpty) {
        await snapshot.docs.first.reference.update({"location": location});

        if (mounted) {
          showSuccessSnackBar(context, "📍 Location saved successfully!");
        }
      }
    } catch (e) {
      if (mounted) {
        showErrorSnackBar(context, "❌ Error saving location: $e");
      }
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  /// Save plant to Firebase
  Future<void> _savePlantToFirebase(PlantResultModel plant) async {
    setState(() {
      isSaving = true;
    });

    try {
      await repo.savePlantAnalysis(plant);

      setState(() {
        isSaved = true;
      });

      if (mounted) {
        showSuccessSnackBar(context, "✅ Plant saved successfully!");
      }
    } catch (e) {
      if (mounted) {
        showErrorSnackBar(context, "❌ Error saving: $e");
      }
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  /// Handle emergency call button press
  Future<void> _handleEmergencyCall() async {
    await EmergencyService.callEmergencyContact();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ResultAppBar(result: currentResult),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              PlantImageDisplay(result: currentResult),
              const SizedBox(height: 16),
              PlantInfoCard(result: currentResult),
              const SizedBox(height: 16),
              PlantLocationMap(
                result: currentResult,
                onLocationSaved: _onLocationSaved,
              ),
              const SizedBox(height: 16),
              ResultAdviceSection(result: currentResult),
              const SizedBox(height: 20),
              ResultActionButtons(
                result: currentResult,
                isSaved: isSaved,
                isSaving: isSaving,
                onSave: () => _savePlantToFirebase(currentResult),
                onEmergencyCall: _handleEmergencyCall,
              ),
            ],
          ),

          if (isSaving)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text("Saving plant..."),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

