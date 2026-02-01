import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';

enum VerificationStatus { pending, verified, rejected }

class DoctorProfileScreen extends StatefulWidget {
  const DoctorProfileScreen({super.key});

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {
  bool isEditing = false;

  late final TextEditingController nameController;
  late final TextEditingController phoneController;
  late final TextEditingController emailController;
  final bioController = TextEditingController();

  File? certificateFile;
  File? idFrontFile;
  File? idBackFile;

  VerificationStatus status = VerificationStatus.pending;

  @override
  void initState() {
    super.initState();

    final auth = context.read<AuthProvider>();

    nameController = TextEditingController(
      text: auth.fullName ?? '',
    );

    phoneController = TextEditingController(
      text: auth.phone ?? '',
    );

    emailController = TextEditingController(
      text: auth.phone ?? '', 
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctor Profile'),
        actions: [
          IconButton(
            icon: Icon(isEditing ? Icons.save : Icons.edit),
            onPressed: () {
              setState(() => isEditing = !isEditing);
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _field('Full Name', nameController),
          _field('Phone Number', phoneController),
          _field('Email', emailController, enabled: false),
          _field('Bio', bioController, maxLines: 3),

          const SizedBox(height: 24),

          const Text(
            'Verification',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          _statusBadge(primary),

          const SizedBox(height: 16),

          _uploadTile(
            title: 'Upload Certificate',
            file: certificateFile,
            onPick: (f) => setState(() {
              certificateFile = f;
              status = VerificationStatus.pending;
            }),
          ),

          _uploadTile(
            title: 'Upload ID (Front)',
            file: idFrontFile,
            onPick: (f) => setState(() {
              idFrontFile = f;
              status = VerificationStatus.pending;
            }),
          ),

          _uploadTile(
            title: 'Upload ID (Back)',
            file: idBackFile,
            onPick: (f) => setState(() {
              idBackFile = f;
              status = VerificationStatus.pending;
            }),
          ),

          if (status == VerificationStatus.rejected)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                'Your documents were rejected. Please re-upload.',
                style: TextStyle(color: Colors.red.shade600),
              ),
            ),
        ],
      ),
    );
  }

  // ================= Helpers =================

  Widget _field(
    String label,
    TextEditingController controller, {
    int maxLines = 1,
    bool enabled = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        enabled: isEditing && enabled,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget _statusBadge(Color primary) {
    String text;
    Color color;

    switch (status) {
      case VerificationStatus.verified:
        text = 'Verified';
        color = Colors.green;
        break;
      case VerificationStatus.rejected:
        text = 'Rejected';
        color = Colors.red;
        break;
      default:
        text = 'Pending Review';
        color = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _uploadTile({
    required String title,
    required File? file,
    required Function(File) onPick,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.upload_file),
      title: Text(title),
      subtitle: Text(
        file == null ? 'No file selected' : file.path.split('/').last,
      ),
      trailing: ElevatedButton(
        onPressed: () => _pickFile(onPick),
        child: const Text('Upload'),
      ),
    );
  }

  Future<void> _pickFile(Function(File) onPicked) async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
    );

    if (result == null || result.files.single.path == null) return;

    onPicked(File(result.files.single.path!));
  }
}
