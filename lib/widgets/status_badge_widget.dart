import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

enum StationStatus { available, occupied, outOfService, maintenance }

class StatusBadgeWidget extends StatelessWidget {
  final StationStatus status;
  final bool compact;

  const StatusBadgeWidget({
    super.key,
    required this.status,
    this.compact = false,
  });

  Color get _color {
    switch (status) {
      case StationStatus.available:
        return AppTheme.available;
      case StationStatus.occupied:
        return AppTheme.occupied;
      case StationStatus.outOfService:
        return AppTheme.outOfService;
      case StationStatus.maintenance:
        return AppTheme.maintenance;
    }
  }

  String get _label {
    switch (status) {
      case StationStatus.available:
        return 'Disponible';
      case StationStatus.occupied:
        return 'Ocupado';
      case StationStatus.outOfService:
        return 'Fuera de Servicio';
      case StationStatus.maintenance:
        return 'Mantenimiento';
    }
  }

  IconData get _icon {
    switch (status) {
      case StationStatus.available:
        return Icons.check_circle_rounded;
      case StationStatus.occupied:
        return Icons.schedule_rounded;
      case StationStatus.outOfService:
        return Icons.cancel_rounded;
      case StationStatus.maintenance:
        return Icons.build_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 4 : 5,
      ),
      decoration: BoxDecoration(
        color: _color.withAlpha(38),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _color.withAlpha(102), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: compact ? 6 : 7,
            height: compact ? 6 : 7,
            decoration: BoxDecoration(color: _color, shape: BoxShape.circle),
          ),
          SizedBox(width: compact ? 4 : 5),
          Text(
            _label,
            style: GoogleFonts.manrope(
              fontSize: compact ? 10 : 11,
              fontWeight: FontWeight.w700,
              color: _color,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
