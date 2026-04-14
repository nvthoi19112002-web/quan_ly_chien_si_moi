import 'dart:async';

import 'package:flutter/material.dart';
import 'package:quan_ly_chien_si_moi/core/services/suggestions_service.dart';

/// QuickAutofillTextField — a reusable text field that shows suggestions
/// based on previous entries saved under a suggestionKey.
///
/// Usage: provide a suggestionKey (e.g. 'ho_ten', 'address') and the widget
/// will persist new values automatically when they are submitted (onSaved or when focus lost).
class QuickAutofillTextField extends StatefulWidget {
  final String suggestionKey;
  final TextEditingController? controller;
  final String? labelText;
  final InputDecoration? decoration;
  final FormFieldValidator<String>? validator;
  final TextInputType keyboardType;
  final void Function(String)? onFieldSubmitted;
  final void Function(String)? onSaved;

  const QuickAutofillTextField({
    required this.suggestionKey,
    this.controller,
    this.labelText,
    this.decoration,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.onFieldSubmitted,
    this.onSaved,
    super.key,
  });

  @override
  State<QuickAutofillTextField> createState() => _QuickAutofillTextFieldState();
}

class _QuickAutofillTextFieldState extends State<QuickAutofillTextField> {
  final LayerLink _layerLink = LayerLink();
  final GlobalKey _fieldKey = GlobalKey();
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  OverlayEntry? _overlayEntry;
  OverlayEntry? _barrierEntry;
  bool _debug = false;
  bool _suppressShow = false; // prevents immediate re-show after selection
  SuggestionsService? _service;
  List<String> _suggestions = [];
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode = FocusNode();
    _initService();

    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        // If we've just selected a suggestion, suppress re-show for a
        // short time (handled by _suppressShow) — otherwise update normally.
        if (!_suppressShow) {
          _updateSuggestions(_controller.text);
          _showOverlay();
        }
      } else {
        _storeCurrent();
        _removeOverlay();
      }
    });

    _controller.addListener(() { _onTextChanged(_controller.text); });
  }

  Future<void> _initService() async {
    _service = await SuggestionsService.init();
    if (mounted && _focusNode.hasFocus) _updateSuggestions(_controller.text);
  }

  void _onTextChanged(String text) {
    if (_suppressShow) return; // ignore text changes immediately after selection
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 150), () {
      if (_focusNode.hasFocus) _updateSuggestions(text);
    });
    if (_overlayEntry == null && _focusNode.hasFocus) _showOverlay();
  }

  void _updateSuggestions(String query) {
    if (_service == null) return;
    setState(() {
      _suggestions = _service!.getSuggestions(widget.suggestionKey, query);
    });
    _overlayEntry?.markNeedsBuild();
  }

  void _storeCurrent() {
    final v = _controller.text.trim();
    if (v.isEmpty || _service == null) return;
    _service!.addSuggestion(widget.suggestionKey, v);
  }

  void _showOverlay() {
    if (_overlayEntry != null) return;
    // Use the nearest Overlay (same overlay tree as the field) so
    // CompositedTransformFollower's coordinates align correctly with the target.
    final overlay = Overlay.of(context);

    // Try to compute field size/offset for accurate overlay positioning
    Size fieldSize = Size.zero;
    Offset fieldOffset = Offset.zero;
    try {
      final renderBox = _fieldKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox != null && renderBox.hasSize) {
        fieldSize = renderBox.size;
        // Use global offset so absolute-position overlay appears exactly
        // where the field is on screen (works well when follower doesn't
        // behave as expected due to complex overlay trees).
        fieldOffset = renderBox.localToGlobal(Offset.zero);
      }
    } catch (_) {
      // ignore, fallback to defaults
    }
    // Create the overlay entry using a CompositedTransformFollower so it sits
    // right below the field and matches width.
    // Insert a transparent barrier so the overlay is above all other UI and
    // taps outside suggestions close it. The suggestion overlay will be
    // inserted on top of the barrier so it receives taps normally.
    final barrierEntry = OverlayEntry(builder: (_) {
      return Positioned.fill(
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => _removeOverlay(),
          child: const SizedBox.shrink(),
        ),
      );
    });

    overlay.insert(barrierEntry);

    // If we have a measured field position, place the overlay at that
    // exact screen coordinates. This avoids overlay alignment issues in
    // complex layouts where CompositedTransformFollower may not land
    // exactly where expected.
    _overlayEntry = OverlayEntry(builder: (context) {
      // If fieldSize / fieldOffset are 0, fall back to the follower
      if (fieldSize.width == 0 && fieldSize.height == 0) {
        return Positioned.fill(
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: null,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                followerAnchor: Alignment.topLeft,
                targetAnchor: Alignment.topLeft,
                offset: Offset(0, 48),
                child: _buildSuggestionCard(),
              ),
            ),
          ),
        );
      }

      return Positioned(
        left: fieldOffset.dx,
        top: fieldOffset.dy + fieldSize.height + 6,
        width: fieldSize.width == 0 ? null : fieldSize.width,
        child: _buildSuggestionCard(),
      );
    });

    overlay.insert(_overlayEntry!);
    // keep a reference so we can remove the barrier together with the overlay
    _barrierEntry = barrierEntry;
  }

  Widget _buildSuggestionCard() {
    if (!_focusNode.hasFocus) return const SizedBox.shrink();
    if (_suggestions.isEmpty) return const SizedBox.shrink();

    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(8.0),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 220),
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          shrinkWrap: true,
          itemCount: _suggestions.length,
          separatorBuilder: (_, __) => const Divider(height: 0),
          itemBuilder: (context, index) {
            final value = _suggestions[index];
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: (_) {
                // Set the text immediately on pointer down to avoid other
                // widgets stealing the event or focus when the overlay is
                // removed. Request focus so the correct field receives input.
                if (!_focusNode.hasFocus) _focusNode.requestFocus();
                _suppressShow = true; // avoid re-opening overlay while handling tap
                _controller.text = value;
                _controller.selection = TextSelection.collapsed(offset: value.length);
                _service?.addSuggestion(widget.suggestionKey, value);
                if (_debug) debugPrint('QuickAutofill: suggestion selected => $value');
                // Remove overlay immediately so it disappears right when user
                // taps the suggestion (previous behavior delayed removal).
                _removeOverlay();
                // allow suggestions again after short delay so typing works
                Future.delayed(const Duration(milliseconds: 120), () {
                  _suppressShow = false;
                });
              },
              onTap: () {},
              child: ListTile(title: Text(value)),
            );
          },
        ),
      ),
    );
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _barrierEntry?.remove();
    _barrierEntry = null;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _storeCurrent();
    _removeOverlay();
    _focusNode.dispose();
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final decoration = (widget.decoration ?? InputDecoration()).copyWith(labelText: widget.labelText);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CompositedTransformTarget(
          link: _layerLink,
          child: Container(
            key: _fieldKey,
            child: TextFormField(
              controller: _controller,
              focusNode: _focusNode,
              decoration: decoration,
              validator: widget.validator,
              keyboardType: widget.keyboardType,
              onFieldSubmitted: (v) {
                widget.onFieldSubmitted?.call(v);
                widget.onSaved?.call(v);
                _service?.addSuggestion(widget.suggestionKey, v);
                _focusNode.unfocus();
              },
              onSaved: (v) {
                if (v != null && v.isNotEmpty) _service?.addSuggestion(widget.suggestionKey, v);
                widget.onSaved?.call(v ?? '');
              },
            ),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
