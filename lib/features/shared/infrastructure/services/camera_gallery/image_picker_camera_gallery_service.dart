import 'package:image_picker/image_picker.dart';
import 'package:yes_no_app/features/shared/infrastructure/services/camera_gallery/camera_gallery_service.dart';

class ImagePickerCameraGalleryService extends CameraGalleryService {
  final ImagePicker _imagePicker = ImagePicker();

  @override
  Future<String?> selectImageFromGallery() async {
    // Wait while the user selects the image
    final XFile? photo = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );

    if (photo == null) return null;

    return photo.path;
  }

  @override
  Future<String?> takePhotoFromCamera() async {
    // Wait while the user takes the photo
    final XFile? photo = await _imagePicker.pickImage(
      source: ImageSource.camera,
    );

    if (photo == null) return null;

    return photo.path;
  }
}
