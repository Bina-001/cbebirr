import 'package:cbebirrbybr7/state/app_state.dart';
import 'package:flutter/material.dart';

class HomePageAppBar extends StatelessWidget {
  const HomePageAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset('images/cbebirr.png', scale: 9),
                ),
              ),
              const SizedBox(width: 10),
              const Column(
                children: [
                  Text('CBEBirr',
                      style: TextStyle(color: Colors.white, fontSize: 17)),
                  Text('ባሉበት ሁሉ አለ',
                      style: TextStyle(color: Colors.yellow, fontSize: 10)),
                ],
              ),
            ],
          ),
          ListenableBuilder(
            listenable: AppState.instance,
            builder: (context, _) => TextButton(
              onPressed: AppState.instance.toggleLanguage,
              child: Text(
                AppState.instance.amharic ? 'አማ' : 'EN',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
