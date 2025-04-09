// weather_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app_v2/const.dart';
import 'package:weather_app_v2/core/weather_service.dart';
import 'package:weather_app_v2/model/weather_model.dart';
import 'package:weather_app_v2/user_provider.dart';
import 'package:weather_app_v2/widgets/gradient_background.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _searchController = TextEditingController();
  WeatherData? _weatherData;
  bool _isLoading = false;
  String _errorMessage = '';
  bool _isLottie = false;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
    _fetchWeather(51.5072, 0.1276);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _checkLoginStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
      if (!isLoggedIn && mounted) {
        context.go('/login');
      }
    } catch (e) {
      if (mounted) context.go('/login');
    }
  }

  Future<void> _fetchWeather(double lat, double lon) async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final weatherData = await _weatherService.getWeather(lat, lon);
      setState(() {
        _weatherData = weatherData;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to fetch weather data. Please try again.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _searchLocation(String location) async {
    if (location.isEmpty) return;

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final weatherData = await _weatherService.getWeatherByCityName(location);
      setState(() {
        _weatherData = weatherData;
        _searchController.clear();
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Location not found. Please try another name.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  String _formatTime(int timestamp) {
    return DateFormat.jm().format(
      DateTime.fromMillisecondsSinceEpoch(timestamp * 1000, isUtc: false),
    );
  }

  String _getWeatherAsset(String mainCondition) {
    _isLottie = true;
    switch (mainCondition.toLowerCase()) {
      case 'clear':
        return 'assets/weather_icons/clear.json';
      case 'clouds':
      case 'broken clouds':
        return 'assets/weather_icons/clouds.json';
      case 'rain':
      case 'shower rain':
        return 'assets/weather_icons/rain.json';
      case 'snow':
        return 'assets/weather_icons/snow1.json';
      case 'thunderstorm':
        return 'assets/weather_icons/thunder.json';
      case 'drizzle':
        return 'assets/weather_icons/drizzle.json';
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'fog':
        return 'assets/weather_icons/mist.json';
      default:
        return 'assets/weather_icons/clouds.json';
    }
  }

  Widget _buildWeatherIcon(String condition) {
    final asset = _getWeatherAsset(condition);
    if (_isLottie && asset.endsWith('.json')) {
      return Lottie.asset(asset, width: 150, height: 150, fit: BoxFit.contain);
    } else {
      return Image.asset(asset, width: 150, height: 150, fit: BoxFit.contain);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: gradientBackground(),
        child: Column(
          children: [
            AppBar(
              title: const Text(
                'Weather App',
                style: TextStyle(color: AppColors.white),
              ),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,

              actions: [
                IconButton(
                  color: AppColors.textColor,
                  icon: const Icon(Icons.logout),
                  onPressed: () async {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setBool('isLoggedIn', false);
                    Provider.of<UserProvider>(
                      context,
                      listen: false,
                    ).clearUser();
                    if (mounted) context.go('/login');
                  },
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.blueAccent,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(10),
                  ),
                ),
                SizedBox(width: 15),
                IconButton(
                  color: AppColors.textColor,
                  icon: const Icon(Icons.account_circle),
                  onPressed: () {
                    context.go('/profile');
                  },
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.blueAccent,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(10),
                  ),
                ),
                SizedBox(width: 15),
              ],
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.3),
                  hintText: 'Search location...',
                  hintStyle: const TextStyle(color: Colors.white70),
                  prefixIcon: const Icon(Icons.search, color: Colors.white70),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear, color: Colors.white70),
                    onPressed: () => _searchController.clear(),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
                style: const TextStyle(color: Colors.white),
                onSubmitted: _searchLocation,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child:
                  _isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : _errorMessage.isNotEmpty
                      ? Center(
                        child: Text(
                          _errorMessage,
                          style: const TextStyle(color: Colors.white),
                        ),
                      )
                      : _weatherData == null
                      ? const Center(
                        child: Text(
                          'No weather data available',
                          style: TextStyle(color: Colors.white),
                        ),
                      )
                      : _buildWeatherUI(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherUI() {
    final weather = _weatherData!.weather.first;
    final main = _weatherData!.main;
    final sys = _weatherData!.sys;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '${_weatherData!.name}, ${sys.country}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              DateFormat('EEEE | MMM d').format(
                DateTime.fromMillisecondsSinceEpoch(_weatherData!.dt * 1000),
              ),
              style: const TextStyle(fontSize: 16, color: AppColors.white),
            ),
            const SizedBox(height: 24),

            //image from lottie
            _buildWeatherIcon(weather.main),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(width: 16),
                Text(
                  '${main.temp.toStringAsFixed(0)}°C',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
            Text(
              weather.description.toUpperCase(),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppColors.white,
              ),
            ),
            const SizedBox(height: 24),
            Card(
              color: Colors.white.withOpacity(0.2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildWeatherDetailRow(
                      'Feels Like',
                      '${main.feelsLike.toStringAsFixed(1)}°C',
                    ),
                    const Divider(color: Colors.white70),
                    _buildWeatherDetailRow(
                      'Min/Max Temp',
                      '${main.tempMin.toStringAsFixed(1)}°C / ${main.tempMax.toStringAsFixed(1)}°C',
                    ),
                    const Divider(color: Colors.white70),
                    _buildWeatherDetailRow('Humidity', '${main.humidity}%'),
                    const Divider(color: Colors.white70),
                    _buildWeatherDetailRow(
                      'Wind Speed',
                      '${_weatherData!.wind.speed.toStringAsFixed(1)} m/s',
                    ),
                    const Divider(color: Colors.white70),
                    _buildWeatherDetailRow(
                      'Visibility',
                      '${_weatherData!.visibility / 1000} km',
                    ),
                    const Divider(color: Colors.white70),
                    _buildWeatherDetailRow(
                      'Cloudiness',
                      '${_weatherData!.clouds.all}%',
                    ),
                    const Divider(color: Colors.white70),
                    _buildWeatherDetailRow('Sunrise', _formatTime(sys.sunrise)),
                    const Divider(color: Colors.white70),
                    _buildWeatherDetailRow('Sunset', _formatTime(sys.sunset)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 16, color: AppColors.white),
          ),
        ],
      ),
    );
  }
}
