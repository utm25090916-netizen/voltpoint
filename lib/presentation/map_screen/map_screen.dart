import 'package:flutter/foundation.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';

import '../../core/app_export.dart';
import '../../data/mock_stations.dart';
import '../../models/charging_station.dart';
import '../../routes/app_routes.dart';
import './widgets/map_filter_bar_widget.dart';
import './widgets/map_search_bar_widget.dart';
import './widgets/station_bottom_panel_widget.dart';
import './widgets/station_marker_widget.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with TickerProviderStateMixin {
  late final MapController _mapController;
  late AnimationController _panelAnimController;
  late AnimationController _searchAnimController;
  late List<ChargingStation> _stations;
  List<ChargingStation> _filteredStations = [];
  ChargingStation? _selectedStation;
  LatLng? _userLocation;
  bool _isLocating = false;
  bool _searchOpen = false;
  String _activeFilter = 'Todos';
  String _searchQuery = '';
  String _locale = 'es';
  final DraggableScrollableController _sheetController =
      DraggableScrollableController();
  final TextEditingController _searchController = TextEditingController();

  static const LatLng _initialCenter = LatLng(22.1565, -101.5832);
  static const double _initialZoom = 7.0;

  static const Map<String, Map<String, String>> _i18n = {
    'es': {
      'nearbyStations': 'Estaciones Cercanas',
      'sortDistance': 'Ordenar: Distancia',
      'addStation': 'Agregar',
      'stationsCount': 'estaciones',
      'myLocation': 'Mi ubicación',
      'addStationTooltip': 'Agregar estación',
      'langTooltip': 'Cambiar idioma',
    },
    'en': {
      'nearbyStations': 'Nearby Stations',
      'sortDistance': 'Sort: Distance',
      'addStation': 'Add',
      'stationsCount': 'stations',
      'myLocation': 'My location',
      'addStationTooltip': 'Add station',
      'langTooltip': 'Change language',
    },
  };

  String _t(String key) => _i18n[_locale]?[key] ?? key;

  List<String> get _filters => _locale == 'es'
      ? ['Todos', 'CCS', 'CHAdeMO', 'Tipo 2', 'Tesla SC', 'Disponible']
      : ['All', 'CCS', 'CHAdeMO', 'Type 2', 'Tesla SC', 'Available'];

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _panelAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _searchAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
    );
    _stations = mockStationMaps.map(ChargingStation.fromMap).toList();
    _filteredStations = List.from(_stations);
    _requestLocationPermission();
  }

  @override
  void dispose() {
    _mapController.dispose();
    _panelAnimController.dispose();
    _searchAnimController.dispose();
    _sheetController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _requestLocationPermission() async {
    if (kIsWeb) {
      await _getCurrentLocation();
      return;
    }
    final permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      final req = await Geolocator.requestPermission();
      if (req == LocationPermission.denied ||
          req == LocationPermission.deniedForever) {
        return;
      }
    }
    await _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    setState(() => _isLocating = true);
    try {
      final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      final loc = LatLng(pos.latitude, pos.longitude);
      setState(() {
        _userLocation = loc;
        _isLocating = false;
      });
      _mapController.move(loc, 13.0);
    } catch (_) {
      setState(() => _isLocating = false);
    }
  }

  void _centerOnUser() {
    if (_userLocation != null) {
      _mapController.move(_userLocation!, 14.0);
    } else {
      _requestLocationPermission();
    }
  }

  void _toggleLocale() {
    setState(() {
      _locale = _locale == 'es' ? 'en' : 'es';
      _activeFilter = _filters.first;
      _applyFiltersAndSearch();
    });
  }

  void _applyFilter(String filter) {
    setState(() {
      _activeFilter = filter;
      _applyFiltersAndSearch();
    });
  }

  void _applyFiltersAndSearch() {
    List<ChargingStation> result = List.from(_stations);

    if (_searchQuery.isNotEmpty) {
      result = result
          .where(
            (s) =>
                s.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                s.city.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                s.address.toLowerCase().contains(_searchQuery.toLowerCase()),
          )
          .toList();
    }

    final isAll = _activeFilter == 'Todos' || _activeFilter == 'All';
    final isAvailable =
        _activeFilter == 'Disponible' || _activeFilter == 'Available';

    if (!isAll) {
      if (isAvailable) {
        result = result
            .where((s) => s.status == StationStatus.available)
            .toList();
      } else {
        final filterMap = {
          'CCS': ConnectorType.ccs,
          'CHAdeMO': ConnectorType.chademo,
          'Tipo 2': ConnectorType.type2,
          'Type 2': ConnectorType.type2,
          'Tesla SC': ConnectorType.tesla,
        };
        final ct = filterMap[_activeFilter];
        if (ct != null) {
          result = result
              .where((s) => s.connectors.any((c) => c.type == ct))
              .toList();
        }
      }
    }

    _filteredStations = result;
  }

  void _onStationSelected(ChargingStation station) {
    setState(() => _selectedStation = station);
    _mapController.move(LatLng(station.lat, station.lng), 15.0);
    _sheetController.animateTo(
      0.45,
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  void _onMapTap(TapPosition tapPos, LatLng point) {
    setState(() => _selectedStation = null);
  }

  Color _markerColor(StationStatus status) {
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

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;
    return Scaffold(
      backgroundColor: AppTheme.background,
      extendBody: true,
      body: SafeArea(
        child: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
      ),
    );
  }

  Widget _buildPhoneLayout() {
    return Stack(
      children: [
        _buildMap(),
        _buildTopControls(),
        _buildBottomSheet(),
        _buildFabs(),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      children: [
        Expanded(
          flex: 6,
          child: Stack(
            children: [_buildMap(), _buildTopControls(), _buildFabs()],
          ),
        ),
        Container(
          width: 360,
          color: AppTheme.surface,
          child: Column(
            children: [
              _buildTabletPanelHeader(),
              Expanded(
                child: StationBottomPanelWidget(
                  stations: _filteredStations,
                  selectedStation: _selectedStation,
                  onStationTap: _onStationSelected,
                  onNavigate: (s) => Navigator.pushNamed(
                    context,
                    AppRoutes.stationDetailScreen,
                    arguments: s,
                  ),
                  isTablet: true,
                  locale: _locale,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTabletPanelHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border(bottom: BorderSide(color: AppTheme.borderColor)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '${_filteredStations.length} ${_t('stationsCount')}',
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.addStationScreen),
                icon: const Icon(Icons.add_rounded, size: 16),
                label: Text(_t('addStation')),
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  textStyle: GoogleFonts.manrope(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          MapFilterBarWidget(
            filters: _filters,
            activeFilter: _activeFilter,
            onFilterSelected: _applyFilter,
          ),
        ],
      ),
    );
  }

  Widget _buildMap() {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: _initialCenter,
        initialZoom: _initialZoom,
        minZoom: 5,
        maxZoom: 18,
        onTap: _onMapTap,
      ),
      children: [
        TileLayer(
          urlTemplate:
              'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png',
          subdomains: const ['a', 'b', 'c', 'd'],
          userAgentPackageName: 'com.voltpoint.app',
        ),
        if (_userLocation != null)
          MarkerLayer(
            markers: [
              Marker(
                point: _userLocation!,
                width: 24,
                height: 24,
                child: _buildUserLocationMarker(),
              ),
            ],
          ),
        MarkerLayer(
          markers: _filteredStations.map((station) {
            final isSelected = _selectedStation?.id == station.id;
            return Marker(
              point: LatLng(station.lat, station.lng),
              width: isSelected ? 56 : 44,
              height: isSelected ? 56 : 44,
              child: StationMarkerWidget(
                station: station,
                isSelected: isSelected,
                onTap: () => _onStationSelected(station),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildUserLocationMarker() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.primary,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withAlpha(128),
            blurRadius: 12,
            spreadRadius: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildTopControls() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Column(
        children: [
          MapSearchBarWidget(
            controller: _searchController,
            isOpen: _searchOpen,
            onToggle: () {
              setState(() {
                _searchOpen = !_searchOpen;
                if (!_searchOpen) {
                  _searchController.clear();
                  _searchQuery = '';
                  _applyFiltersAndSearch();
                }
              });
            },
            onChanged: (val) {
              setState(() {
                _searchQuery = val;
                _applyFiltersAndSearch();
              });
            },
            resultCount: _filteredStations.length,
          ),
          if (!_searchOpen)
            MapFilterBarWidget(
              filters: _filters,
              activeFilter: _activeFilter,
              onFilterSelected: _applyFilter,
            ),
        ],
      ),
    );
  }

  Widget _buildBottomSheet() {
    return DraggableScrollableSheet(
      controller: _sheetController,
      initialChildSize: 0.28,
      minChildSize: 0.12,
      maxChildSize: 0.85,
      snap: true,
      snapSizes: const [0.12, 0.28, 0.55, 0.85],
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: Colors.black38,
                blurRadius: 20,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildSheetHandle(),
              _buildSheetHeader(),
              Expanded(
                child: StationBottomPanelWidget(
                  stations: _filteredStations,
                  selectedStation: _selectedStation,
                  onStationTap: _onStationSelected,
                  onNavigate: (s) => Navigator.pushNamed(
                    context,
                    AppRoutes.stationDetailScreen,
                    arguments: s,
                  ),
                  scrollController: scrollController,
                  isTablet: false,
                  locale: _locale,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSheetHandle() {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: AppTheme.textMuted.withAlpha(102),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildSheetHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Row(
        children: [
          Text(
            _t('nearbyStations'),
            style: GoogleFonts.manrope(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppTheme.primary.withAlpha(38),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${_filteredStations.length}',
              style: GoogleFonts.manrope(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppTheme.primary,
              ),
            ),
          ),
          const Spacer(),
          Text(
            _t('sortDistance'),
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppTheme.textMuted,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.unfold_more_rounded,
            size: 16,
            color: AppTheme.textMuted,
          ),
        ],
      ),
    );
  }

  Widget _buildFabs() {
    return Positioned(
      right: 16,
      bottom: 220,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildFab(
            icon: Icons.language_rounded,
            tooltip: _t('langTooltip'),
            onTap: _toggleLocale,
            color: AppTheme.surface,
            iconColor: AppTheme.accent,
            label: _locale == 'es' ? 'ES' : 'EN',
          ),
          const SizedBox(height: 12),
          _buildFab(
            icon: _isLocating
                ? Icons.hourglass_empty_rounded
                : Icons.my_location_rounded,
            tooltip: _t('myLocation'),
            onTap: _centerOnUser,
            color: AppTheme.surface,
            iconColor: AppTheme.primary,
          ),
          const SizedBox(height: 12),
          _buildFab(
            icon: Icons.add_location_alt_rounded,
            tooltip: _t('addStationTooltip'),
            onTap: () =>
                Navigator.pushNamed(context, AppRoutes.addStationScreen),
            color: AppTheme.primary,
            iconColor: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildFab({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
    required Color color,
    required Color iconColor,
    String? label,
  }) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: color,
        elevation: 8,
        shadowColor: Colors.black38,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          splashColor: AppTheme.primary.withAlpha(51),
          child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.borderColor),
            ),
            child: label != null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon, color: iconColor, size: 18),
                      const SizedBox(height: 1),
                      Text(
                        label,
                        style: GoogleFonts.manrope(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: iconColor,
                        ),
                      ),
                    ],
                  )
                : Icon(icon, color: iconColor, size: 22),
          ),
        ),
      ),
    );
  }
}
