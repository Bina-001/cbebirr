import 'package:cbebirrbybr7/constants.dart';
import 'package:cbebirrbybr7/screens/main_page.dart';
import 'package:cbebirrbybr7/state/app_state.dart';
import 'package:flutter/material.dart';

class LockPage extends StatefulWidget {
  const LockPage({super.key});

  @override
  State<LockPage> createState() => _LockPageState();
}

class _LockPageState extends State<LockPage> {
  String _entered = '';
  String? _error;

  void _press(String digit) {
    if (_entered.length >= 4) return;
    setState(() {
      _entered += digit;
      _error = null;
    });
    if (_entered.length == 4) _check();
  }

  void _back() {
    if (_entered.isEmpty) return;
    setState(() => _entered = _entered.substring(0, _entered.length - 1));
  }

  void _check() {
    if (AppState.instance.verifyPin(_entered)) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainPage()),
      );
    } else {
      setState(() {
        _entered = '';
        _error = 'Wrong PIN, try again';
      });
    }
  }

  Widget _key(String label, {VoidCallback? onTap, Widget? child}) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          width: 68,
          height: 68,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: onTap == null ? Colors.transparent : Colors.white24,
          ),
          child: child ??
              Text(label,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w500)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget row(List<String> digits) => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: digits.map((d) => _key(d, onTap: () => _press(d))).toList(),
        );

    return Scaffold(
      backgroundColor: kPurple,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset('images/cbebirr.png', height: 72),
                ),
                const SizedBox(height: 12),
                const Text('CBEBirr',
                    style: TextStyle(color: Colors.white, fontSize: 24)),
                const SizedBox(height: 24),
                const Text('Enter your PIN',
                    style: TextStyle(color: Colors.white, fontSize: 16)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    4,
                    (i) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        color: i < _entered.length
                            ? Colors.white
                            : Colors.transparent,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 28,
                  child: Center(
                    child: Text(_error ?? '',
                        style: const TextStyle(color: Colors.yellow)),
                  ),
                ),
                row(['1', '2', '3']),
                row(['4', '5', '6']),
                row(['7', '8', '9']),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _key('', onTap: null),
                    _key('0', onTap: () => _press('0')),
                    _key('',
                        onTap: _back,
                        child: const Icon(Icons.backspace_outlined,
                            color: Colors.white)),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('Demo PIN: 1234  •  v1.3',
                    style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
