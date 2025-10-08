// import 'dart:io';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:path/path.dart' as path;
import 'package:supabase_flutter/supabase_flutter.dart';

class EditProfile extends StatefulWidget {
  final String name;
  final String username;
  final String? imageUrl;
  final String email;

  const EditProfile({
    super.key,
    required this.name,
    required this.username,
    this.imageUrl,
    required this.email,
  });

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  File? _imageFile;
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _usernameController;
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  late ImageProvider _imageProvider;

  @override
  void initState() {
    super.initState();
    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    _nameController = TextEditingController(text: widget.name);
    _emailController = TextEditingController(text: user?.email ?? '');
    _usernameController = TextEditingController(text: widget.username);

    _imageProvider = (widget.imageUrl != null && widget.imageUrl!.isNotEmpty)
        ? NetworkImage(widget.imageUrl!)
        : const AssetImage('assets/hore.png');
  }

  Color _generateColorFromName(String name) {
    final hash = name.runes.fold(0, (prev, char) => prev + char);
    final colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.brown,
      Colors.indigo,
      Colors.cyan,
    ];
    return colors[hash % colors.length];
  }

  String _getInitials(String name) {
    final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    if (words.isEmpty) return "";
    if (words.length == 1) {
      return words[0][0].toUpperCase();
    } else {
      return (words[0][0] + words[words.length - 1][0]).toUpperCase();
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      File? croppedFile = await _cropImage(File(pickedFile.path));
      if (croppedFile != null) {
        setState(() {
          _imageFile = croppedFile;
          _imageProvider = FileImage(_imageFile!);
        });
      }
    }
  }

  Future<File?> _cropImage(File imageFile) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      compressQuality: 80,
      maxWidth: 800,
      maxHeight: 800,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Gambar',
          toolbarColor: Colors.deepPurple,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: true,
        ),
        IOSUiSettings(title: 'Crop Gambar'),
      ],
    );

    return croppedFile != null ? File(croppedFile.path) : null;
  }

  void _showPickOptions() {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Pilih dari Galeri'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Ambil dari Kamera'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveProfile() async {
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password dan konfirmasi tidak sama!')),
      );
      return;
    }

    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;
    if (user == null) return;

    String? imageUrl = widget.imageUrl;

    if (_imageFile != null) {
      try {
        final fileExt = path.extension(_imageFile!.path);
        final fileName = 'avatar/${user.id}$fileExt';
        final bytes = await _imageFile!.readAsBytes();

        final response = await supabase.storage.from('avatar').uploadBinary(
          fileName,
          bytes,
          fileOptions: const FileOptions(upsert: true),
        );

        if (response.isNotEmpty) {
          imageUrl = supabase.storage.from('avatar').getPublicUrl(fileName);
          setState(() {
            _imageProvider = NetworkImage(imageUrl!);
          });
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Gagal upload gambar ke Supabase')),
          );
          return;
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal mengunggah gambar: $e')),
        );
        return;
      }
    }

    if (_emailController.text.trim() != user.email) {
      try {
        await supabase.auth.updateUser(
          UserAttributes(email: _emailController.text.trim()),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal memperbarui email: ${e.toString()}'),
          ),
        );
        return;
      }
    }

    final updates = {
      'name': _nameController.text.trim(),
      'username': _usernameController.text.trim(),
      'image': imageUrl,
    };

    try {
      final result = await supabase
          .from('users')
          .update(updates)
          .eq('id', user.id);

      if (result == null || result.isEmpty) {
        await supabase.from('users').insert({
          'id': user.id,
          ...updates,
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan profil: $e')),
      );
      return;
    }

    if (_passwordController.text.isNotEmpty) {
      try {
        await supabase.auth.updateUser(
          UserAttributes(password: _passwordController.text),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal memperbarui kata sandi: ${e.toString()}'),
          ),
        );
        return;
      }
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data berhasil diperbarui')),
    );

    await Future.delayed(const Duration(milliseconds: 500));
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(
                    Icons.arrow_back,
                    size: 40,
                    color: Color(0xB3FFC107),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "Edit Profile",
                  style: GoogleFonts.lexendDeca(
                    fontSize: 20,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: _imageFile == null &&
                            (widget.imageUrl == null || widget.imageUrl!.isEmpty)
                        ? _generateColorFromName(_nameController.text)
                        : null,
                    backgroundImage: _imageFile != null
                        ? FileImage(_imageFile!)
                        : (_imageProvider is NetworkImage || _imageProvider is FileImage
                            ? _imageProvider
                            : null),
                    child: _imageFile == null &&
                            (widget.imageUrl == null || widget.imageUrl!.isEmpty)
                        ? Text(
                            _getInitials(_nameController.text),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          )
                        : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 4,
                    child: GestureDetector(
                      onTap: _showPickOptions,
                      child: const CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.yellow,
                        child: Icon(Icons.edit, size: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _buildTextField("Nama", controller: _nameController),
            _buildTextField("Email", controller: _emailController),
            _buildTextField("Username", controller: _usernameController),
            _buildTextField(
              "Kata Sandi",
              isPassword: true,
              isVisible: isPasswordVisible,
              onVisibilityToggle: () {
                setState(() => isPasswordVisible = !isPasswordVisible);
              },
              controller: _passwordController,
            ),
            _buildTextField(
              "Konfirmasi Kata Sandi",
              isPassword: true,
              isVisible: isConfirmPasswordVisible,
              onVisibilityToggle: () {
                setState(() => isConfirmPasswordVisible = !isConfirmPasswordVisible);
              },
              controller: _confirmPasswordController,
            ),
            const SizedBox(height: 30),
            Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4F46E5), Color(0xFFFFC107)],
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: TextButton(
                onPressed: _saveProfile,
                child: Text(
                  'Simpan',
                  style: GoogleFonts.lexendDeca(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label, {
    bool isPassword = false,
    bool isVisible = false,
    VoidCallback? onVisibilityToggle,
    required TextEditingController controller,
    bool enabled = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextField(
        controller: controller,
        obscureText: isPassword && !isVisible,
        enabled: enabled,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.lexendDeca(),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF3F51B5)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF3F51B5)),
          ),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    isVisible ? Icons.visibility : Icons.visibility_off,
                    color: Colors.grey,
                  ),
                  onPressed: onVisibilityToggle,
                )
              : null,
        ),
      ),
    );
  }
}

