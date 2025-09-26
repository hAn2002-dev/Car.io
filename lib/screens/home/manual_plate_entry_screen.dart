import 'package:flutter/material.dart';
import 'package:carcheck/screens/home/car_details_page.dart';
import 'home_screen.dart';

class ManualPlateScreen extends StatefulWidget {
  const ManualPlateScreen({super.key});

  @override
  State<ManualPlateScreen> createState() => _ManualPlateScreenState();
}

class _ManualPlateScreenState extends State<ManualPlateScreen> {
  final TextEditingController _vinController = TextEditingController();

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
        child: SafeArea(
          child: Column(
            children: [
              // ----------------- Header with Title -----------------
              Padding(
                padding: const EdgeInsets.only(top: 12, left: 20, right: 40, bottom: 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Back button
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const HomeScreen(username: '',)),
                        );
                      },
                      child: const Icon(Icons.close, color: Colors.white,size: 30,),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Scan Vehicle VIN Number",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Scan your vehicle VIN number through the camera",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // ----------------- White Container for input + buttons -----------------
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Scanned VIN Number",
                        style: TextStyle(fontSize: 15, color:Color(0xFF959595), fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _vinController,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),

                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 45,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // TODO: Re-Scan action
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFF1E5A9B)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          icon: const Icon(Icons.qr_code_scanner, color: Color(0xFF1E5A9B)),
                          label: const Text(
                            "Re-Scan",
                            style: TextStyle(color: Color(0xFF1E5A9B)),
                          ),
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            final vin = _vinController.text.trim();
                            if (vin.isNotEmpty) {
                               Navigator.push(
                                 context,
                                MaterialPageRoute(
                                   builder: (context) => CarInfoScreen(vin: vin, plateNumber: '', ),
                                 ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Please enter a VIN number")),
                              );
                            }
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1D416F),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            "Search",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      ),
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
}
