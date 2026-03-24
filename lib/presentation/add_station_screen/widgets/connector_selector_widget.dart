import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/charging_station.dart';
import '../../../theme/app_theme.dart';

class ConnectorSelectorWidget extends StatefulWidget {
  final List<Map<String, dynamic>> selectedConnectors;
  final ValueChanged<List<Map<String, dynamic>>> onConnectorsChanged;

  const ConnectorSelectorWidget({
    super.key,
    required this.selectedConnectors,
    required this.onConnectorsChanged,
  });

  @override
  State<ConnectorSelectorWidget> createState() =>
      _ConnectorSelectorWidgetState();
}

class _ConnectorSelectorWidgetState extends State<ConnectorSelectorWidget> {
  // TODO: Replace with Riverpod/Bloc for production
  final List<Map<String, dynamic>> _connectors = [];

  final List<Map<String, dynamic>> _connectorTypes = [
    {
      'type': ConnectorType.ccs,
      'name': 'CCS',
      'description': 'Combined Charging System',
      'icon': Icons.electrical_services_rounded,
      'color': AppTheme.primary,
    },
    {
      'type': ConnectorType.chademo,
      'name': 'CHAdeMO',
      'description': 'Nissan, Mitsubishi',
      'icon': Icons.settings_input_composite_rounded,
      'color': const Color(0xFF8B5CF6),
    },
    {
      'type': ConnectorType.type2,
      'name': 'Tipo 2',
      'description': 'IEC 62196 — AC',
      'icon': Icons.power_rounded,
      'color': AppTheme.accent,
    },
    {
      'type': ConnectorType.tesla,
      'name': 'Tesla SC',
      'description': 'Tesla Supercharger',
      'icon': Icons.bolt_rounded,
      'color': const Color(0xFFEF4444),
    },
    {
      'type': ConnectorType.j1772,
      'name': 'J1772',
      'description': 'SAE — AC Level 1/2',
      'icon': Icons.outlet_rounded,
      'color': const Color(0xFFF59E0B),
    },
  ];

  @override
  void initState() {
    super.initState();
    _connectors.addAll(widget.selectedConnectors);
  }

  void _addConnector(Map<String, dynamic> typeInfo) {
    HapticFeedback.lightImpact();
    setState(() {
      _connectors.add({
        'type': typeInfo['type'],
        'name': typeInfo['name'],
        'color': typeInfo['color'],
        'icon': typeInfo['icon'],
        'powerKw': 50.0,
        'priceMxn': 5.00,
        'total': 2,
      });
    });
    widget.onConnectorsChanged(List.from(_connectors));
  }

  void _removeConnector(int index) {
    HapticFeedback.lightImpact();
    setState(() => _connectors.removeAt(index));
    widget.onConnectorsChanged(List.from(_connectors));
  }

  void _updateConnector(int index, String field, dynamic value) {
    setState(() => _connectors[index][field] = value);
    widget.onConnectorsChanged(List.from(_connectors));
  }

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
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppTheme.accent.withAlpha(31),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.electrical_services_rounded,
                  color: AppTheme.accent,
                  size: 16,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Conectores',
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withAlpha(38),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${_connectors.length} agregados',
                  style: GoogleFonts.manrope(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'Agregar tipo de conector:',
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.textMuted,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _connectorTypes.map((typeInfo) {
              final color = typeInfo['color'] as Color;
              return Material(
                color: AppTheme.background,
                borderRadius: BorderRadius.circular(10),
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => _addConnector(typeInfo),
                  splashColor: color.withAlpha(51),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppTheme.borderColor),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          typeInfo['icon'] as IconData,
                          size: 14,
                          color: color,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          typeInfo['name'] as String,
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.add_rounded,
                          size: 12,
                          color: AppTheme.textMuted,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          if (_connectors.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(height: 1, color: AppTheme.borderColor),
            const SizedBox(height: 16),
            Text(
              'Configurar conectores:',
              style: GoogleFonts.manrope(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.textMuted,
              ),
            ),
            const SizedBox(height: 10),
            ...List.generate(_connectors.length, (index) {
              final connector = _connectors[index];
              final color = connector['color'] as Color;
              return _ConnectorConfigCard(
                connector: connector,
                color: color,
                onRemove: () => _removeConnector(index),
                onPowerChanged: (v) => _updateConnector(index, 'powerKw', v),
                onPriceChanged: (v) => _updateConnector(index, 'priceMxn', v),
                onTotalChanged: (v) => _updateConnector(index, 'total', v),
              );
            }),
          ],
        ],
      ),
    );
  }
}

class _ConnectorConfigCard extends StatelessWidget {
  final Map<String, dynamic> connector;
  final Color color;
  final VoidCallback onRemove;
  final ValueChanged<double> onPowerChanged;
  final ValueChanged<double> onPriceChanged;
  final ValueChanged<int> onTotalChanged;

  const _ConnectorConfigCard({
    required this.connector,
    required this.color,
    required this.onRemove,
    required this.onPowerChanged,
    required this.onPriceChanged,
    required this.onTotalChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withAlpha(77)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: color.withAlpha(31),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  connector['icon'] as IconData,
                  color: color,
                  size: 16,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                connector['name'] as String,
                style: GoogleFonts.manrope(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const Spacer(),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: onRemove,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    child: const Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: AppTheme.outOfService,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildNumberField(
                  label: 'Potencia (kW)',
                  initialValue: (connector['powerKw'] as double)
                      .toStringAsFixed(0),
                  suffix: 'kW',
                  onChanged: (v) {
                    final parsed = double.tryParse(v);
                    if (parsed != null) onPowerChanged(parsed);
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildNumberField(
                  label: 'Precio MXN/kWh',
                  initialValue: (connector['priceMxn'] as double)
                      .toStringAsFixed(2),
                  suffix: '\$',
                  onChanged: (v) {
                    final parsed = double.tryParse(v);
                    if (parsed != null) onPriceChanged(parsed);
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildNumberField(
                  label: 'Cantidad',
                  initialValue: (connector['total'] as int).toString(),
                  suffix: 'uds',
                  onChanged: (v) {
                    final parsed = int.tryParse(v);
                    if (parsed != null) onTotalChanged(parsed);
                  },
                  isInteger: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNumberField({
    required String label,
    required String initialValue,
    required String suffix,
    required ValueChanged<String> onChanged,
    bool isInteger = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppTheme.textMuted,
          ),
        ),
        const SizedBox(height: 4),
        TextFormField(
          initialValue: initialValue,
          keyboardType: isInteger
              ? TextInputType.number
              : const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(
              isInteger ? RegExp(r'[0-9]') : RegExp(r'[0-9.]'),
            ),
          ],
          onChanged: onChanged,
          style: GoogleFonts.manrope(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
          decoration: InputDecoration(
            suffixText: suffix,
            suffixStyle: GoogleFonts.manrope(
              fontSize: 11,
              color: AppTheme.textMuted,
            ),
            filled: true,
            fillColor: AppTheme.surfaceVariant,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppTheme.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppTheme.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppTheme.primary, width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10,
            ),
            isDense: true,
          ),
        ),
      ],
    );
  }
}
