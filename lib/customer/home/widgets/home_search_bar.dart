import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../../core/theme/app_theme.dart';
import 'filter_sheet.dart';

/// Provides product text search, voice input, and access to product filters.
class HomeSearchBar extends StatefulWidget {
  const HomeSearchBar({
    super.key,
    required this.onChanged,
    this.initialQuery = '',
  });

  final ValueChanged<String> onChanged;
  final String initialQuery;

  @override
  State<HomeSearchBar> createState() => _HomeSearchBarState();
}

class _HomeSearchBarState extends State<HomeSearchBar> {
  final TextEditingController _controller = TextEditingController();
  final SpeechToText _speech = SpeechToText();
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _controller.text = widget.initialQuery;
  }

  @override
  void didUpdateWidget(covariant HomeSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialQuery != widget.initialQuery &&
        _controller.text != widget.initialQuery) {
      _controller.value = TextEditingValue(
        text: widget.initialQuery,
        selection: TextSelection.collapsed(offset: widget.initialQuery.length),
      );
    }
  }

  @override
  void dispose() {
    unawaited(_speech.cancel());
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.searchField,
          borderRadius: BorderRadius.circular(18),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            Icon(Icons.search, color: theme.colorScheme.onSurfaceVariant),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _controller,
                onChanged: widget.onChanged,
                textInputAction: TextInputAction.search,
                decoration: const InputDecoration(
                  hintText: 'Search fresh milk, mangoes, bread',
                  filled: false,
                  isDense: true,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            _SearchAction(
              tooltip: _isListening ? 'Stop voice search' : 'Voice search',
              onPressed: _toggleListening,
              icon: _isListening ? Icons.mic : Icons.mic_none,
              color: _isListening
                  ? AppColors.micListening
                  : theme.colorScheme.onSurfaceVariant,
            ),
            const VerticalDivider(
              width: 1,
              thickness: 1,
              indent: 14,
              endIndent: 14,
              color: AppColors.searchDivider,
            ),
            _SearchAction(
              tooltip: 'Open filters',
              onPressed: () => FilterSheet.show(context),
              icon: Icons.tune,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _toggleListening() async {
    try {
      if (_speech.isListening) {
        await _speech.stop();
        return;
      }

      final available = await _speech.initialize(
        onStatus: _onSpeechStatus,
        onError: (_) => _showSpeechUnavailable(),
      );
      if (!mounted) return;
      if (!available) {
        _showSpeechUnavailable();
        return;
      }

      await _speech.listen(
        onResult: (result) => _updateSearch(result.recognizedWords),
      );
      if (mounted && _isListening != _speech.isListening) {
        setState(() => _isListening = _speech.isListening);
      }
    } on PlatformException {
      _showSpeechUnavailable();
    } on MissingPluginException {
      _showSpeechUnavailable();
    }
  }

  void _onSpeechStatus(String status) {
    if (!mounted) return;
    final listening = status == 'listening';
    if (_isListening != listening) {
      setState(() => _isListening = listening);
    }
  }

  void _updateSearch(String recognizedWords) {
    if (!mounted) return;
    _controller.value = TextEditingValue(
      text: recognizedWords,
      selection: TextSelection.collapsed(offset: recognizedWords.length),
    );
    widget.onChanged(recognizedWords);
  }

  void _showSpeechUnavailable() {
    if (!mounted) return;
    setState(() => _isListening = false);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text(
            'Voice search is unavailable. Check speech services and microphone permission.',
          ),
        ),
      );
  }
}

/// Compact icon button used within the search field.
class _SearchAction extends StatelessWidget {
  const _SearchAction({
    required this.tooltip,
    required this.onPressed,
    required this.icon,
    required this.color,
  });

  final String tooltip;
  final VoidCallback onPressed;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      visualDensity: VisualDensity.compact,
      constraints: const BoxConstraints.tightFor(width: 38, height: 40),
      padding: EdgeInsets.zero,
      icon: Icon(icon, size: 20, color: color),
    );
  }
}
