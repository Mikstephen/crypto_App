import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;

  // Form controllers
  final _nameController = TextEditingController(text: "John Doe");
  final _emailController = TextEditingController(text: "john.doe@email.com");
  final _phoneController = TextEditingController(text: "+1 234 567 8900");
  final _addressController = TextEditingController(text: "123 Main Street, New York");

  bool _isEditing = false;
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    )..forward();

    _fade = CurvedAnimation(
      parent: _ctrl,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fade,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _header(),
              const SizedBox(height: 28),
              _profileAvatarSection(),
              const SizedBox(height: 32),
              _sectionTitle("Personal Information"),
              _glassContainer(
                children: [
                  _infoField(
                    icon: Icons.person_outline,
                    label: "Full Name",
                    controller: _nameController,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6A85F1), Color(0xFF576BE2)],
                    ),
                  ),
                  _divider(),
                  _infoField(
                    icon: Icons.email_outlined,
                    label: "Email Address",
                    controller: _emailController,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
                    ),
                  ),
                  _divider(),
                  _infoField(
                    icon: Icons.phone_outlined,
                    label: "Phone Number",
                    controller: _phoneController,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF43E97B), Color(0xFF38F9D7)],
                    ),
                  ),
                
                ],
              ),
              const SizedBox(height: 26),
              _sectionTitle("Account Status"),
              _glassContainer(
                children: [
                  _statusItem(
                    icon: Icons.verified_user,
                    title: "Verification Status",
                    value: "Verified",
                    valueColor: const Color(0xFF43E97B),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF43E97B), Color(0xFF38F9D7)],
                    ),
                  ),
                  _divider(),
                  _statusItem(
                    icon: Icons.calendar_today,
                    title: "Member Since",
                    value: "January 2024",
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6A85F1), Color(0xFF576BE2)],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              _saveButton(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // HEADER
  // ─────────────────────────────────────────────────────────────
  Widget _header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios, size: 20),
            ),
            const Text(
              "Profile",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                letterSpacing: -1,
              ),
            ),
          ],
        ),
        _editButton(),
      ],
    );
  }

  Widget _editButton() {
    return InkWell(
      onTap: () {
        setState(() {
          _isEditing = !_isEditing;
        });
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: _isEditing ? const Color(0xFF0500FF) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 4),
              blurRadius: 18,
              color: Colors.black.withOpacity(.08),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              _isEditing ? Icons.check : Icons.edit_outlined,
              size: 18,
              color: _isEditing ? Colors.white : Colors.grey[700],
            ),
            const SizedBox(width: 6),
            Text(
              _isEditing ? "Done" : "Edit",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: _isEditing ? Colors.white : Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // PROFILE AVATAR SECTION
  // ─────────────────────────────────────────────────────────────
  Widget _profileAvatarSection() {
    return Center(
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(65),
              gradient: const LinearGradient(
                colors: [Color(0xFF6B74FF), Color(0xFF0500FF)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0500FF).withOpacity(.25),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 58,
              backgroundColor: Colors.grey[200],
              backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
              child: _profileImage == null ? const Icon(Icons.person, color: Color(0xFF667EEA), size: 52) : null,
            ),
          ),
          if (_isEditing)
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: _pickImage,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6B74FF), Color(0xFF0500FF)],
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.15),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // SECTION TITLE
  // ─────────────────────────────────────────────────────────────
  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
          letterSpacing: .3,
          color: Colors.grey[600],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // GLASS CONTAINER
  // ─────────────────────────────────────────────────────────────
  Widget _glassContainer({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.95),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.only(left: 72),
      child: Divider(color: Colors.grey[200], height: 1),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // INFO FIELD
  // ─────────────────────────────────────────────────────────────
  Widget _infoField({
    required IconData icon,
    required String label,
    required TextEditingController controller,
    required Gradient gradient,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _iconBadge(icon, gradient),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 6),
                _isEditing
                    ? TextField(
                        controller: controller,
                        maxLines: maxLines,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Color(0xFF0500FF),
                              width: 2,
                            ),
                          ),
                        ),
                      )
                    : Text(
                        controller.text,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // STATUS ITEM
  // ─────────────────────────────────────────────────────────────
  Widget _statusItem({
    required IconData icon,
    required String title,
    required String value,
    required Gradient gradient,
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          _iconBadge(icon, gradient),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: valueColor ?? Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconBadge(IconData icon, Gradient gradient) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            blurRadius: 16,
            offset: const Offset(0, 6),
            color: Colors.black.withOpacity(.12),
          ),
        ],
      ),
      child: Icon(icon, size: 22, color: Colors.white),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // SAVE BUTTON
  // ─────────────────────────────────────────────────────────────
  Widget _saveButton() {
    if (!_isEditing) return const SizedBox.shrink();

    const blue = Color(0xFF0500FF);
    const white = Colors.white;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        // Save changes
        setState(() {
          _isEditing = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Profile updated successfully!"),
            backgroundColor: Color(0xFF43E97B),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            colors: [blue, blue],
          ),
          boxShadow: [
            BoxShadow(
              blurRadius: 18,
              offset: const Offset(0, 6),
              color: blue.withOpacity(.20),
            ),
          ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.save, color: white),
            SizedBox(width: 10),
            Text(
              "Save Changes",
              style: TextStyle(
                color: white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _profileImage = File(image.path);
      });
    }
  }
}