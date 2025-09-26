import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'home_screen.dart';

class CarInfoScreen extends StatefulWidget {
  final String vin;

  const CarInfoScreen({super.key, required this.vin, required String plateNumber});

  @override
  State<CarInfoScreen> createState() => _CarInfoScreenState();
}

class _CarInfoScreenState extends State<CarInfoScreen> {
  Map<String, dynamic> carData = {};
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchCarData();
  }

  Future<void> _fetchCarData() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final response = await http.post(
        Uri.parse('http://173.212.197.212:8888/api/v1/vehicle'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'vehicleNumber': widget.vin,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          setState(() {
            carData = data;
            isLoading = false;
          });
        } else {
          setState(() {
            errorMessage = data['message'] ?? 'Failed to load vehicle data';
            isLoading = false;
          });
        }
      } else {
        setState(() {
          errorMessage = 'Failed to load vehicle data (${response.statusCode})';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Connection error: ${e.toString()}';
        isLoading = false;
      });
    }
  }

  String _getValue(String category, String key) {
    if (carData['result'] == null) return 'غير متوفر';
    for (var categoryData in carData['result']) {
      if (categoryData['category'] == category) {
        for (var item in categoryData['values']) {
          final value = item['value'];
          if (item['key'] == key) {
            return value != null && value.toString().trim().isNotEmpty
                ? value.toString()
                : 'غير متوفر';
          }
        }
      }
    }
    return 'غير متوفر';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1D416F), Color(0xFF0F2138)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(10, 48, 16, 16),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.white, size: 40),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const HomeScreen(username: '',)),
                        );
                      },
                    ),
                  ),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(
                      widget.vin,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.only(bottom: 24, right: 245),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _getValue('General', 'Model'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    _getValue('General', 'Vehicle Type'),
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Main
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : errorMessage.isNotEmpty
                    ? Center(child: Text(errorMessage))
                    : DefaultTabController(
                  length: 3,
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: TabBar(
                          indicator: BoxDecoration(
                            color: const Color(0xFF1D416F),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          labelColor: Colors.white,
                          unselectedLabelColor: const Color(0xFF0F2138),
                          tabs: const [
                            Tab(child: Padding(padding: EdgeInsets.all(15.0), child: Text('General'))),
                            Tab(child: Padding(padding: EdgeInsets.all(15.0), child: Text('Engine'))),
                            Tab(child: Padding(padding: EdgeInsets.all(15.0), child: Text('Safety'))),
                          ],
                        ),
                      ),

                      // Tab Views
                      Expanded(
                        child: TabBarView(
                          children: [
                            // General
                            SingleChildScrollView(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SectionHeader(title: 'General Information', icon: Icons.directions_car),
                                  InfoRow(label: 'Make', value: _getValue('General', 'Make')),
                                  InfoRow(label: 'Model', value: _getValue('General', 'Model')),
                                  InfoRow(label: 'Model Year', value: _getValue('General', 'Model Year')),
                                  InfoRow(label: 'Trim', value: _getValue('General', 'Trim')),
                                  InfoRow(label: 'Series', value: _getValue('General', 'Series')),
                                  const SectionHeader(title: 'Manufacturer Info', icon: Icons.factory),
                                  InfoRow(label: 'Manufacturer', value: _getValue('General', 'Manufacturer Name')),
                                  InfoRow(label: 'Plant Country', value: _getValue('General', 'Plant Country')),
                                  InfoRow(label: 'Plant City', value: _getValue('General', 'Plant City')),
                                  InfoRow(label: 'Plant Company Name', value: _getValue('General', 'Plant Company Name')),
                                  InfoRow(label: 'Plant State', value: _getValue('General', 'Plant State')),
                                ],
                              ),
                            ),
                            // Engine
                            SingleChildScrollView(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SectionHeader(title: 'Engine Specifications', icon: Icons.engineering),
                                  InfoRow(label: 'Displacement (L)', value: '${_getValue('Engine', 'Displacement (L)')} L'),
                                  InfoRow(label: 'Displacement (CC)', value: '${_getValue('Engine', 'Displacement (CC)')} CC'),
                                  InfoRow(label: 'Displacement (CI)', value: '${_getValue('Engine', 'Displacement (CI)')} CI'),
                                  InfoRow(label: 'Cylinders', value: _getValue('Engine', 'Engine Number of Cylinders')),
                                  InfoRow(label: 'Engine Model', value: _getValue('Engine', 'Engine Model')),
                                  InfoRow(label: 'Fuel Type', value: _getValue('Engine', 'Fuel Type - Primary')),
                                  const SectionHeader(title: 'Transmission', icon: Icons.settings),
                                  InfoRow(label: 'Type', value: _getValue('Mechanical / Transmission', 'Transmission Style')),
                                  InfoRow(label: 'Speeds', value: _getValue('Mechanical / Transmission', 'Transmission Speeds')),
                                  const SectionHeader(title: 'Drivetrain', icon: Icons.directions),
                                  InfoRow(label: 'Drive Type', value: _getValue('Mechanical / Drivetrain', 'Drive Type')),
                                ],
                              ),
                            ),
                            // Safety
                            SingleChildScrollView(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SectionHeader(title: 'Passive Safety', icon: Icons.security),
                                  InfoRow(label: 'Air Bags (Front)', value: _getValue('Passive Safety System / Air Bag Location', 'Front Air Bag Locations')),
                                  InfoRow(label: 'Air Bags (Side)', value: _getValue('Passive Safety System / Air Bag Location', 'Side Air Bag Locations')),
                                  InfoRow(label: 'Seat Belts', value: _getValue('Passive Safety System', 'Seat Belt Type')),
                                  const SectionHeader(title: 'Active Safety', icon: Icons.shield),
                                  InfoRow(label: 'ABS', value: _getValue('Active Safety System', 'Anti-lock Braking System (ABS)') == 'غير متوفر' ? 'No' : 'Yes'),
                                  InfoRow(label: 'Tire Pressure Monitor', value: _getValue('Active Safety System', 'Tire Pressure Monitoring System (TPMS) Type')),
                                  const SectionHeader(title: 'Other Features', icon: Icons.star),
                                  InfoRow(label: 'Daytime Running Lights', value: _getValue('Active Safety System / Lighting Technologies', 'Daytime Running Light (DRL)') == 'غير متوفر' ? 'No' : 'Yes'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;

  const SectionHeader({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, top: 24),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1D416F), size: 25),
          const SizedBox(width: 10),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: const Color(0xFF1D416F),
            ),
          ),
        ],
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const InfoRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    if (value == 'غير متوفر') return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF0F2138),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
