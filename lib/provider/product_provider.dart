import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/product.dart';
import '../db/database_helper.dart';

class ProductProvider extends ChangeNotifier {
  final List<Product> _products = [];
  List<Product> get products => _products;

  void addProduct(Product product) {
    _products.add(product);
    notifyListeners();
  }

  void deleteProduct(int index) {
    _products.removeAt(index);
    notifyListeners();
  }

  Future<String> exportToCSV() async {
    // Request runtime storage permission on Android
    if (Platform.isAndroid) {
      // First try the normal storage permission
      var storageStatus = await Permission.storage.status;
      if (!storageStatus.isGranted) {
        storageStatus = await Permission.storage.request();
      }

      // If still not granted, try manageExternalStorage (Android 11+)
      if (!storageStatus.isGranted) {
        final manageStatus = await Permission.manageExternalStorage.request();
        if (!manageStatus.isGranted) {
          throw Exception('Storage permission denied');
        }
      }
    }

    // Ensure we export latest data from DB
    final db = DatabaseHelper.instance;
    final productsFromDb = await db.getAllProducts();
    if (productsFromDb.isEmpty) {
      throw Exception('No products to export');
    }

    final rows = <List<dynamic>>[
      ['Name', 'Quantity', 'Price'],
      ...productsFromDb.map(
        (p) => [p.name, p.quantity, p.price.toStringAsFixed(2)],
      ),
    ];
    final csvData = const ListToCsvConverter().convert(rows);

    // Try public external document directory first, fallback to app docs
    Directory? baseDir;
    try {
      final exts = await getExternalStorageDirectories(
        type: StorageDirectory.documents,
      );
      if (exts != null && exts.isNotEmpty) {
        baseDir = exts.first;
      } else {
        baseDir = await getExternalStorageDirectory();
      }
    } catch (_) {
      baseDir = null;
    }
    baseDir ??= await getApplicationDocumentsDirectory();

    // Create /storekeeper folder
    final folder = Directory(p.join(baseDir.path, 'storekeeper'));
    if (!await folder.exists()) {
      await folder.create(recursive: true);
    }

    final fileName = 'products_${DateTime.now().millisecondsSinceEpoch}.csv';
    final filePath = p.join(folder.path, fileName);
    final file = File(filePath);

    await file.writeAsString(csvData);
    return file.path;
  }
}
