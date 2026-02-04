import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nearbuy/core/constants/keys.dart';

class CloudinaryService {
  final CloudinaryPublic _cloudinary = CloudinaryPublic(
    CloudinaryConstants.cloudName,
    CloudinaryConstants.profilePreset,
    cache: false,
  );

  Future<Map<String, String>> uploadProfileImage(XFile image) async {
    final response = await _cloudinary.uploadFile(
      CloudinaryFile.fromFile(image.path),
    );

    return {"url": response.secureUrl, "publicId": response.publicId};
  }

  /// Upload multiple images (product images)
  Future<List<Map<String, String>>> uploadProductImages(
    List<XFile> images,
  ) async {
    final List<Map<String, String>> urls = [];

    try {
      final productCloudinary = CloudinaryPublic(
        CloudinaryConstants.cloudName,
        CloudinaryConstants.productPreset,
        cache: false,
      );

      for (final image in images) {
        final response = await productCloudinary.uploadFile(
          CloudinaryFile.fromFile(
            image.path,
            resourceType: CloudinaryResourceType.Image,
          ),
        );
        ;
        urls.add({"url": response.secureUrl, "publicId": response.publicId});
      }

      return urls;
    } catch (e) {
      throw Exception("Product image upload failed");
    }
  }
}
