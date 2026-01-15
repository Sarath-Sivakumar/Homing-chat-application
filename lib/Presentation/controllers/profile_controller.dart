import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:homing/Data/repositories/userRepository.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../config/utils/ui_utils.dart';

class ProfileController {
  final ImagePicker _picker = ImagePicker();

  Future<Uint8List?> selectImage() async {
    final pickedImage = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      final imageFile = File(pickedImage.path);
      final compressedImage = await compressImage(imageFile);
      return compressedImage;
    }
    return null;
  }

  ///Compress Image
  Future<Uint8List?> compressImage(File imageFile) async {
    final tempDir = await getTemporaryDirectory();
    final tempPath = tempDir.path;
    final compressedFile = await FlutterImageCompress.compressAndGetFile(
      imageFile.path,
      '$tempPath/${DateTime.now().millisecondsSinceEpoch}.jpg',
      quality: 70,
    );

    if (compressedFile != null) {
      final compressedImage = await compressedFile.readAsBytes();
      return compressedImage;
    }
    return null;
  }

  /// Online Status controller
  void setOnline() async {
    String userId = await getPhoneNumber();
    UserRepository().changeOnlineStatusTrue(userId);
  }

  void setOffline() async {
    String userId = await getPhoneNumber();
    UserRepository().changeOnlineStatusFalse(userId);
  }

  /// Message Typing Status controller
  void setTyping() async {
    String userId = await getPhoneNumber();
    UserRepository().changeTypingStatusTrue(userId);
  }

  void setNotTyping() async {
    String userId = await getPhoneNumber();
    UserRepository().changeTypingStatusFalse(userId);
  }

  // ///Update message status on basis of user status
  // Future<MessageStatus> setMessageStatusFromUserStatus(String userId) async {
  //   bool isOnline = await UserRepository().checkUserOnline(userId);
  //   if (isOnline) {
  //     return MessageStatus.read;
  //   } else {
  //     return MessageStatus.received;
  //   }
  // }
}
