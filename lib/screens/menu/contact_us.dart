import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsPage extends StatelessWidget {
  const ContactUsPage({super.key});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF1D416F),
              Color(0xFF0F2138),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 10, left: 24, right: 24, bottom: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Contact Us',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Please select the suitable way for you to reach us.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    children: [
                      _buildContactOption(
                        icon: Icons.phone_outlined,
                        title: 'Call Us',
                        onTap: () => _launchURL('tel:+1234567890'),
                      ),
                      _buildSocialContactOption(
                        icon: FontAwesomeIcons.whatsapp,
                        title: 'WhatsApp',
                        onTap: () => _launchURL('https://wa.me/1234567890'),
                      ),
                      _buildContactOption(
                        icon: Icons.email_outlined,
                        title: 'Email',
                        onTap: () => _launchURL('mailto:support@example.com'),
                      ),
                      _buildContactOption(
                        icon: Icons.language,
                        title: 'Website',
                        onTap: () => _launchURL('https://www.example.com'),
                      ),
                      const SizedBox(height: 20),

                      // Social icons row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildSocialIcon(FontAwesomeIcons.facebook, () => _launchURL('https://facebook.com')),
                          const SizedBox(width: 15),
                          _buildSocialIcon(FontAwesomeIcons.instagram, () => _launchURL('https://instagram.com')),
                          const SizedBox(width: 15),
                          _buildSocialIcon(FontAwesomeIcons.xTwitter, () => _launchURL('https://twitter.com')),
                          const SizedBox(width: 15),
                          _buildSocialIcon(FontAwesomeIcons.youtube, () => _launchURL('https://youtube.com')),
                          const SizedBox(width: 15),
                          _buildSocialIcon(FontAwesomeIcons.tiktok, () => _launchURL('https://tiktok.com')),
                        ],
                      ),

                      const Spacer(),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, size: 25, color: Color(0xFF1D416F)),
        title: Text(
          title,
          style: const TextStyle(color: Color(0xFF1D416F),
              fontSize: 16),
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSocialContactOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: FaIcon(icon, size: 25, color: Color(0xFF1D416F)),
        title: Text(
          title,
          style: const TextStyle(color: Color(0xFF1D416F),
              fontSize: 16),
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Color(0x6BB5DAFF),
        ),
        child: Center(
          child: FaIcon(
            icon,
            color: Color(0xFF1D416F),
            size: 24,
          ),
        ),
      ),
    );
  }
}

