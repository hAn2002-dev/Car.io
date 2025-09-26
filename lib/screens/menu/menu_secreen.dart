import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:carcheck/screens/menu/profile.dart';
import 'package:carcheck/screens/menu/contact_us.dart';
import 'package:carcheck/screens/menu/change_password.dart';
import 'package:carcheck/screens/login/login_screen.dart';
import 'package:carcheck/screens/home/manual_plate_entry_screen.dart';
import 'package:carcheck/screens/home/home_screen.dart'; // تأكد من استيراد شاشة الـ Home

class SettingsMenuPage extends StatefulWidget {
  const SettingsMenuPage({super.key});

  @override
  State<SettingsMenuPage> createState() => _SettingsMenuPageState();
}

class _SettingsMenuPageState extends State<SettingsMenuPage> {
  OverlayEntry? _overlayEntry;
  bool _isOptionsVisible = false;

  void _toggleFloatingOptions(BuildContext context) {
    if (_isOptionsVisible) {
      _removeOverlay();
    } else {
      final screenSize = MediaQuery.of(context).size;

      _overlayEntry = OverlayEntry(
        builder: (context) => Positioned(
          bottom: 100,
          left: screenSize.width / 2 - 160 / 2,
          child: Material(
            color: Colors.transparent,
            child: Column(
              children: [
                _floatingOption(Icons.app_registration_outlined,'Enter VIN', () {
                  _toggleFloatingOptions(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ManualPlateScreen()),
                  );
                }),
                const SizedBox(height: 8),
                _floatingOption(Icons.document_scanner_outlined, 'Scan', () {
                  _toggleFloatingOptions(context);
                  // TODO: Add scan functionality
                }),
                const SizedBox(height: 8),
                _floatingOption(Icons.cloud_upload_outlined, 'Upload', () {
                  _toggleFloatingOptions(context);
                  // TODO: Add upload functionality
                }),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      );

      Overlay.of(context).insert(_overlayEntry!);
      setState(() {
        _isOptionsVisible = true;
      });
    }
  }

  Widget _floatingOption(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF7BB3D9),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    setState(() {
      _isOptionsVisible = false;
    });
  }

  void _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Menu',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Stack(
        children: [
          ListView(
            children: [
              _buildMenuItem(
                context,
                icon: Icons.person_outline,
                title: 'Profile',
                page: const ProfileScreen(
                  initialName: 'haneen',
                  initialEmail: 'haneen@yahoo.com',
                  initialZip: '962',
                ),
              ),
              _buildMenuItem(
                context,
                icon: Icons.phone_outlined,
                title: 'Contact Us',
                page: const ContactUsPage(),
              ),
              _buildMenuItem(
                context,
                icon: Icons.lock_outline,
                title: 'Change Password',
                page: const ChangePass1(),
              ),
              _buildLinkItem(
                icon: Icons.info_outline,
                title: 'About Us',
                url: 'https://yourdomain.com/about',
              ),
              _buildLinkItem(
                icon: Icons.description_outlined,
                title: 'Terms & Conditions',
                url: 'https://yourdomain.com/terms',
              ),
              _buildLinkItem(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Policy',
                url: 'https://yourdomain.com/privacy',
              ),
              _buildDeactivateItem(),
              const SizedBox(height: 100),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 130,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const LoginScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)
                  ),
                ),
                icon: const Icon(Icons.logout),
                label: const Text(
                  'Logout',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Transform.translate(
        offset:const Offset(0,15),
        child:SizedBox(
          height: 75,
          width: 75,

          child: FloatingActionButton(
            backgroundColor: const Color(0xFFBA68C8),
            shape: const CircleBorder(),
            onPressed: () => _toggleFloatingOptions(context),
            child: Icon(
              _isOptionsVisible ? Icons.close : Icons.add,
              size: 40,
              color: Colors.white,
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: Container(
        height: 95,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF1D416F),
              Color(0xFF0F2138),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.more_vert, color: Colors.white, size: 35),
              onPressed: () {
                // لا داعي للتنقل لأننا بالفعل في شاشة القائمة
              },
            ),
            const SizedBox(width: 48), // مكان الزر الطائر
            IconButton(
              icon: const Icon(Icons.home, color: Colors.white, size: 35),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen(username: '',)),
                      (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
      BuildContext context, {
        required IconData icon,
        required String title,
        Color color = Colors.black,
        required Widget page,
      }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(
          title,
          style: TextStyle(color: color, fontWeight: FontWeight.w500),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: color.withOpacity(0.7)),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }

  Widget _buildLinkItem({
    required IconData icon,
    required String title,
    required String url,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.black),
        title: Text(title,
            style: const TextStyle(
                fontWeight: FontWeight.w500, color: Colors.black)),
        onTap: () => _launchUrl(url),
      ),
    );
  }

  Widget _buildDeactivateItem() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: const Icon(Icons.person_off_outlined, color: Colors.black),
        title: const Text(
          'Deactivate',
          style: TextStyle(fontWeight: FontWeight.w500, color: Colors.black),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Deactivate Account'),
              content: const Text('Are you sure you want to deactivate your account?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                          (route) => false,
                    );
                  },
                  child: const Text('Confirm'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}