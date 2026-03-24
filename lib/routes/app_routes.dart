import 'package:flutter/material.dart';

import '../presentation/add_station_screen/add_station_screen.dart';
import '../presentation/map_screen/map_screen.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/station_detail_screen/station_detail_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String splashScreen = '/splash-screen';
  static const String mapScreen = '/map-screen';
  static const String stationDetailScreen = '/station-detail-screen';
  static const String addStationScreen = '/add-station-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    splashScreen: (context) => const SplashScreen(),
    mapScreen: (context) => const MapScreen(),
    stationDetailScreen: (context) => const StationDetailScreen(),
    addStationScreen: (context) => const AddStationScreen(),
  };
}
