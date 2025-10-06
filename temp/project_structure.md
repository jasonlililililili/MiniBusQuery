# MiniBus ETA App - Project Structure

## Directory Structure
```
lib/
├── main.dart                    # App entry point
├── models/                      # Data models
│   ├── region.dart
│   ├── route.dart
│   ├── route_stop.dart
│   └── eta.dart
├── services/                    # API services
│   └── gmb_api_service.dart
├── providers/                   # State management
│   └── app_state_provider.dart
├── screens/                     # UI screens
│   ├── region_selection_screen.dart
│   ├── route_selection_screen.dart
│   ├── station_selection_screen.dart
│   └── eta_display_screen.dart
└── widgets/                     # Reusable widgets
    └── breadcrumb_navigation.dart
```

## State Management Strategy
Using Provider for simplicity and efficiency:
- `AppStateProvider`: Holds region, routeCode, routeId, routeSeq, stopSeq, stopId
- Each screen reads/updates the relevant state
- Breadcrumb navigation uses state to navigate back

## Screen Flow
1. RegionSelectionScreen → Select HKI/KLN/NT
2. RouteSelectionScreen → Select route code from list
3. StationSelectionScreen → Select direction & stop
4. ETADisplayScreen → Show real-time arrivals with auto-refresh
