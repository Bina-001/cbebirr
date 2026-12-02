import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:cbebirrbybr7/l10n/strings.dart';
import 'package:cbebirrbybr7/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CardContent extends StatelessWidget {
  const CardContent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image(
                image: AssetImage('images/cbe.png'),
                width: 50,
              ),
              Text(
                'የኢትዮጵያ ንግድ ባንክ\nCommercial Bank of Ethiopia',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.yellow,
                  fontSize: 12,
                ),
              ),
              SizedBox(
                width: 50,
              )
            ],
          ),
          Column(
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Icon(
                        FontAwesomeIcons.phoneVolume,
                        size: 10,
                        color: Colors.yellow,
                      ),
                      Text(
                        '  +2519101010**',
                        style: TextStyle(
                          color: Colors.yellow,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              AnimatedTextKit(
                key: ValueKey(AppState.instance.amharic),
                isRepeatingAnimation: true,
                animatedTexts: [
                  TypewriterAnimatedText(
                    t('Welcome back'),
                    textStyle: const TextStyle(
                      color: Colors.yellow,
                      fontSize: 13,
                    ),
                    speed: const Duration(milliseconds: 20),
                  ),
                  TypewriterAnimatedText(
                    'Biruk !',
                    textStyle: const TextStyle(
                      color: Colors.yellow,
                      fontSize: 13,
                    ),
                    speed: const Duration(milliseconds: 20),
                  ),
                ],
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Balance(
                label: t('Balance'),
                alignment: CrossAxisAlignment.start,
                isMoney: true,
              ),
              Balance(
                label: t('Reward'),
                alignment: CrossAxisAlignment.end,
                isMoney: false,
              ),
            ],
          )
        ],
      ),
    );
  }
}

class Balance extends StatelessWidget {
  final String label;
  final CrossAxisAlignment alignment;
  final bool isMoney;
  const Balance({
    super.key,
    required this.label,
    required this.alignment,
    required this.isMoney,
  });

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(color: Colors.white, fontSize: 13);
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) {
        final s = AppState.instance;
        final value = s.hideBalance
            ? '******'
            : (isMoney ? formatMoney(s.balance) : '${s.reward}');
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: alignment,
            children: [
              Text(label, style: style),
              const SizedBox(height: 7),
              Row(
                children: [
                  Text(isMoney ? 'ETB ' : 'Pts ', style: style),
                  Text('$value ', style: style),
                  GestureDetector(
                    onTap: s.toggleHide,
                    child: Icon(
                      s.hideBalance
                          ? FontAwesomeIcons.eyeSlash
                          : FontAwesomeIcons.eye,
                      color: Colors.white,
                      size: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
