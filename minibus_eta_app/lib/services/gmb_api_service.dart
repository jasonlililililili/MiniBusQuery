import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/route.dart';
import '../models/route_stop.dart';
import '../models/eta.dart';

class GmbApiService {
  static const String baseUrl = 'https://data.etagmb.gov.hk';

  /// Get list of routes for a specific region
  /// Region: HKI (Hong Kong Island), KLN (Kowloon), NT (New Territories)
  Future<List<String>> getRoutesByRegion(String region) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/route/$region'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final routes = List<String>.from(data['data']['routes']);
        return routes;
      } else {
        throw Exception('Failed to load routes: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching routes: $e');
    }
  }

  /// Get route details including directions
  /// Returns list of route variations (different descriptions/schedules)
  Future<List<RouteInfo>> getRouteDetails(String region, String routeCode) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/route/$region/$routeCode'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final routeList = (data['data'] as List)
            .map((r) => RouteInfo.fromJson(r as Map<String, dynamic>))
            .toList();
        return routeList;
      } else {
        throw Exception('Failed to load route details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching route details: $e');
    }
  }

  /// Get stops for a specific route and direction
  Future<List<RouteStop>> getRouteStops(int routeId, int routeSeq) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/route-stop/$routeId/$routeSeq'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final stops = (data['data']['route_stops'] as List)
            .map((s) => RouteStop.fromJson(s as Map<String, dynamic>))
            .toList();
        return stops;
      } else {
        throw Exception('Failed to load route stops: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching route stops: $e');
    }
  }

  /// Get ETA for a specific route-stop combination
  Future<RouteStopEta> getRouteStopEta(
      int routeId, int routeSeq, int stopSeq) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/eta/route-stop/$routeId/$routeSeq/$stopSeq'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return RouteStopEta.fromJson(data['data'] as Map<String, dynamic>);
      } else {
        throw Exception('Failed to load ETA: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching ETA: $e');
    }
  }
}
