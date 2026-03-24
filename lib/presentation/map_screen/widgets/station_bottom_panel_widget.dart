import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/app_export.dart';
import '../../../models/charging_station.dart';

class StationBottomPanelWidget extends StatelessWidget {
  final List<ChargingStation> stations;
  final ChargingStation? selectedStation;
  final ValueChanged<ChargingStation> onStationTap;
  final ValueChanged<ChargingStation> onNavigate;
  final ScrollController? scrollController;
  final bool isTablet;
  final String locale;

  const StationBottomPanelWidget({
    super.key,
    required this.stations,
    required this.selectedStation,
    required this.onStationTap,
    required this.onNavigate,
    this.scrollController,
    required this.isTablet,
    this.locale = 'es',
  });

  @override
  Widget build(BuildContext context) {
    if (stations.isEmpty) {
      return const EmptyStateWidget(
        icon: Icons.ev_station_outlined,
        title: 'Sin estaciones encontradas',
        description:
            'Intenta cambiar el filtro o ampliar la búsqueda a otra ciudad.',
      );
    }
    return ListView.builder(
      controller: scrollController,
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 120),
      itemCount: stations.length,
      itemBuilder: (context, index) {
        final station = stations[index];
        final isSelected = selectedStation?.id == station.id;
        return _StationPanelCard(
          station: station,
          isSelected: isSelected,
          onTap: () => onStationTap(station),
          onNavigate: () => onNavigate(station),
          index: index,
          locale: locale,
        );
      },
    );
  }
}

class _StationPanelCard extends StatefulWidget {
  final ChargingStation station;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onNavigate;
  final int index;
  final String locale;

  const _StationPanelCard({
    required this.station,
    required this.isSelected,
    required this.onTap,
    required this.onNavigate,
    required this.index,
    required this.locale,
  });

  @override
  State<_StationPanelCard> createState() => _StationPanelCardState();
}

class _StationPanelCardState extends State<_StationPanelCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _entranceController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _fadeAnim = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOut,
    );
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _entranceController,
            curve: Curves.easeOutCubic,
          ),
        );

    final delay = Duration(milliseconds: (widget.index * 60).clamp(0, 400));
    Future.delayed(delay, () {
      if (mounted) _entranceController.forward();
    });
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  Future<void> _openGoogleMapsNavigation() async {
    final lat = widget.station.lat;
    final lng = widget.station.lng;
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=$lat,$lng',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? AppTheme.primary.withAlpha(20)
                  : AppTheme.surfaceVariant,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: widget.isSelected
                    ? AppTheme.primary.withAlpha(128)
                    : AppTheme.borderColor,
                width: widget.isSelected ? 1.5 : 1,
              ),
              boxShadow: widget.isSelected
                  ? [
                      BoxShadow(
                        color: AppTheme.primary.withAlpha(38),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: widget.onTap,
                splashColor: AppTheme.primary.withAlpha(26),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildCardHeader(),
                      const SizedBox(height: 10),
                      _buildConnectorRow(),
                      const SizedBox(height: 10),
                      _buildMetricsRow(),
                      if (widget.isSelected) ...[
                        const SizedBox(height: 10),
                        _buildActionButtons(),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCardHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppTheme.background,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.borderColor),
          ),
          child: Icon(
            Icons.ev_station_rounded,
            color: _statusColor(widget.station.status),
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.station.name,
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    size: 12,
                    color: AppTheme.textMuted,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    widget.station.city,
                    style: GoogleFonts.manrope(
                      fontSize: 12,
                      color: AppTheme.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        StatusBadgeWidget(status: widget.station.status, compact: true),
      ],
    );
  }

  Widget _buildConnectorRow() {
    final connectorTypes = widget.station.connectors
        .map((c) => c.typeName)
        .toSet()
        .toList();
    return Wrap(
      spacing: 6,
      runSpacing: 4,
      children: connectorTypes.map((type) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: AppTheme.background,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppTheme.borderColor),
          ),
          child: Text(
            type,
            style: GoogleFonts.manrope(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppTheme.textSecondary,
              letterSpacing: 0.2,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMetricsRow() {
    return Row(
      children: [
        _buildMetric(
          icon: Icons.straighten_rounded,
          value: '${widget.station.distanceKm.toStringAsFixed(1)} km',
          color: AppTheme.accent,
        ),
        const SizedBox(width: 16),
        _buildMetric(
          icon: Icons.payments_rounded,
          value: 'desde \$${widget.station.minPriceMxn.toStringAsFixed(2)}/kWh',
          color: AppTheme.available,
        ),
        const SizedBox(width: 16),
        _buildMetric(
          icon: Icons.star_rounded,
          value: widget.station.rating.toStringAsFixed(1),
          color: const Color(0xFFFBBF24),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: _availabilityColor(widget.station).withAlpha(38),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            '${widget.station.availableConnectors}/${widget.station.totalConnectors}',
            style: GoogleFonts.manrope(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: _availabilityColor(widget.station),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMetric({
    required IconData icon,
    required String value,
    required Color color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color),
        const SizedBox(width: 3),
        Text(
          value,
          style: GoogleFonts.manrope(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    final isEs = widget.locale == 'es';
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 40,
            child: OutlinedButton.icon(
              onPressed: widget.onNavigate,
              icon: const Icon(Icons.info_outline_rounded, size: 15),
              label: Text(
                isEs ? 'Ver detalles' : 'View details',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.primary,
                side: BorderSide(color: AppTheme.primary.withAlpha(180)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: SizedBox(
            height: 40,
            child: FilledButton.icon(
              onPressed: _openGoogleMapsNavigation,
              icon: const Icon(Icons.navigation_rounded, size: 15),
              label: Text(
                isEs ? 'Iniciar navegación' : 'Start navigation',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Color _statusColor(StationStatus status) {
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

  Color _availabilityColor(ChargingStation s) {
    if (s.availableConnectors == 0) return AppTheme.outOfService;
    if (s.availableConnectors < s.totalConnectors ~/ 2) {
      return AppTheme.occupied;
    }
    return AppTheme.available;
  }
}
