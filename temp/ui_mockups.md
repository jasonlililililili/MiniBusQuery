# MiniBus ETA App - UI Screens Description

## Screen 1: Region Selection
```
┌─────────────────────────────────────┐
│ Select Region                    🏠 │
├─────────────────────────────────────┤
│ Home                                │
├─────────────────────────────────────┤
│                                     │
│ Choose a region to view GMB routes: │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │   Hong Kong Island              │ │
│ │   香港島                         │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │   Kowloon                       │ │
│ │   九龍                           │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │   New Territories               │ │
│ │   新界                           │ │
│ └─────────────────────────────────┘ │
│                                     │
└─────────────────────────────────────┘
```

## Screen 2: Route Selection
```
┌─────────────────────────────────────┐
│ Routes in HKI               🔄  ←   │
├─────────────────────────────────────┤
│ Home > HKI                          │
├─────────────────────────────────────┤
│ ┌─────────────────────────────────┐ │
│ │ ⓵ Route 1              →        │ │
│ └─────────────────────────────────┘ │
│ ┌─────────────────────────────────┐ │
│ │ ⓾ Route 10             →        │ │
│ └─────────────────────────────────┘ │
│ ┌─────────────────────────────────┐ │
│ │ ⑥⑨ Route 69            →        │ │
│ └─────────────────────────────────┘ │
│ ┌─────────────────────────────────┐ │
│ │ ...                             │ │
│ └─────────────────────────────────┘ │
└─────────────────────────────────────┘
```

## Screen 3: Station Selection
```
┌─────────────────────────────────────┐
│ Route 69                        ←   │
├─────────────────────────────────────┤
│ Home > HKI > 69                     │
├─────────────────────────────────────┤
│ Normal Schedule                     │
│ 正常班次                             │
│                                     │
│ Select Direction:                   │
│ ┌─────────────────────────────────┐ │
│ │ Cyberport → Quarry Bay         │ │
│ │ 數碼港 → 鰂魚涌                   │ │
│ └─────────────────────────────────┘ │
│                                     │
│ Select Stop:                        │
│ ┌─────────────────────────────────┐ │
│ │ ① Cyberport PTI        →       │ │
│ │   數碼港公共運輸交匯處            │ │
│ └─────────────────────────────────┘ │
│ ┌─────────────────────────────────┐ │
│ │ ② Information Crescent  →      │ │
│ │   資訊道                         │ │
│ └─────────────────────────────────┘ │
│ ┌─────────────────────────────────┐ │
│ │ ...                             │ │
│ └─────────────────────────────────┘ │
└─────────────────────────────────────┘
```

## Screen 4: ETA Display
```
┌─────────────────────────────────────┐
│ Real-Time ETA            🔄  ←      │
├─────────────────────────────────────┤
│ Home > HKI > 69 > ETA               │
├─────────────────────────────────────┤
│ ┌─────────────────────────────────┐ │
│ │ ⑥⑨ Route 69                    │ │
│ │    Cyberport PTI                │ │
│ │    Last updated: 15:30:00       │ │
│ └─────────────────────────────────┘ │
│                                     │
│ Next Arrivals:                      │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ ①  6 mins                       │ │
│ │     15:36:00                    │ │
│ └─────────────────────────────────┘ │
│ ┌─────────────────────────────────┐ │
│ │ ②  26 mins                      │ │
│ │     15:56:00                    │ │
│ │     Scheduled (未開出)           │ │
│ └─────────────────────────────────┘ │
│ ┌─────────────────────────────────┐ │
│ │ ③  46 mins                      │ │
│ │     16:16:00                    │ │
│ │     Scheduled (未開出)           │ │
│ └─────────────────────────────────┘ │
│                                     │
│ Auto-refreshing every 30 seconds    │
└─────────────────────────────────────┘
```

## UI Features

### Colors
- **Primary Color**: Green (GMB brand color)
- **AppBar**: Dark Green (#43A047 / Colors.green[700])
- **Buttons**: Green with white text
- **Cards**: White with subtle shadows
- **Breadcrumb**: Gray background with blue clickable links

### Typography
- **Headings**: Bold, 18-20px
- **Body**: Regular, 14-16px
- **Chinese Text**: Same size as English
- **Captions**: 12px, gray

### Icons
- **Circular avatars** with route numbers
- **Arrow icons** (→) for navigation
- **Refresh icon** in ETA screen
- **Error/Warning icons** for error states

### Interactions
- **Tap** on region/route/stop cards to navigate
- **Pull down** on ETA screen to refresh
- **Tap breadcrumb** to jump back
- **Tap refresh button** for manual refresh

### Loading States
- Circular progress indicator (green)
- Centered in screen
- Shows during API calls

### Error States
- Red error icon (⚠️)
- Error message text
- "Retry" button

### Empty States
- Gray icon (bus icon)
- "No arrivals scheduled" message
- Centered in card

## Responsive Design
- All screens scroll if content exceeds screen height
- Cards and buttons stretch to full width with padding
- Consistent 16px padding around content
- 8-12px spacing between elements
