import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'package:letscook/creations_view.dart';

class UploadCreationsView extends StatefulWidget {
  const UploadCreationsView({super.key});

  @override
  State<UploadCreationsView> createState() => _UploadCreationsViewState();
}

class _UploadCreationsViewState extends State<UploadCreationsView> {
  File? _picture;
  final picker = ImagePicker();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  String _privacy = 'private';

  @override
  void initState() {
    super.initState();
    _askCameraUse();
  }

  Future<void> _askCameraUse() async {
    var status = await Permission.camera.status;
    if (!status.isGranted) {
      await Permission.camera.request();
    }
  }

  Future<void> _fillPicture() async {
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      setState(() {
        _picture = File(photo.path);
      });
    }
  }

  void uploadNewCreation() {
  if (_picture != null && _nameController.text.isNotEmpty && _descController.text.isNotEmpty) {
    Navigator.pop(context, {
      'image': _picture!,
      'name': _nameController.text,
      'description': _descController.text,
      'privacy': _privacy,
    });
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Please fill out all fields and take a picture!")),
    );
  }
}


  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload Your Creation")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: _fillPicture,
              child: Container(
                height: 350,
                color: Colors.grey[200],
                alignment: Alignment.center,
                child: _picture == null ? const Icon(Icons.camera_alt, size: 50, color: Colors.grey) : Image.file(_picture!, fit: BoxFit.cover, width: double.infinity),
              ),
            ),
            const SizedBox(height: 4),
            const Text('Privacy'),
            Row(
              children: [
                Expanded(
                  child: RadioListTile(
                    title: const Text('Private'),
                    value: 'private',
                    groupValue: _privacy,
                    onChanged: (value) => setState(() => _privacy = value!),
                  ),
                ),
                Expanded(
                  child: RadioListTile(
                    title: const Text('Public'),
                    value: 'public',
                    groupValue: _privacy,
                    onChanged: (value) => setState(() => _privacy = value!),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Name of Recipe'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(controller: _nameController),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Description'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(controller: _descController, maxLines: 3),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: uploadNewCreation,
              child: const Text("Upload This Post!"),
            ),
          ],
        ),
      ),
    );
  }
}