import 'package:flutter/material.dart';
import '../../data/models/hymn_model.dart';
import '../screens/reader_screen.dart';

enum JumpNumberMode { fulfulde, frenchHL }

class NumericJumpModal extends StatefulWidget {
  final List<Hymn> hymns;

  const NumericJumpModal({super.key, required this.hymns});

  @override
  State<NumericJumpModal> createState() => _NumericJumpModalState();
}

class _NumericJumpModalState extends State<NumericJumpModal> {
  String _input = '';
  JumpNumberMode _mode = JumpNumberMode.fulfulde;

  int _findMatchingIndex() {
    if (_input.isEmpty) return -1;
    for (int i = 0; i < widget.hymns.length; i++) {
      final hymn = widget.hymns[i];
      if (_mode == JumpNumberMode.fulfulde) {
        if (hymn.number == _input) return i;
      } else {
        if (hymn.frenchEquivalent?.toString() == _input) return i;
      }
    }
    return -1;
  }

  void _onDigitPressed(String digit) {
    if (_input.length >= 4) return;
    if (_input.isEmpty && digit == '0') return;
    setState(() {
      _input += digit;
    });
  }

  void _onBackspace() {
    if (_input.isEmpty) return;
    setState(() {
      _input = _input.substring(0, _input.length - 1);
    });
  }

  void _onSubmit() {
    final index = _findMatchingIndex();
    if (index == -1) return;

    Navigator.of(context).pop();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ReaderScreen(hymns: widget.hymns, initialIndex: index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final matchingIndex = _findMatchingIndex();
    final matchingHymn = matchingIndex != -1
        ? widget.hymns[matchingIndex]
        : null;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SegmentedButton<JumpNumberMode>(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return colorScheme.primary;
                  }
                  return null;
                }),
                foregroundColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return Colors.white;
                  }
                  return colorScheme.onSurface;
                }),
              ),
              segments: const [
                ButtonSegment(
                  value: JumpNumberMode.fulfulde,
                  label: Text('N° Fulfuldé'),
                ),
                ButtonSegment(
                  value: JumpNumberMode.frenchHL,
                  label: Text('N° H&L Français'),
                ),
              ],
              selected: {_mode},
              onSelectionChanged: (selection) {
                setState(() {
                  _mode = selection.first;
                });
              },
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.7,
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Text(
                    _input.isEmpty ? '#---' : '#$_input',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _previewLabel(matchingHymn),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: matchingHymn != null
                          ? FontWeight.w600
                          : FontWeight.normal,
                      color: _input.isEmpty
                          ? colorScheme.onSurfaceVariant
                          : (matchingHymn != null
                                ? colorScheme.primary
                                : colorScheme.error),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildKeypadRow(['1', '2', '3'], colorScheme),
            const SizedBox(height: 10),
            _buildKeypadRow(['4', '5', '6'], colorScheme),
            const SizedBox(height: 10),
            _buildKeypadRow(['7', '8', '9'], colorScheme),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 52,
                    child: OutlinedButton(
                      onPressed: _input.isNotEmpty ? _onBackspace : null,
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Icon(Icons.backspace_outlined),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(child: _buildDigitButton('0', colorScheme)),
                const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 52,
                    child: FilledButton(
                      onPressed: matchingHymn != null ? _onSubmit : null,
                      style: FilledButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Ouvrir',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _previewLabel(Hymn? matchingHymn) {
    if (_input.isEmpty) {
      return 'Saisissez le numéro du cantique';
    }
    if (matchingHymn != null) {
      return '#${matchingHymn.number} — ${matchingHymn.title}';
    }
    return 'Aucun cantique trouvé pour le numéro $_input';
  }

  Widget _buildKeypadRow(List<String> digits, ColorScheme colorScheme) {
    return Row(
      children: [
        Expanded(child: _buildDigitButton(digits[0], colorScheme)),
        const SizedBox(width: 10),
        Expanded(child: _buildDigitButton(digits[1], colorScheme)),
        const SizedBox(width: 10),
        Expanded(child: _buildDigitButton(digits[2], colorScheme)),
      ],
    );
  }

  Widget _buildDigitButton(String digit, ColorScheme colorScheme) {
    return SizedBox(
      height: 52,
      child: FilledButton.tonal(
        onPressed: () => _onDigitPressed(digit),
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          digit,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: colorScheme.onSecondaryContainer,
          ),
        ),
      ),
    );
  }
}
