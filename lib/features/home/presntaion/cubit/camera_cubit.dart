/*import 'dart:io';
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

    final pickedFile =
        await picker.pickImage(source: source);

    if (pickedFile == null) {
      emit(CameraInitial());
      return;
    }

    final result =
        await repo.identifyPlant(File(pickedFile.path));

    await repo.savePlantAnalysis(result);

    emit(CameraSuccess(result));
  } catch (e) {
    emit(CameraError(e.toString()));
  }
}

  /// 📍 تحديث الموقع للنبات بعد اختيار من الخريطة
  Future<void> updateLocation(
    PlantUserModel result,
    Map<String, double> location,
  ) async {
    final updatedResult = result.(location: location);

    await repo.savePlantAnalysis(updatedResult);

    emit(CameraSuccess(updatedResult));
  }}*/
  import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:test123/features/home/data/model/plant_result_model.dart';
import 'package:test123/features/home/data/repo/plant_repo.dart';

import 'camera_state.dart';

class CameraCubit extends Cubit<CameraState> {
  final PlantRepo repo;
  final ImagePicker picker = ImagePicker();

  CameraCubit(this.repo) : super(CameraInitial());

  Future<void> pickImage(ImageSource source) async {
  

    try {
      emit(CameraLoading());
      final pickedFile = await picker.pickImage(source: source);
      if (pickedFile == null) {
        emit(CameraInitial());
        return;
      }

      final result = await repo.identifyPlant(File(pickedFile.path));
      await repo.savePlantAnalysis(result);
      emit(CameraSuccess(result));
    } catch (e) {
      emit(CameraError(e.toString()));
    }
  }

  void updateLocation(PlantResultModel result, Map<String, double> location) async {
    final updatedResult = result.copyWith(location: location);
    // يمكنك تحديث Firestore هنا لو أردت
    emit(CameraSuccess(updatedResult));
  }
}
