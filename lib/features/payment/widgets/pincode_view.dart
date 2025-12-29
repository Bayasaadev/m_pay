import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PincodeView extends StatefulWidget {
  final String amount;
  final VoidCallback onComplete;
  final VoidCallback? onError;

  const PincodeView({
    super.key,
    required this.amount,
    required this.onComplete,
    this.onError,
  });

  @override
  State<PincodeView> createState() => _PincodeViewState();
}

class _PincodeViewState extends State<PincodeView> {
  String _pin = '';

  void _append(String d) {
    if (_pin.length >= 4) return;
    setState(() => _pin = '$_pin$d');
    if (_pin.length == 4) _submit();
  }

  void _backspace() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  void _clear() {
    if (_pin.isEmpty) return;
    setState(() => _pin = '');
  }

  Future<void> _submit() async {
    // Validate PIN - only accept "5555" for demo
    if (_pin == '5555') {
      // close sheet then call onComplete to navigate
      Navigator.of(context).pop();
      // small delay so sheet pop animation can start
      await Future.delayed(const Duration(milliseconds: 100));
      widget.onComplete();
    } else {
      // ❌ Wrong PIN - call onError callback if provided
      if (widget.onError != null) {
        Navigator.of(context).pop();
        await Future.delayed(const Duration(milliseconds: 100));
        widget.onError!();
      } else {
        // Fallback: show error and clear PIN
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Буруу пин код')),
          );
        }
        // Clear PIN after wrong attempt
        setState(() => _pin = '');
      }
    }
  }

  Widget _key(String label, {Widget? child, VoidCallback? onTap}) {
    final theme = Theme.of(context);
    final content =
        child ??
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.primary,
          ),
        );

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: theme.colorScheme.primary,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: content,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final emptyColor = Colors.grey.shade600;
    final filledColor = Colors.white;

    return SafeArea(
      child: Container(
        height: 480,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Пин код оруулна уу',
              style: GoogleFonts.notoSans(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.secondary,
              ),
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (i) {
                final filled = i < _pin.length;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: filled ? filledColor : emptyColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        _key('1', onTap: () => _append('1')),
                        _key('2', onTap: () => _append('2')),
                        _key('3', onTap: () => _append('3')),
                      ],
                    ),
                    Row(
                      children: [
                        _key('4', onTap: () => _append('4')),
                        _key('5', onTap: () => _append('5')),
                        _key('6', onTap: () => _append('6')),
                      ],
                    ),
                    Row(
                      children: [
                        _key('7', onTap: () => _append('7')),
                        _key('8', onTap: () => _append('8')),
                        _key('9', onTap: () => _append('9')),
                      ],
                    ),
                    Row(
                      children: [
                        _key('C', onTap: _clear),
                        _key('0', onTap: () => _append('0')),
                        _key(
                          'bs',
                          child: Icon(
                            Icons.backspace,
                            color: theme.colorScheme.primary,
                            size: 28,
                          ),
                          onTap: _backspace,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}
