import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class MapSearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final bool isOpen;
  final VoidCallback onToggle;
  final ValueChanged<String> onChanged;
  final int resultCount;

  const MapSearchBarWidget({
    super.key,
    required this.controller,
    required this.isOpen,
    required this.onToggle,
    required this.onChanged,
    required this.resultCount,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      height: 52,
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isOpen ? AppTheme.primary : AppTheme.borderColor,
          width: isOpen ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(77),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 14),
          Icon(
            isOpen ? Icons.search_rounded : Icons.bolt_rounded,
            color: isOpen ? AppTheme.primary : AppTheme.accent,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: isOpen
                  ? TextField(
                      key: const ValueKey('search_field'),
                      controller: controller,
                      onChanged: onChanged,
                      autofocus: true,
                      style: GoogleFonts.manrope(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textPrimary,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Ciudad, dirección, nombre...',
                        hintStyle: GoogleFonts.manrope(
                          fontSize: 14,
                          color: AppTheme.textMuted,
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        fillColor: Colors.transparent,
                        filled: false,
                        contentPadding: EdgeInsets.zero,
                        isDense: true,
                      ),
                    )
                  : GestureDetector(
                      key: const ValueKey('search_label'),
                      onTap: onToggle,
                      child: Text(
                        'Buscar estaciones...',
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.textMuted,
                        ),
                      ),
                    ),
            ),
          ),
          if (isOpen && controller.text.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppTheme.primary.withAlpha(38),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$resultCount',
                style: GoogleFonts.manrope(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primary,
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: onToggle,
              splashColor: AppTheme.primary.withAlpha(38),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Icon(
                  isOpen ? Icons.close_rounded : Icons.search_rounded,
                  color: AppTheme.textSecondary,
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
