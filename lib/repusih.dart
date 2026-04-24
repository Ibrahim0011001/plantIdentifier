//camers screen
/*import 'package:flutter/material.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  bool _hasImage = false; // مجرد للـ UI simulation

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50], // الخلفية الموحدة
     
      body: Center(
        child: !_hasImage
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    margin: const EdgeInsets.symmetric(horizontal: 24),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Icon(Icons.camera_alt,
                              size: 80, color: Colors.green[700]),
                          const SizedBox(height: 15),
                          const Text(
                            "Take a photo or choose from gallery",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 18, color: Colors.black87),
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton.icon(
                            onPressed: () => setState(() => _hasImage = true),
                            icon: const Icon(Icons.camera_alt,size: 22
                            ),
                            label: const Text('Take Photo',style: TextStyle(color: Colors.white,fontSize: 22

                            ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green[300],
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 65
                                , vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: () => setState(() => _hasImage = true),
                            icon: const Icon(Icons.photo_library,size: 22
                            ),
                            label: const Text('Choose from Gallery',style: TextStyle(color: Colors.white,fontSize: 20

                            ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green[300],
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 30, vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    margin: const EdgeInsets.symmetric(horizontal: 24),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        height: 250,
                        color: Colors.green[100],
                        child: const Center(
                          child: Icon(Icons.image,
                              size: 100, color: Colors.green),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.analytics),
                    label: const Text('Analyze'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => setState(() => _hasImage = false),
                    child: const Text(
                      'Choose another image',
                      style: TextStyle(color: Colors.green),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
   appBar: AppBar(
        title: const Text("Identify Plant"),
        backgroundColor: Colors.green[700],
        centerTitle: true,
        elevation: 0,
      ),
      ظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظظ
      نميسممممممممممممممممممممممممممممممممممممممممممممم
      import 'dart:io';
import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:test123/features/home/data/model/plant_result_model.dart';
import '../../data/repo/plant_repo.dart';
import 'camera_state.dart';

class CameraCubit extends Cubit<CameraState> {
  final PlantRepo repo;
  final ImagePicker picker = ImagePicker();

  CameraCubit(this.repo) : super(CameraInitial());

  /// 📸 اختيار صورة وتحليلها
  Future<void> pickImage(ImageSource source) async {
    try {
      emit(CameraLoading());

      final pickedFile = await picker.pickImage(source: source);

      if (pickedFile == null) {
        emit(CameraInitial());
        return;
      }

      // تحويل الصورة ل base64
      final bytes = await pickedFile.readAsBytes();
      final base64Image = base64Encode(bytes);

      // تحليل النبات
      final resultData = await repo.analyzePlant(base64Image);

      // إنشاء PlantResultModel
      final plantResult = PlantResultModel(
        name: resultData['name'] ?? 'Unknown',
        poisonous: resultData['poisonous'] ?? false,
        confidence: resultData['confidence'] ?? 0.0,
        category: 'Unknown',
        safety: List<String>.from(resultData['safety'] ?? []),
        imageUrl: pickedFile.path,
        location: null,
      );

      // حفظ في Repo (Firestore أو Local)
      await repo.saveResult(plantResult);

      emit(CameraSuccess(plantResult));
    } catch (e) {
      emit(CameraError(e.toString()));
    }
  }

  /// 📍 تحديث الموقع للنبات بعد اختيار من الخريطة
  Future<void> updateLocation(
    PlantResultModel result,
    Map<String, double> location,
  ) async {
    final updatedResult = result.copyWith(location: location);

    await repo.saveResult(updatedResult);

    emit(CameraSuccess(updatedResult));
  }
}
}*/
   /*  final plants =
                    docs
                        .map(
                          (doc) => PlantResultModel.fromMap(
                            doc.data() as Map<String, dynamic>,
                          ),
                        )
                        .where((plant) {
                          if (filter == "poisonous") return plant.poisonous;
                          if (filter == "safe") return !plant.poisonous;
                          return true;
                        })
                        .toList();*/