import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../database_helper.dart';
import 'item.dart';

class ItemModel extends ChangeNotifier {
  final List<Item> _items = [];
  final ImagePicker imagePicker = ImagePicker();
  List<File> selectedImages = [];
  final DatabaseHelper _dbHelper = DatabaseHelper();

  List<Item> get items => _items;

  ItemModel() {
    _loadItems();
  }

  void addItem({
    required List<File> itemImages,
    required String title,
    required String body,
    required bool favorite,
  }) async {
    Item item = Item(
      images: itemImages,
      title: title,
      body: body,
      favorite: favorite,
    );
    await _dbHelper.insertItem(item);
    _items.add(item);
    notifyListeners();
  }

  void removeItem(int index) async {
    Item item = _items[index];
    if (item.id != null) {
      await _dbHelper.deleteItem(item.id!);
    }
    _items.removeAt(index);
    notifyListeners();
  }

  Future<void> imageSelector() async {
    final List<XFile> images = await imagePicker.pickMultiImage();
    if (images != null && images.isNotEmpty) {
      selectedImages.addAll(images.map((image) => File(image.path)));
      notifyListeners();
    }
  }

  void removeImage(File image) {
    selectedImages.remove(image);
    notifyListeners();
  }

  Item? _selectedItem;
  Item? get selectedItem => _selectedItem;

  void selectItem(Item item) {
    _selectedItem = item;
    notifyListeners();
  }

  Future<void> _loadItems() async {
    _items.clear();
    _items.addAll(await _dbHelper.getItems());
    notifyListeners();
  }
}
