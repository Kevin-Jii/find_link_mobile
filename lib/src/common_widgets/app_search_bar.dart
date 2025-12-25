import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

/// A search bar widget with search input and clear functionality.
/// Used for searching friends and devices on map and list pages.
/// Requirements: 2.3, 3.4
class AppSearchBar extends StatefulWidget {
  const AppSearchBar({
    super.key,
    this.hintText = 'Search',
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.controller,
    this.leading,
    this.trailing,
    this.autofocus = false,
  });

  /// Placeholder text shown when the search field is empty
  final String hintText;

  /// Callback when the search text changes
  final ValueChanged<String>? onChanged;

  /// Callback when the user submits the search
  final ValueChanged<String>? onSubmitted;

  /// Callback when the clear button is pressed
  final VoidCallback? onClear;

  /// Optional text controller for external control
  final TextEditingController? controller;

  /// Optional leading widget (e.g., back button)
  final Widget? leading;

  /// Optional trailing widget (e.g., settings button)
  final Widget? trailing;

  /// Whether to autofocus the search field
  final bool autofocus;

  @override
  State<AppSearchBar> createState() => _AppSearchBarState();
}

class _AppSearchBarState extends State<AppSearchBar> {
  late TextEditingController _controller;
  bool _showClearButton = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(_onTextChanged);
    _showClearButton = _controller.text.isNotEmpty;
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    } else {
      _controller.removeListener(_onTextChanged);
    }
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = _controller.text.isNotEmpty;
    if (hasText != _showClearButton) {
      setState(() {
        _showClearButton = hasText;
      });
    }
    widget.onChanged?.call(_controller.text);
  }

  void _onClear() {
    _controller.clear();
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.buttonHeight,
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(AppSizes.p12),
      ),
      child: Row(
        children: [
          if (widget.leading != null) ...[
            widget.leading!,
          ] else ...[
            const SizedBox(width: AppSizes.p12),
            const Icon(
              Icons.search,
              color: AppColors.textHint,
              size: 20,
            ),
          ],
          const SizedBox(width: AppSizes.p8),
          Expanded(
            child: TextField(
              controller: _controller,
              autofocus: widget.autofocus,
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
              onSubmitted: widget.onSubmitted,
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
          if (widget.trailing != null) ...[
            widget.trailing!,
          ] else ...[
            const SizedBox(width: AppSizes.p8),
          ],
        ],
      ),
    );
  }
}
