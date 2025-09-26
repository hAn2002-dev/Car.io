import 'package:flutter/material.dart';
import 'car_details_page.dart';
import '../menu/menu_secreen.dart';
import 'manual_plate_entry_screen.dart';

class HomeScreen extends StatefulWidget {
  final String username;
  const HomeScreen({super.key, required this.username});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> searchHistory = [];
  bool _isFabMenuOpen = false;
  OverlayEntry? _overlayEntry;

  @override
  void dispose() {
    _searchController.dispose();
    _removeOverlay();
    super.dispose();
  }

  void _performSearch() async {
    final plate = _searchController.text.trim();
    if (plate.isNotEmpty) {
      final confirm = await _showConfirmationDialog(context, plate, '');
      if (confirm == true) {
        bool alreadyExists = searchHistory.any((entry) => entry['plateNumber'] == plate);
        if (!alreadyExists) {
          setState(() {
            searchHistory.insert(0, {'plateNumber': plate, 'vin': ''});
          });
        }
        _searchController.clear();
        _navigateToCarInfo(context, plateNumber: plate, vin: '');
      }
    }
  }

  Future<bool?> _showConfirmationDialog(BuildContext context, String plate, String vin) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Search'),
        content: Text('Plate: $plate\nVIN: ${vin.isEmpty ? "N/A" : vin}\n\nDo you want to proceed?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Yes')),
        ],
      ),
    );
  }

  void _navigateToCarInfo(BuildContext context, {required String plateNumber, required String vin}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CarInfoScreen(plateNumber: plateNumber, vin: vin),
      ),
    );
  }

  void _toggleFloatingOptions(BuildContext context) {
    if (_isFabMenuOpen) {
      _removeOverlay();
    } else {
      final screenSize = MediaQuery.of(context).size;

      _overlayEntry = OverlayEntry(
        builder: (context) => Stack(
          children: [
            GestureDetector(
              onTap: _removeOverlay,
              child: Container(
                width: screenSize.width,
                height: screenSize.height,
                color: Colors.black54,
              ),
            ),
            Positioned(
              bottom: 100,
              left: screenSize.width / 2 - 160 / 2,
              child: Material(
                color: Colors.transparent,
                child: Column(
                  children: [
                    _floatingOption(Icons.app_registration_outlined, 'Enter VIN', () async {
                      _removeOverlay();
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ManualPlateScreen()),
                      );
                      if (result is Map<String, String>) {
                        final confirm = await _showConfirmationDialog(
                            context, result['plateNumber']!, result['vin']!);
                        if (confirm == true) {
                          setState(() {
                            searchHistory.insert(0, result);
                          });
                          _navigateToCarInfo(
                            context,
                            plateNumber: result['plateNumber']!,
                            vin: result['vin']!,
                          );
                        }
                      }
                    }),
                    const SizedBox(height: 8),
                    _floatingOption(Icons.document_scanner_outlined, 'Scan', () async {
                      _removeOverlay();
                      String scannedVin = 'SAMPLEVIN123';
                      String plate = 'SCANNED123';
                      final confirm = await _showConfirmationDialog(context, plate, scannedVin);
                      if (confirm == true) {
                        setState(() {
                          searchHistory.insert(0, {'plateNumber': plate, 'vin': scannedVin});
                        });
                        _navigateToCarInfo(context, plateNumber: plate, vin: scannedVin);
                      }
                    }),
                    const SizedBox(height: 8),
                    _floatingOption(Icons.cloud_upload_outlined, 'Upload', () async {
                      _removeOverlay();
                      String vinFromImage = 'IMAGEVIN456';
                      String plateFromImage = 'UPLOAD123';
                      final confirm = await _showConfirmationDialog(context, plateFromImage, vinFromImage);
                      if (confirm == true) {
                        setState(() {
                          searchHistory.insert(0, {'plateNumber': plateFromImage, 'vin': vinFromImage});
                        });
                        _navigateToCarInfo(context, plateNumber: plateFromImage, vin: vinFromImage);
                      }
                    }),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      );

      Overlay.of(context).insert(_overlayEntry!);
    }

    setState(() {
      _isFabMenuOpen = !_isFabMenuOpen;
    });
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
            Text(label, style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    setState(() {
      _isFabMenuOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Home'),
        centerTitle: true,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Welcome ${widget.username}',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            Stack(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: const DecorationImage(
                      image: AssetImage('images/Illustration_card.png'),
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  right: 45,
                  child: Column(
                    children: [
                      Text(
                        '${searchHistory.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 28,
                        ),
                      ),
                      const Text(
                        'Total Sweeps',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: const Color(0xFFF2F6F8),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
                onSubmitted: (value) => _performSearch(),
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Latest Scans',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            if (searchHistory.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: searchHistory.map((entry) {
                    final plate = entry['plateNumber']!;
                    final vin = entry['vin'] ?? '';
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(16),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F6F8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.history, color: Colors.black54),
                          const SizedBox(width: 12),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => _navigateToCarInfo(context, plateNumber: plate, vin: vin),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    plate,
                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                  ),
                                  if (vin.isNotEmpty)
                                    Text(vin, style: const TextStyle(color: Colors.grey)),
                                ],
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              setState(() {
                                searchHistory.remove(entry);
                              });
                            },
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              )
            else
              Column(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    height: 200,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('images/Illustration.png'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No Scans Yet',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1D416F)),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'The list is currently empty',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
          ],
        ),
      ),
      floatingActionButton: Transform.translate(
        offset: const Offset(0, 5),
        child: SizedBox(
          height: 75,
          width: 75,
          child: FloatingActionButton(
            backgroundColor: const Color(0xFFBA68C8),
            shape: const CircleBorder(),
            onPressed: () => _toggleFloatingOptions(context),
            child: Icon(
              _isFabMenuOpen ? Icons.close : Icons.add,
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
            colors: [Color(0xFF1D416F), Color(0xFF0F2138)],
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
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsMenuPage()),
                );
              },
            ),
            const SizedBox(width: 48),
            IconButton(
              icon: const Icon(Icons.home, color: Colors.white, size: 35),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
