import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';
import '../services/gmb_api_service.dart';
import '../models/route.dart';
import '../models/route_stop.dart';
import '../widgets/breadcrumb_navigation.dart';

class StationSelectionScreen extends StatefulWidget {
  const StationSelectionScreen({super.key});

  @override
  State<StationSelectionScreen> createState() =>
      _StationSelectionScreenState();
}

class _StationSelectionScreenState extends State<StationSelectionScreen> {
  final GmbApiService _apiService = GmbApiService();
  RouteDirection? _selectedDirection;
  List<RouteStop>? _stops;
  bool _isLoading = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateProvider>(context);
    final routeInfo = appState.selectedRouteInfo;

    if (routeInfo == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('No route selected')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Route ${appState.routeCode}'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          const BreadcrumbNavigation(),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Route variation info
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              routeInfo.descriptionEn,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (routeInfo.descriptionTc.isNotEmpty)
                              Text(
                                routeInfo.descriptionTc,
                                style: const TextStyle(fontSize: 14),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Direction selection
                    const Text(
                      'Select Direction:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...routeInfo.directions.map((direction) => Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.all(16),
                              backgroundColor: _selectedDirection == direction
                                  ? Colors.green[700]
                                  : Colors.green[100],
                              foregroundColor: _selectedDirection == direction
                                  ? Colors.white
                                  : Colors.black87,
                            ),
                            onPressed: () async {
                              setState(() {
                                _selectedDirection = direction;
                                _isLoading = true;
                                _error = null;
                              });

                              try {
                                final stops = await _apiService.getRouteStops(
                                  routeInfo.routeId,
                                  direction.routeSeq,
                                );
                                setState(() {
                                  _stops = stops;
                                  _isLoading = false;
                                });
                              } catch (e) {
                                setState(() {
                                  _error = e.toString();
                                  _isLoading = false;
                                });
                              }
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${direction.origEn} → ${direction.destEn}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text('${direction.origTc} → ${direction.destTc}'),
                                if (direction.remarksEn != null &&
                                    direction.remarksEn!.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Text(
                                      direction.remarksEn!,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        )),

                    // Loading/Error/Stops list
                    if (_isLoading)
                      const Padding(
                        padding: EdgeInsets.all(32.0),
                        child: Center(child: CircularProgressIndicator()),
                      ),

                    if (_error != null)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            const Icon(Icons.error_outline,
                                size: 48, color: Colors.red),
                            const SizedBox(height: 8),
                            Text('Error: $_error'),
                          ],
                        ),
                      ),

                    if (_stops != null && _stops!.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      const Text(
                        'Select Stop:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ..._stops!.map((stop) => Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: Colors.green[700],
                                foregroundColor: Colors.white,
                                child: Text('${stop.stopSeq}'),
                              ),
                              title: Text(stop.nameEn),
                              subtitle: Text(stop.nameTc),
                              trailing: const Icon(Icons.arrow_forward_ios),
                              onTap: () {
                                appState.setStation(
                                  _selectedDirection!.routeSeq,
                                  stop.stopSeq,
                                  stop.stopId,
                                  stop.nameEn,
                                );
                                Navigator.pushNamed(context, '/eta-display');
                              },
                            ),
                          )),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
