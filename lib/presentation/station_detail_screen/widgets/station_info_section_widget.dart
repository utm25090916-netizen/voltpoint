import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/charging_station.dart';
import '../../../theme/app_theme.dart';

class StationInfoSectionWidget extends StatelessWidget {
  final ChargingStation station;

  const StationInfoSectionWidget({super.key, required this.station});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceVariant,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Información',
            style: GoogleFonts.manrope(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          _buildInfoRow(
            icon: Icons.location_on_rounded,
            label: 'Dirección',
            value: '${station.address}, ${station.city}',
            color: AppTheme.primary,
          ),
          const SizedBox(height: 12),
          _buildInfoRow(
            icon: Icons.schedule_rounded,
            label: 'Horario',
            value: station.hours,
            color: AppTheme.accent,
          ),
          const SizedBox(height: 12),
          _buildInfoRow(
            icon: Icons.phone_rounded,
            label: 'Teléfono',
            value: station.phone,
            color: AppTheme.available,
          ),
          const SizedBox(height: 12),
          _buildInfoRow(
            icon: Icons.power_rounded,
            label: 'Conectores',
            value:
                '${station.availableConnectors} disponibles de ${station.totalConnectors}',
            color: AppTheme.occupied,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: color.withAlpha(31),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.manrope(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textMuted,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: GoogleFonts.manrope(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
