# GMB ETA API Quick Reference

## Base URL
`https://data.etagmb.gov.hk`

## Key Concepts
- **Regions**: HKI (Hong Kong Island), KLN (Kowloon), NT (New Territories)
- **Route ID**: Unique identifier for a route
- **Route Code**: Route name (e.g., "69", "1A") - unique within region
- **Route Sequence**: 1 or 2 (different directions), 1 for circular routes
- **Stop ID**: Unique identifier for a stop

## API Flow for Our App

### 1. Get Routes by Region
**Endpoint**: `GET /route/{region}`
**Example**: `GET /route/HKI`
**Response**:
```json
{
  "type": "Routes-Regional",
  "data": {
    "routes": ["1", "10", "69", ...],
    "data_timestamp": "2020-12-22T11:27:48.705+08:00"
  }
}
```

### 2. Get Route Details
**Endpoint**: `GET /route/{region}/{route_code}` OR `GET /route/{route_id}`
**Example**: `GET /route/HKI/69`
**Response**: Array of route variations with directions
- Each route has `route_id`, `route_code`, `description`
- Each direction has `route_seq`, `orig_tc/en`, `dest_tc/en`, `headways`

### 3. Get Stops for Route
**Endpoint**: `GET /route-stop/{route_id}/{route_seq}`
**Example**: `GET /route-stop/2000410/1`
**Response**:
```json
{
  "type": "Route-Stop",
  "data": {
    "route_stops": [
      {
        "stop_seq": 1,
        "stop_id": 20003337,
        "name_tc": "數碼港公共運輸交匯處",
        "name_en": "Cyberport Public Transport Interchange"
      },
      ...
    ]
  }
}
```

### 4. Get ETA for Route-Stop
**Endpoint**: `GET /eta/route-stop/{route_id}/{route_seq}/{stop_seq}`
**Example**: `GET /eta/route-stop/2000410/1/1`
**Response**:
```json
{
  "type": "ETA-Route-Stop",
  "data": {
    "enabled": true,
    "stop_id": 20003337,
    "eta": [
      {
        "eta_seq": 1,
        "diff": 6,  // minutes
        "timestamp": "2020-12-28T15:20:00.000+08:00",
        "remarks_en": "Scheduled"
      },
      ...
    ]
  }
}
```

## App State Flow
1. **Region Selection** → Store `region` (HKI/KLN/NT)
2. **Route Selection** → Store `routeCode` + get `routeId`
3. **Station/Direction Selection** → Store `routeSeq`, `stopSeq`, `stopId`
4. **ETA Display** → Show real-time arrivals

## Multilingual Support
All text fields come in three languages:
- `*_tc`: Traditional Chinese
- `*_sc`: Simplified Chinese
- `*_en`: English
