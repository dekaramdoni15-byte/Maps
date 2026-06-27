import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_polyline_points/flutter_polyline_points.dart';

class Pertemuan10Page extends StatefulWidget {
  const Pertemuan10Page({super.key});

  @override
  State<Pertemuan10Page> createState() => _Pertemuan10PageState();
}

class _Pertemuan10PageState extends State<Pertemuan10Page> {
  final MapController _mapController = MapController();

  LatLng? _currentLocation;
  LatLng? _destination;
  String _destinationName = '';
  List<LatLng> _routePoints = [];

  double? _distanceKm;
  int? _durationMinutes;
  double? _speedKmh;

  bool _isLoading = false;
  bool _isFullScreen = false; // NEW: toggle tampilan peta penuh

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  // ===================== LOKASI SAAT INI =====================
  Future<void> _getCurrentLocation() async {
    setState(() => _isLoading = true);

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showMessage('Aktifkan layanan lokasi (GPS) terlebih dahulu');
      setState(() => _isLoading = false);
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showMessage('Izin lokasi ditolak');
        setState(() => _isLoading = false);
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showMessage('Izin lokasi ditolak permanen, aktifkan dari Settings HP');
      setState(() => _isLoading = false);
      return;
    }

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _currentLocation = LatLng(position.latitude, position.longitude);
      _isLoading = false;
    });

    if (_currentLocation != null) {
      _mapController.move(_currentLocation!, 15);
    }
  }

  // ===================== CARI TEMPAT (Nominatim) =====================
  Future<void> _searchPlace() async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cari Tempat'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Contoh: Monas Jakarta'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Cari'),
          ),
        ],
      ),
    );

    if (result == null || result.trim().isEmpty) return;

    setState(() => _isLoading = true);

    try {
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/search?q=$result&format=json&limit=1',
      );
      final response = await http.get(
        url,
        headers: {'User-Agent': 'com.example.uts_flutter'},
      );

      final data = jsonDecode(response.body) as List;
      if (data.isEmpty) {
        _showMessage('Tempat tidak ditemukan');
        setState(() => _isLoading = false);
        return;
      }

      final lat = double.parse(data[0]['lat']);
      final lon = double.parse(data[0]['lon']);
      final name = data[0]['display_name'];

      setState(() {
        _destination = LatLng(lat, lon);
        _destinationName = name;
      });

      _mapController.move(_destination!, 14);
      await _getRoute();
    } catch (e) {
      _showMessage('Gagal mencari tempat, cek koneksi internet');
    }

    setState(() => _isLoading = false);
  }

  // ===================== TAP PADA PETA =====================
  void _onMapTap(TapPosition tapPosition, LatLng point) async {
    setState(() {
      _destination = point;
      _destinationName =
          'Lokasi pilihan (${point.latitude.toStringAsFixed(5)}, ${point.longitude.toStringAsFixed(5)})';
    });
    await _getRoute();
  }

  // ===================== LIHAT KOORDINAT =====================
  void _showCoordinate() {
    if (_destination == null) {
      _showMessage('Belum ada titik tujuan. Tap pada peta untuk memilih titik.');
      return;
    }
    _showMessage(
      'Koordinat tujuan:\nLat: ${_destination!.latitude}\nLng: ${_destination!.longitude}',
    );
  }

  // ===================== AMBIL RUTE (OSRM) =====================
  Future<void> _getRoute() async {
    if (_currentLocation == null || _destination == null) return;

    setState(() => _isLoading = true);

    try {
      final url = Uri.parse(
        'http://router.project-osrm.org/route/v1/driving/'
        '${_currentLocation!.longitude},${_currentLocation!.latitude};'
        '${_destination!.longitude},${_destination!.latitude}'
        '?overview=full&geometries=polyline',
      );

      final response = await http.get(url);
      final data = jsonDecode(response.body);

      if (data['code'] != 'Ok') {
        _showMessage('Rute tidak ditemukan');
        setState(() => _isLoading = false);
        return;
      }

      final route = data['routes'][0];
      final geometry = route['geometry'];
      final distanceMeter = route['distance'] as num;
      final durationSecond = route['duration'] as num;

      PolylinePoints polylinePoints = PolylinePoints();
      List<PointLatLng> decoded = polylinePoints.decodePolyline(geometry);

      setState(() {
        _routePoints = decoded.map((p) => LatLng(p.latitude, p.longitude)).toList();
        _distanceKm = distanceMeter / 1000;
        _durationMinutes = (durationSecond / 60).round();
        _speedKmh = _durationMinutes! > 0 ? (_distanceKm! / (_durationMinutes! / 60)) : 0;
      });
    } catch (e) {
      _showMessage('Gagal mengambil rute, cek koneksi internet');
    }

    setState(() => _isLoading = false);
  }

  // ===================== HAPUS RUTE =====================
  void _hapusRute() {
    setState(() {
      _destination = null;
      _destinationName = '';
      _routePoints = [];
      _distanceKm = null;
      _durationMinutes = null;
      _speedKmh = null;
      _isFullScreen = false;
    });
  }

  // ===================== TOGGLE FULLSCREEN =====================
  void _toggleFullScreen() {
    setState(() => _isFullScreen = !_isFullScreen);
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _isFullScreen
          ? null
          : AppBar(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              title: const Text('Navigasi OpenStreetMap'),
            ),
      body: SafeArea(
        child: Column(
          children: [
            if (!_isFullScreen && _destination != null) _buildRouteInfo(),
            Expanded(
              child: Stack(
                children: [
                  FlutterMap(
                    mapController: _mapController,
                    options: MapOptions(
                      initialCenter: _currentLocation ?? const LatLng(-6.2088, 106.8456),
                      initialZoom: 13,
                      minZoom: 3,
                      maxZoom: 18,
                      onTap: _onMapTap,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.example.uts_flutter',
                      ),
                      if (_routePoints.isNotEmpty)
                        PolylineLayer(
                          polylines: [
                            Polyline(points: _routePoints, strokeWidth: 5, color: Colors.blue),
                          ],
                        ),
                      MarkerLayer(
                        markers: [
                          if (_currentLocation != null)
                            Marker(
                              point: _currentLocation!,
                              width: 40,
                              height: 40,
                              child: const Icon(Icons.my_location, color: Colors.blue, size: 30),
                            ),
                          if (_destination != null)
                            Marker(
                              point: _destination!,
                              width: 40,
                              height: 40,
                              child: const Icon(Icons.flag, color: Colors.red, size: 35),
                            ),
                        ],
                      ),
                    ],
                  ),
                  if (_isLoading) const Center(child: CircularProgressIndicator()),

                  // Tombol fullscreen, cuma muncul kalau ada tujuan/rute
                  if (_destination != null)
                    Positioned(
                      bottom: 16,
                      left: 16,
                      child: FloatingActionButton(
                        heroTag: 'btnFullscreen',
                        backgroundColor: Colors.white,
                        onPressed: _toggleFullScreen,
                        child: Icon(
                          _isFullScreen ? Icons.close_fullscreen : Icons.open_in_full,
                          color: Colors.green,
                        ),
                      ),
                    ),

                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: FloatingActionButton(
                      heroTag: 'btnGps',
                      backgroundColor: Colors.white,
                      onPressed: _getCurrentLocation,
                      child: const Icon(Icons.gps_fixed, color: Colors.green),
                    ),
                  ),
                ],
              ),
            ),
            if (!_isFullScreen) _buildBottomButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteInfo() {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tujuan: $_destinationName', style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (_distanceKm != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _infoItem(Icons.straighten, '${_distanceKm!.toStringAsFixed(1)} km', 'Jarak'),
                _infoItem(Icons.timer, '$_durationMinutes menit', 'Estimasi Waktu'),
                _infoItem(Icons.speed, '${_speedKmh!.toStringAsFixed(0)} km/jam', 'Kecepatan'),
              ],
            ),
          if (_routePoints.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.alt_route, size: 16, color: Colors.green),
                  const SizedBox(width: 4),
                  Text(
                    'Rute via jalan (${_routePoints.length} titik)',
                    style: const TextStyle(fontSize: 12, color: Colors.green),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _infoItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.green),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildBottomButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _bottomButton(Icons.search, 'Cari Tempat', Colors.orange, _searchPlace),
          _bottomButton(Icons.location_on, 'Koordinat', Colors.blue, _showCoordinate),
          _bottomButton(Icons.close, 'Hapus', Colors.red, _hapusRute),
        ],
      ),
    );
  }

  Widget _bottomButton(IconData icon, String label, Color color, VoidCallback onTap) {
    return ElevatedButton.icon(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(backgroundColor: color, foregroundColor: Colors.white),
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }
}