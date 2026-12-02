import 'dart:math';

import 'package:cbebirrbybr7/constants.dart';
import 'package:cbebirrbybr7/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LuckyDrawPage extends StatefulWidget {
  const LuckyDrawPage({super.key});

  @override
  State<LuckyDrawPage> createState() => _LuckyDrawPageState();
}

class _LuckyDrawPageState extends State<LuckyDrawPage> {
  static const int cost = 10;
  static const List<int> prizes = [0, 5, 10, 20, 50];
  final _rng = Random();
  String _result = 'Spend $cost points for a chance to win up to 50!';
  bool _spinning = false;

  Future<void> _spin() async {
    final state = AppState.instance;
    if (state.reward < cost || _spinning) return;
    setState(() {
      _spinning = true;
      _result = 'Spinning...';
    });
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    final win = prizes[_rng.nextInt(prizes.length)];
    state.addReward(win - cost, win == 0 ? 'Better luck next time' : 'Won $win points');
    setState(() {
      _spinning = false;
      _result = win == 0 ? 'No luck this time, try again!' : 'You won $win points! 🎉';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) {
        final points = AppState.instance.reward;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Play and Win'),
            backgroundColor: kPurple,
            foregroundColor: Colors.white,
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedRotation(
                    turns: _spinning ? 2 : 0,
                    duration: const Duration(milliseconds: 900),
                    child: const Icon(FontAwesomeIcons.gamepad,
                        size: 72, color: kPurple),
                  ),
                  const SizedBox(height: 20),
                  Text('Reward points: $points',
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Text(_result, textAlign: TextAlign.center),
                  const SizedBox(height: 24),
                  FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: kPurple),
                    onPressed: points >= cost && !_spinning ? _spin : null,
                    child: const Text('Spin  (-10 pts)'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
