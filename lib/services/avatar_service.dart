import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class AvatarService {
  final ImagePicker _picker = ImagePicker();

  Future<String?> pickAndSaveAvatar() async {
    final XFile? pickedImage = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedImage == null) return null;

    final directory = await getApplicationDocumentsDirectory();

    final avatarDirectory = Directory(
      '${directory.path}/avatars',
    );

    if (!await avatarDirectory.exists()) {
      await avatarDirectory.create(recursive: true);
    }

    final extension = pickedImage.name.contains('.')
        ? pickedImage.name.substring(pickedImage.name.lastIndexOf('.'))
        : '.jpg';

    final avatarFile = File(
      '${avatarDirectory.path}/avatar_${DateTime.now().millisecondsSinceEpoch}$extension',
    );

    await File(pickedImage.path).copy(avatarFile.path);

    return avatarFile.path;
  }
}