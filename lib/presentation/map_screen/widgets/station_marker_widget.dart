import 'package:flutter/material.dart';
import '../../../models/charging_station.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/status_badge_widget.dart';

class StationMarkerWidget extends StatefulWidget {
  final ChargingStation station;
  final bool isSelected;
  final VoidCallback onTap;

  const StationMarkerWidget({
    super.key,
    required this.station,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<StationMarkerWidget> createState() => _StationMarkerWidgetState();
}

class _StationMarkerWidgetState extends State<StationMarkerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _pulseAnim = Tween<double>(begin: 0.85, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    if (widget.station.status == StationStatus.available) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Color get _color {
    switch (widget.station.status) {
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

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _pulseAnim,
        builder: (_, __) {
          return Transform.scale(
            scale: widget.isSelected ? 1.2 : _pulseAnim.value,
            child: _buildMarker(),
          );
        },
      ),
    );
  }

  Widget _buildMarker() {
    return Stack(
      alignment: Alignment.center,
      children: [
        if (widget.station.status == StationStatus.available)
          Container(
            width: widget.isSelected ? 52 : 40,
            height: widget.isSelected ? 52 : 40,
            decoration: BoxDecoration(
              color: _color.withAlpha(51),
              shape: BoxShape.circle,
            ),
          ),
        Container(
          width: widget.isSelected ? 38 : 30,
          height: widget.isSelected ? 38 : 30,
          decoration: BoxDecoration(
            color: AppTheme.surface,
            shape: BoxShape.circle,
            border: Border.all(color: _color, width: widget.isSelected ? 3 : 2),
            boxShadow: [
              BoxShadow(
                color: _color.withAlpha(102),
                blurRadius: widget.isSelected ? 12 : 6,
                spreadRadius: widget.isSelected ? 2 : 0,
              ),
            ],
          ),
          child: Icon(
            Icons.ev_station_rounded,
            size: widget.isSelected ? 20 : 16,
            color: _color,
          ),
        ),
      ],
    );
  }
}
