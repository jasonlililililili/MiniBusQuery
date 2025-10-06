import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';

class BreadcrumbNavigation extends StatelessWidget {
  const BreadcrumbNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateProvider>(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.grey[200],
      child: Row(
        children: [
          _buildBreadcrumb(
            context,
            'Home',
            isActive: true,
            onTap: () {
              appState.resetToRegion();
              Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
            },
          ),
          if (appState.hasRegion) ...[
            const Icon(Icons.chevron_right, size: 16),
            _buildBreadcrumb(
              context,
              appState.region!,
              isActive: true,
              onTap: () {
                appState.resetToRoute();
                Navigator.of(context).popUntil((route) => route.settings.name == '/route-selection');
              },
            ),
          ],
          if (appState.hasRoute) ...[
            const Icon(Icons.chevron_right, size: 16),
            _buildBreadcrumb(
              context,
              appState.routeCode!,
              isActive: true,
              onTap: () {
                appState.resetToStation();
                Navigator.of(context).popUntil((route) => route.settings.name == '/station-selection');
              },
            ),
          ],
          if (appState.hasStation) ...[
            const Icon(Icons.chevron_right, size: 16),
            _buildBreadcrumb(
              context,
              'ETA',
              isActive: false,
              onTap: null,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBreadcrumb(
    BuildContext context,
    String label, {
    required bool isActive,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.blue : Colors.black87,
          fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
          decoration: isActive ? TextDecoration.underline : TextDecoration.none,
        ),
      ),
    );
  }
}
