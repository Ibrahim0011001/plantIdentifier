import '../../data/model/plant_result_model.dart';

abstract class CameraState {}

class CameraInitial extends CameraState {}

class CameraLoading extends CameraState {}

class CameraSuccess extends CameraState {
  final PlantResultModel result;

  var imagePath;
  CameraSuccess(this.result);
}

class CameraError extends CameraState {
  final String message;
  CameraError(this.message);
}