import 'package:cbebirrbybr7/constants.dart';
import 'package:cbebirrbybr7/state/app_state.dart';
import 'package:cbebirrbybr7/widgets/card_content.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CbeCard extends StatelessWidget {
  const CbeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height =
        (MediaQuery.of(context).size.height * 0.25).clamp(190.0, 240.0);
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) {
        final tint = AppState.cardTints[AppState.instance.cardTint];
        return Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 11, right: 11, top: 10),
              child: Container(
                width: double.infinity,
                height: height,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(15)),
                  image: DecorationImage(
                    image: const AssetImage('images/card.jpg'),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                        tint.withOpacity(0.4), BlendMode.darken),
                  ),
                ),
                // ignore: prefer_const_constructors
                child: CardContent(),
              ),
            ),
            Positioned(
              right: 0,
              child: GestureDetector(
                onTap: AppState.instance.nextCardTint,
                child: const CircleAvatar(
                  radius: 18,
                  backgroundColor: kPurple,
                  child: Icon(FontAwesomeIcons.paintbrush,
                      color: Colors.white, size: 18),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
