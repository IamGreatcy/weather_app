import 'package:flutter/material.dart';
import 'services/weather_service.dart';
import 'models/weather.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) =>
      MaterialApp(title: 'Weather v2.5', home: const WeatherPage());
}

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});
  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final _svc = WeatherService();
  Weather? _w;
  String? _err;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _w = null;
      _err = null;
    });
    try {
      final w = await _svc.getCurrentByLatLon(7.88, 98.39); // กะทู้ ภูเก็ต
      setState(() => _w = w);
    } catch (e) {
      setState(() => _err = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (_err != null) {
      body = Text('Error: $_err');
    } else if (_w == null) {
      body = const CircularProgressIndicator();
    } else {
      body = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(_w!.cityName, style: const TextStyle(fontSize: 22)),
          Text(
            '${_w!.temperature.toStringAsFixed(1)} °C',
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          Text(_w!.mainCondition),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: _load, child: const Text('รีเฟรช')),
        ],
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Current Weather v2.5')),
      body: Center(child: body),
    );
  }
}
