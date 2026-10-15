import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class FilePickerService {
  static Future<File?> pickFile({
    required BuildContext context,
    required String title,
    bool allowMultiple = false,
    List<String>? allowedExtensions,
  }) async {
    return await _showFileSourceModal(
      context: context,
      title: title,
      allowMultiple: allowMultiple,
      allowedExtensions: allowedExtensions,
    );
  }

  static Future<File?> _showFileSourceModal({
    required BuildContext context,
    required String title,
    bool allowMultiple = false,
    List<String>? allowedExtensions,
  }) async {
    return await showModalBottomSheet<File?>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => FileSourceBottomSheet(
        title: title,
        allowMultiple: allowMultiple,
        allowedExtensions: allowedExtensions,
      ),
    );
  }
}

class FileSourceBottomSheet extends StatelessWidget {
  final String title;
  final bool allowMultiple;
  final List<String>? allowedExtensions;

  const FileSourceBottomSheet({
    super.key,
    required this.title,
    this.allowMultiple = false,
    this.allowedExtensions,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Choose Source',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(
              Icons.photo_library,
              color: Colors.blue,
              size: 24,
            ),
            title: const Text('Gallery'),
            subtitle: const Text('Select from photo library'),
            onTap: () async {
              Navigator.pop(context);
              await _pickFromGallery(context);
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.camera_alt,
              color: Colors.green,
              size: 24,
            ),
            title: const Text('Camera'),
            subtitle: const Text('Take a new photo'),
            onTap: () async {
              Navigator.pop(context);
              await _pickFromCamera(context);
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Future<void> _pickFromGallery(BuildContext context) async {
    try {
      final permission = await Permission.photos.request();
      if (!permission.isGranted) {
        _showPermissionDialog(
            context, 'Photos permission is required to access gallery');
        return;
      }

      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        _handleSelectedFile(context, File(image.path));
      }
    } catch (e) {
      _showErrorDialog(context, 'Error accessing gallery: $e');
    }
  }

  Future<void> _pickFromCamera(BuildContext context) async {
    try {
      final permission = await Permission.camera.request();
      if (!permission.isGranted) {
        _showPermissionDialog(
            context, 'Camera permission is required to take photos');
        return;
      }

      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        _handleSelectedFile(context, File(image.path));
      }
    } catch (e) {
      _showErrorDialog(context, 'Error accessing camera: $e');
    }
  }

  void _handleSelectedFile(BuildContext context, File file) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('File selected: ${file.path.split('/').last}'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showPermissionDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Permission Required'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: const Text('Settings'),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
