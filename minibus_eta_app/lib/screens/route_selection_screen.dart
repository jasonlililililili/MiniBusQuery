import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';
import '../services/gmb_api_service.dart';
import '../widgets/breadcrumb_navigation.dart';

class RouteSelectionScreen extends StatefulWidget {
  const RouteSelectionScreen({super.key});

  @override
  State<RouteSelectionScreen> createState() => _RouteSelectionScreenState();
}

class _RouteSelectionScreenState extends State<RouteSelectionScreen> {
  final GmbApiService _apiService = GmbApiService();
  List<String>? _routes;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadRoutes();
  }

  Future<void> _loadRoutes() async {
    final appState = Provider.of<AppStateProvider>(context, listen: false);
    if (appState.region == null) {
      setState(() {
        _error = 'No region selected';
        _isLoading = false;
      });
      return;
    }

    try {
      final routes = await _apiService.getRoutesByRegion(appState.region!);
      setState(() {
        _routes = routes;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Routes in ${appState.region}'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          const BreadcrumbNavigation(),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error_outline,
                                size: 64, color: Colors.red),
                            const SizedBox(height: 16),
                            Text('Error: $_error'),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  _isLoading = true;
                                  _error = null;
                                });
                                _loadRoutes();
                              },
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : _routes == null || _routes!.isEmpty
                        ? const Center(child: Text('No routes available'))
                        : ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: _routes!.length,
                            itemBuilder: (context, index) {
                              final routeCode = _routes![index];
                              return Card(
                                margin: const EdgeInsets.only(bottom: 8),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: Colors.green[700],
                                    foregroundColor: Colors.white,
                                    child: Text(routeCode),
                                  ),
                                  title: Text(
                                    'Route $routeCode',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  trailing:
                                      const Icon(Icons.arrow_forward_ios),
                                  onTap: () async {
                                    // Load route details before navigating
                                    try {
                                      final routeInfos = await _apiService
                                          .getRouteDetails(
                                              appState.region!, routeCode);
                                      if (routeInfos.isNotEmpty && mounted) {
                                        // Use the first route variation by default
                                        final routeInfo = routeInfos.first;
                                        appState.setRoute(routeCode,
                                            routeInfo.routeId, routeInfo);
                                        // ignore: use_build_context_synchronously
                                        Navigator.pushNamed(
                                            context, '/station-selection');
                                      }
                                    } catch (e) {
                                      if (mounted) {
                                        // ignore: use_build_context_synchronously
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                                'Error loading route: $e'),
                                          ),
                                        );
                                      }
                                    }
                                  },
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}
