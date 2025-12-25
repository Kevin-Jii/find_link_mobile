import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/app_sizes.dart';

/// Search bar for the map screen with settings button
/// Requirements: 2.3, 2.4
class MapSearchBar extends StatefulWidget {
  const MapSearchBar({
    super.key,
    this.onSearch,
    this.onSettingsTap,
    this.hintText = 'Search friends or devices',
  });

  /// Callback when search text changes
  final ValueChanged<String>? onSearch;

  /// Callback when settings button is tapped
  final VoidCallback? onSettingsTap;

  /// Placeholder text for the search field
  final String hintText;

  @override
  State<MapSearchBar> createState() => _MapSearchBarState();
}

class _MapSearchBarState extends State<MapSearchBar> {
  final _controller = TextEditingController();
  bool _showClearButton = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = _controller.text.isNotEmpty;
    if (hasText != _showClearButton) {
      setState(() {
        _showClearButton = hasText;
      });
    }
    widget.onSearch?.call(_controller.text);
  }

  void _onClear() {
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.buttonHeight,
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(AppSizes.p24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: AppSizes.p16),
          const Icon(
            Icons.search,
            color: AppColors.textHint,
            size: 20,
          ),
          const SizedBox(width: AppSizes.p12),
          Expanded(
            child: TextField(
              controller: _controller,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: const TextStyle(
                  color: AppColors.textHint,
                  fontSize: 16,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.zero,
                isDense: true,
              ),
            ),
          ),
          if (_showClearButton) ...[
            GestureDetector(
              onTap: _onClear,
              child: const Padding(
                padding: EdgeInsets.all(AppSizes.p8),
                child: Icon(
                  Icons.close,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
              ),
            ),
          ],
          Container(
            width: 1,
            height: 24,
            color: AppColors.divider,
          ),
          GestureDetector(
            onTap: widget.onSettingsTap,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.p12),
              child: Icon(
                Icons.settings_outlined,
                color: AppColors.textSecondary,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
