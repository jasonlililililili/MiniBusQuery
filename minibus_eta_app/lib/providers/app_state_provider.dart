import 'package:flutter/foundation.dart';
import '../models/route.dart';

class AppStateProvider with ChangeNotifier {
  // Region state (HKI, KLN, NT)
  String? _region;
  
  // Route state
  String? _routeCode;
  int? _routeId;
  RouteInfo? _selectedRouteInfo;
  
  // Direction/Station state
  int? _routeSeq;
  int? _stopSeq;
  int? _stopId;
  String? _stopName;

  // Getters
  String? get region => _region;
  String? get routeCode => _routeCode;
  int? get routeId => _routeId;
  RouteInfo? get selectedRouteInfo => _selectedRouteInfo;
  int? get routeSeq => _routeSeq;
  int? get stopSeq => _stopSeq;
  int? get stopId => _stopId;
  String? get stopName => _stopName;

  // Check if we have all required data for each step
  bool get hasRegion => _region != null;
  bool get hasRoute => _region != null && _routeCode != null && _routeId != null;
  bool get hasStation => hasRoute && _routeSeq != null && _stopSeq != null && _stopId != null;

  // Setters
  void setRegion(String region) {
    _region = region;
    // Clear downstream state when region changes
    _routeCode = null;
    _routeId = null;
    _selectedRouteInfo = null;
    _routeSeq = null;
    _stopSeq = null;
    _stopId = null;
    _stopName = null;
    notifyListeners();
  }

  void setRoute(String routeCode, int routeId, RouteInfo routeInfo) {
    _routeCode = routeCode;
    _routeId = routeId;
    _selectedRouteInfo = routeInfo;
    // Clear downstream state when route changes
    _routeSeq = null;
    _stopSeq = null;
    _stopId = null;
    _stopName = null;
    notifyListeners();
  }

  void setStation(int routeSeq, int stopSeq, int stopId, String stopName) {
    _routeSeq = routeSeq;
    _stopSeq = stopSeq;
    _stopId = stopId;
    _stopName = stopName;
    notifyListeners();
  }

  // Reset to a specific step (for breadcrumb navigation)
  void resetToRegion() {
    _region = null;
    _routeCode = null;
    _routeId = null;
    _selectedRouteInfo = null;
    _routeSeq = null;
    _stopSeq = null;
    _stopId = null;
    _stopName = null;
    notifyListeners();
  }

  void resetToRoute() {
    _routeCode = null;
    _routeId = null;
    _selectedRouteInfo = null;
    _routeSeq = null;
    _stopSeq = null;
    _stopId = null;
    _stopName = null;
    notifyListeners();
  }

  void resetToStation() {
    _routeSeq = null;
    _stopSeq = null;
    _stopId = null;
    _stopName = null;
    notifyListeners();
  }
}
