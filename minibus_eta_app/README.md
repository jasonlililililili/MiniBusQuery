# MiniBus ETA App

A Flutter application for viewing real-time arrival information for Hong Kong's Green Minibus (GMB) service.

## Features

- **Region Selection**: Choose from Hong Kong Island (HKI), Kowloon (KLN), or New Territories (NT)
- **Route Selection**: Browse and select from available GMB routes in the chosen region
- **Station/Direction Selection**: Select the direction and stop for your chosen route
- **Real-Time ETA Display**: View live arrival times with auto-refresh every 30 seconds
- **Breadcrumb Navigation**: Easy navigation back to any previous screen

## App Flow

1. **Region Selection Screen** → Select your region (HKI/KLN/NT)
2. **Route Selection Screen** → Choose a route from the list
3. **Station Selection Screen** → Select direction and stop
4. **ETA Display Screen** → View real-time arrivals

## Architecture

### State Management
- Uses **Provider** for state management
- `AppStateProvider` maintains the app state across screens:
  - `region`: Selected region (HKI/KLN/NT)
  - `routeCode`: Selected route code
  - `routeId`: Route ID from API
  - `routeSeq`: Selected direction (1 or 2)
  - `stopSeq`: Stop sequence number
  - `stopId`: Stop identifier
  - `stopName`: Name of the selected stop

### Project Structure
```
lib/
├── main.dart                           # App entry point
├── models/                             # Data models
│   ├── route.dart                      # Route and Direction models
│   ├── route_stop.dart                 # Stop model
│   └── eta.dart                        # ETA models
├── services/                           # API services
│   └── gmb_api_service.dart            # GMB API client
├── providers/                          # State management
│   └── app_state_provider.dart         # App state provider
├── screens/                            # UI screens
│   ├── region_selection_screen.dart    # Region picker
│   ├── route_selection_screen.dart     # Route list
│   ├── station_selection_screen.dart   # Direction & stop picker
│   └── eta_display_screen.dart         # ETA display with auto-refresh
└── widgets/                            # Reusable widgets
    └── breadcrumb_navigation.dart      # Breadcrumb navigation bar
```

## API Integration

The app uses the Hong Kong GMB Real-Time Arrival Information System API:
- **Base URL**: `https://data.etagmb.gov.hk`
- API Specification: See `../GMB_ETA_API_Specification.md`

### Key Endpoints Used:
1. `GET /route/{region}` - Get routes by region
2. `GET /route/{region}/{route_code}` - Get route details
3. `GET /route-stop/{route_id}/{route_seq}` - Get stops for route
4. `GET /eta/route-stop/{route_id}/{route_seq}/{stop_seq}` - Get ETA

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  http: ^1.2.0              # HTTP client for API calls
  provider: ^6.1.1          # State management
  json_annotation: ^4.8.1   # JSON serialization
  intl: ^0.19.0             # Date/time formatting
```

## Getting Started

### Prerequisites
- Flutter SDK 3.27.3 or higher
- Dart 3.6.1 or higher

### Installation

1. Navigate to the app directory:
   ```bash
   cd minibus_eta_app
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

## Features in Detail

### Auto-Refresh
- ETA screen automatically refreshes every 30 seconds
- Pull-to-refresh gesture supported
- Manual refresh button in app bar

### Multilingual Support
- Displays both English and Traditional Chinese text
- Route names, stop names, and descriptions in both languages

### Error Handling
- Graceful error handling with retry options
- Clear error messages for network issues
- Service unavailability notifications

### User Experience
- Clean, intuitive Material Design interface
- Loading indicators for async operations
- Color-coded UI elements (Green theme for GMB)
- Breadcrumb navigation for easy backtracking

## Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## License

This project is for educational purposes.

## Acknowledgments

- Data provided by Hong Kong Transport Department
- GMB Real-Time Arrival Information System API

