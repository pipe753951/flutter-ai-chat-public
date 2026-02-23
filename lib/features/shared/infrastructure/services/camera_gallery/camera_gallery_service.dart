enum PhotoImageSource {camera, gallery}

abstract class CameraGalleryService {
  Future<String?> takePhotoFromCamera();
  Future<String?> selectImageFromGallery();
}
