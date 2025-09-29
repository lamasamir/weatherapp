import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      home: const Scaffold(body: Checkweather()),
    );
  }
}

class Checkweather extends StatefulWidget {
  const Checkweather({super.key});

  @override
  State<Checkweather> createState() => _CheckweatherState();
}

class _CheckweatherState extends State<Checkweather> {
  final TextEditingController _controller = TextEditingController();
  String _weather = "Enter Your City Name";

  Future<void> fetchweather(String city) async {
    final apikey = "2afc815610e93351f7c66cbc366b3f3f";
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apikey&units=metric";

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final temp = data["main"]["temp"];
        final condition = data["weather"][0]["main"];
        final high = data["main"]["temp_max"];
        final low = data["main"]["temp_min"];

        setState(() {
          _weather = " $city \n $temp°C, $condition,\n high:$high,low:$low";
        });
      } else {
        setState(() {
          _weather = "City Not Found";
        });
      }
    } catch (e) {
      setState(() {
        _weather = "Error: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image
        Positioned.fill(
          child: Image.network(
            "https://img-s-msn-com.akamaized.net/tenant/amp/entityid/AA1wFtpF.img?w=768&h=431&m=6",
            fit: BoxFit.cover,
          ),
        ),

        // Semi-transparent overlay
        Positioned.fill(child: Container(color: Colors.black38)),

        // Foreground Content
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Input
                TextField(
                  controller: _controller,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: "Check weather",
                    labelStyle: const TextStyle(color: Colors.white70),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.white70),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.white),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => fetchweather(_controller.text),
                  child: const Text("Check"),
                ),

                const SizedBox(height: 30),

                // Weather Info
                Text(
                  _weather,
                  style: const TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
