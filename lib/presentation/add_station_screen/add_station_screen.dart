import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';

import '../../core/app_export.dart';
import './widgets/connector_selector_widget.dart';
import './widgets/form_section_widget.dart';
import './widgets/hours_picker_widget.dart';
import './widgets/location_picker_widget.dart';

class AddStationScreen extends StatefulWidget {
  const AddStationScreen({super.key});

  @override
  State<AddStationScreen> createState() => _AddStationScreenState();
}

class _AddStationScreenState extends State<AddStationScreen>
    with SingleTickerProviderStateMixin {
  // TODO: Replace with Riverpod/Bloc for production
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _websiteController = TextEditingController();

  LatLng? _selectedLocation;
  String _selectedCity = 'Aguascalientes';
  String _openTime = '06:00';
  String _closeTime = '23:00';
  bool _isOpen24h = false;
  bool _isSubmitting = false;
  int _currentStep = 0;

  final List<Map<String, dynamic>> _selectedConnectors = [];

  final List<String> _mexicanCities = [
    'Aguascalientes',
    'Zacatecas',
    'San Luis Potosí',
    'Guadalajara',
    'Zapopan',
    'Ciudad de México',
    'Monterrey',
    'Puebla',
    'Querétaro',
    'León',
    'Tijuana',
    'Mérida',
    'Cancún',
    'Chihuahua',
    'Hermosillo',
  ];

  static const LatLng _defaultCenter = LatLng(22.1565, -101.5832);

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  void _onMapTap(TapPosition tapPos, LatLng point) {
    setState(() => _selectedLocation = point);
    HapticFeedback.lightImpact();
  }

  Future<void> _submitStation() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedLocation == null) {
      _showError('Toca el mapa para seleccionar la ubicación de la estación.');
      return;
    }
    if (_selectedConnectors.isEmpty) {
      _showError('Agrega al menos un tipo de conector.');
      return;
    }

    setState(() => _isSubmitting = true);

    // TODO: Replace with actual API call to backend
    await Future.delayed(const Duration(milliseconds: 1800));

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: Colors.white,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '¡Estación enviada! Será revisada en 24–48 horas.',
                style: GoogleFonts.manrope(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppTheme.available,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 4),
      ),
    );
    Navigator.pop(context);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: Colors.white,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: GoogleFonts.manrope(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppTheme.outOfService,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
      ),
      bottomNavigationBar: _buildSubmitBar(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppTheme.surface,
      elevation: 0,
      scrolledUnderElevation: 1,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded, color: AppTheme.textPrimary),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        'Agregar Estación',
        style: GoogleFonts.manrope(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppTheme.textPrimary,
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(4),
        child: _buildStepIndicator(),
      ),
    );
  }

  Widget _buildStepIndicator() {
    final steps = ['Ubicación', 'General', 'Conectores', 'Horario'];
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: AppTheme.surface,
      child: Row(
        children: List.generate(steps.length, (index) {
          final isActive = index == _currentStep;
          final isDone = index < _currentStep;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _currentStep = index),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: isActive ? 20 : 16,
                        height: isActive ? 20 : 16,
                        decoration: BoxDecoration(
                          color: isDone
                              ? AppTheme.available
                              : isActive
                              ? AppTheme.primary
                              : AppTheme.surfaceVariant,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isActive
                                ? AppTheme.primary
                                : isDone
                                ? AppTheme.available
                                : AppTheme.borderColor,
                            width: 1.5,
                          ),
                        ),
                        child: Center(
                          child: isDone
                              ? const Icon(
                                  Icons.check_rounded,
                                  size: 10,
                                  color: Colors.white,
                                )
                              : Text(
                                  '${index + 1}',
                                  style: GoogleFonts.manrope(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    color: isActive
                                        ? Colors.white
                                        : AppTheme.textMuted,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        steps[index],
                        style: GoogleFonts.manrope(
                          fontSize: 11,
                          fontWeight: isActive
                              ? FontWeight.w700
                              : FontWeight.w400,
                          color: isActive
                              ? AppTheme.primary
                              : isDone
                              ? AppTheme.available
                              : AppTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 2,
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppTheme.primary
                          : isDone
                          ? AppTheme.available
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPhoneLayout() {
    return Form(
      key: _formKey,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        transitionBuilder: (child, anim) => SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.06, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
          child: FadeTransition(opacity: anim, child: child),
        ),
        child: _buildStepContent(_currentStep),
      ),
    );
  }

  Widget _buildTabletLayout() {
    return Form(
      key: _formKey,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  LocationPickerWidget(
                    selectedLocation: _selectedLocation,
                    defaultCenter: _defaultCenter,
                    onMapTap: _onMapTap,
                  ),
                  const SizedBox(height: 20),
                  _buildGeneralInfoSection(),
                ],
              ),
            ),
          ),
          Container(width: 1, color: AppTheme.borderColor),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  ConnectorSelectorWidget(
                    selectedConnectors: _selectedConnectors,
                    onConnectorsChanged: (connectors) {
                      setState(() {
                        _selectedConnectors.clear();
                        _selectedConnectors.addAll(connectors);
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  HoursPickerWidget(
                    openTime: _openTime,
                    closeTime: _closeTime,
                    isOpen24h: _isOpen24h,
                    onOpenTimeChanged: (t) => setState(() => _openTime = t),
                    onCloseTimeChanged: (t) => setState(() => _closeTime = t),
                    onOpen24hChanged: (v) => setState(() => _isOpen24h = v),
                  ),
                  const SizedBox(height: 20),
                  _buildContactSection(),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent(int step) {
    switch (step) {
      case 0:
        return SingleChildScrollView(
          key: const ValueKey(0),
          padding: const EdgeInsets.all(16),
          child: LocationPickerWidget(
            selectedLocation: _selectedLocation,
            defaultCenter: _defaultCenter,
            onMapTap: _onMapTap,
          ),
        );
      case 1:
        return SingleChildScrollView(
          key: const ValueKey(1),
          padding: const EdgeInsets.all(16),
          child: _buildGeneralInfoSection(),
        );
      case 2:
        return SingleChildScrollView(
          key: const ValueKey(2),
          padding: const EdgeInsets.all(16),
          child: ConnectorSelectorWidget(
            selectedConnectors: _selectedConnectors,
            onConnectorsChanged: (connectors) {
              setState(() {
                _selectedConnectors.clear();
                _selectedConnectors.addAll(connectors);
              });
            },
          ),
        );
      case 3:
        return SingleChildScrollView(
          key: const ValueKey(3),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              HoursPickerWidget(
                openTime: _openTime,
                closeTime: _closeTime,
                isOpen24h: _isOpen24h,
                onOpenTimeChanged: (t) => setState(() => _openTime = t),
                onCloseTimeChanged: (t) => setState(() => _closeTime = t),
                onOpen24hChanged: (v) => setState(() => _isOpen24h = v),
              ),
              const SizedBox(height: 16),
              _buildContactSection(),
            ],
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildGeneralInfoSection() {
    return FormSectionWidget(
      title: 'Información General',
      icon: Icons.info_outline_rounded,
      children: [
        _AnimatedFormField(
          controller: _nameController,
          label: 'Nombre de la estación',
          hint: 'ej. VoltPoint Andares',
          icon: Icons.ev_station_rounded,
          validator: (v) =>
              (v == null || v.isEmpty) ? 'El nombre es obligatorio' : null,
        ),
        const SizedBox(height: 16),
        _AnimatedFormField(
          controller: _addressController,
          label: 'Dirección',
          hint: 'Calle, número, colonia',
          icon: Icons.location_on_rounded,
          validator: (v) =>
              (v == null || v.isEmpty) ? 'La dirección es obligatoria' : null,
        ),
        const SizedBox(height: 16),
        _buildCityDropdown(),
        if (_selectedLocation != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.primary.withAlpha(20),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTheme.primary.withAlpha(77)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.gps_fixed_rounded,
                  size: 14,
                  color: AppTheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Lat: ${_selectedLocation!.latitude.toStringAsFixed(4)}, '
                  'Lng: ${_selectedLocation!.longitude.toStringAsFixed(4)}',
                  style: GoogleFonts.manrope(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primary,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCityDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: DropdownButtonFormField<String>(
        initialValue: _selectedCity,
        dropdownColor: AppTheme.surfaceVariant,
        style: GoogleFonts.manrope(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppTheme.textPrimary,
        ),
        decoration: InputDecoration(
          labelText: 'Ciudad',
          labelStyle: GoogleFonts.manrope(
            fontSize: 13,
            color: AppTheme.textMuted,
          ),
          prefixIcon: const Icon(
            Icons.location_city_rounded,
            size: 18,
            color: AppTheme.textMuted,
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          filled: false,
        ),
        items: _mexicanCities
            .map((city) => DropdownMenuItem(value: city, child: Text(city)))
            .toList(),
        onChanged: (val) {
          if (val != null) setState(() => _selectedCity = val);
        },
        icon: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: AppTheme.textMuted,
        ),
      ),
    );
  }

  Widget _buildContactSection() {
    return FormSectionWidget(
      title: 'Contacto',
      icon: Icons.contact_phone_rounded,
      children: [
        _AnimatedFormField(
          controller: _phoneController,
          label: 'Teléfono (opcional)',
          hint: '+52 449 123 4567',
          icon: Icons.phone_rounded,
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 16),
        _AnimatedFormField(
          controller: _websiteController,
          label: 'Sitio web (opcional)',
          hint: 'https://voltpoint.mx',
          icon: Icons.language_rounded,
          keyboardType: TextInputType.url,
        ),
      ],
    );
  }

  Widget _buildSubmitBar() {
    final isLastStep = _currentStep == 3;
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border(top: BorderSide(color: AppTheme.borderColor)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(77),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          if (!isTablet && _currentStep > 0) ...[
            OutlinedButton(
              onPressed: () => setState(() => _currentStep--),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.textSecondary,
                side: const BorderSide(color: AppTheme.borderColor),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Anterior',
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: SizedBox(
              height: 50,
              child: FilledButton(
                onPressed: _isSubmitting
                    ? null
                    : (isLastStep || isTablet)
                    ? _submitStation
                    : () => setState(() => _currentStep++),
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  disabledBackgroundColor: AppTheme.primary.withAlpha(128),
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: _isSubmitting
                      ? const SizedBox(
                          key: ValueKey('loading'),
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                      : Row(
                          key: ValueKey(isLastStep ? 'submit' : 'next'),
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              (isLastStep || isTablet)
                                  ? Icons.cloud_upload_rounded
                                  : Icons.arrow_forward_rounded,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              (isLastStep || isTablet)
                                  ? 'Enviar Estación'
                                  : 'Continuar',
                              style: GoogleFonts.manrope(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedFormField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const _AnimatedFormField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType,
    this.validator,
  });

  @override
  State<_AnimatedFormField> createState() => _AnimatedFormFieldState();
}

class _AnimatedFormFieldState extends State<_AnimatedFormField> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: _isFocused
            ? [
                BoxShadow(
                  color: AppTheme.primary.withAlpha(38),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Focus(
        onFocusChange: (focused) => setState(() => _isFocused = focused),
        child: TextFormField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          validator: widget.validator,
          style: GoogleFonts.manrope(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.textPrimary,
          ),
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: widget.hint,
            prefixIcon: Icon(
              widget.icon,
              size: 18,
              color: _isFocused ? AppTheme.primary : AppTheme.textMuted,
            ),
            filled: true,
            fillColor: AppTheme.surfaceVariant,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppTheme.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppTheme.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppTheme.primary, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppTheme.outOfService),
            ),
            labelStyle: GoogleFonts.manrope(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: _isFocused ? AppTheme.primary : AppTheme.textMuted,
            ),
            hintStyle: GoogleFonts.manrope(
              fontSize: 13,
              color: AppTheme.textMuted,
            ),
            errorStyle: GoogleFonts.manrope(
              fontSize: 11,
              color: AppTheme.outOfService,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ),
    );
  }
}
