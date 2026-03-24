import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/charging_station.dart';
import '../../../theme/app_theme.dart';

class ConnectorGridWidget extends StatelessWidget {
  final List<ConnectorInfo> connectors;

  const ConnectorGridWidget({super.key, required this.connectors});

  IconData _connectorIcon(ConnectorType type) {
    switch (type) {
      case ConnectorType.ccs:
        return Icons.electrical_services_rounded;
      case ConnectorType.chademo:
        return Icons.settings_input_composite_rounded;
      case ConnectorType.type2:
        return Icons.power_rounded;
      case ConnectorType.tesla:
        return Icons.bolt_rounded;
      case ConnectorType.j1772:
        return Icons.outlet_rounded;
    }
  }

  Color _connectorColor(ConnectorType type) {
    switch (type) {
      case ConnectorType.ccs:
        return AppTheme.primary;
      case ConnectorType.chademo:
        return const Color(0xFF8B5CF6);
      case ConnectorType.type2:
        return AppTheme.accent;
      case ConnectorType.tesla:
        return const Color(0xFFEF4444);
      case ConnectorType.j1772:
        return const Color(0xFFF59E0B);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tipos de Conector',
            style: GoogleFonts.manrope(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          ...connectors.map(
            (connector) => _ConnectorCard(connector: connector),
          ),
        ],
      ),
    );
  }
}

class _ConnectorCard extends StatelessWidget {
  final ConnectorInfo connector;

  const _ConnectorCard({required this.connector});

  Color get _availabilityColor {
    if (connector.available == 0) return AppTheme.outOfService;
    if (connector.available < connector.total) return AppTheme.occupied;
    return AppTheme.available;
  }

  IconData _connectorIcon(ConnectorType type) {
    switch (type) {
      case ConnectorType.ccs:
        return Icons.electrical_services_rounded;
      case ConnectorType.chademo:
        return Icons.settings_input_composite_rounded;
      case ConnectorType.type2:
        return Icons.power_rounded;
      case ConnectorType.tesla:
        return Icons.bolt_rounded;
      case ConnectorType.j1772:
        return Icons.outlet_rounded;
    }
  }

  Color _connectorColor(ConnectorType type) {
    switch (type) {
      case ConnectorType.ccs:
        return AppTheme.primary;
      case ConnectorType.chademo:
        return const Color(0xFF8B5CF6);
      case ConnectorType.type2:
        return AppTheme.accent;
      case ConnectorType.tesla:
        return const Color(0xFFEF4444);
      case ConnectorType.j1772:
        return const Color(0xFFF59E0B);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _connectorColor(connector.type);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceVariant,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withAlpha(31),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(_connectorIcon(connector.type), color: color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  connector.typeName,
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      '${connector.powerKw.toStringAsFixed(0)} kW',
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.accent,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 3,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppTheme.textMuted,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '\$${connector.priceMxn.toStringAsFixed(2)} MXN/kWh',
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.available,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${connector.available}/${connector.total}',
                style: GoogleFonts.manrope(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: _availabilityColor,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              Text(
                'disponibles',
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  color: AppTheme.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
