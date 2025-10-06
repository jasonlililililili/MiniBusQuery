import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_state_provider.dart';
import 'screens/region_selection_screen.dart';
import 'screens/route_selection_screen.dart';
import 'screens/station_selection_screen.dart';
import 'screens/eta_display_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppStateProvider(),
      child: MaterialApp(
        title: 'MiniBus ETA',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
          useMaterial3: true,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const RegionSelectionScreen(),
          '/route-selection': (context) => const RouteSelectionScreen(),
          '/station-selection': (context) => const StationSelectionScreen(),
          '/eta-display': (context) => const EtaDisplayScreen(),
        },
      ),
    );
  }
}
