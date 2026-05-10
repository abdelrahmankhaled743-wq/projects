import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import '../database_helper.dart';
import 'user.dart';

class UserModel extends ChangeNotifier {
  final ImagePicker imagePicker = ImagePicker();
  final DatabaseHelper _dbHelper = DatabaseHelper();

  User? _user;
  User? get user => _user;

  UserModel() {
    _loadUserData();
  }

  Future<void> imageSelector(ImageSource source) async {
    final XFile? image = await imagePicker.pickImage(source: source);
    if (image != null) {
      final File imageFile = File(image.path);

      if (_user != null) {
        _user?.image = imageFile;
      } else {
        _user = User(
          name: "User",
          bio: "Code Sleep Eat Repeat",
          image: imageFile,
        );
      }

      await _saveUserData();
      notifyListeners();
    }
  }

  Future<void> _saveUserData() async {
    if (_user != null) {
      Map<String, dynamic> userMap = {
        'name': _user!.name,
        'bio': _user!.bio,
        'imagePath': _user!.image?.path,
      };
      await _dbHelper.insertUser(userMap);
    }
  }

  Future<void> _loadUserData() async {
    Map<String, dynamic>? userMap = await _dbHelper.getUser();
    if (userMap != null) {
      _user = User(
        name: userMap['name'],
        bio: userMap['bio'],
        image: userMap['imagePath'] != null ? File(userMap['imagePath']) : null,
      );
    }
    notifyListeners();
  }
}
