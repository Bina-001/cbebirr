import 'package:carousel_slider/carousel_slider.dart';
import 'package:cbebirrbybr7/constants.dart';
import 'package:cbebirrbybr7/l10n/strings.dart';
import 'package:cbebirrbybr7/screens/history_page.dart';
import 'package:cbebirrbybr7/state/app_state.dart';
import 'package:cbebirrbybr7/widgets/cbe_card.dart';
import 'package:cbebirrbybr7/widgets/grid_contnet.dart';
import 'package:cbebirrbybr7/widgets/home_app_bar.dart';
import 'package:cbebirrbybr7/widgets/image_slider_indicator.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final List<String> carouselImages = const [
    'images/banner_1.jpg',
    'images/banner_2.jpg',
    'images/banner_3.jpg',
  ];

  void _showQr() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('My QR code',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const Icon(FontAwesomeIcons.qrcode, size: 140, color: kPurple),
            const SizedBox(height: 8),
            const Text('+2519101010**'),
            const SizedBox(height: 16),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: kPurple),
              onPressed: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text('Camera scanning is not included in this demo'),
                ));
              },
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text('Scan to pay'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) => Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    kPurple,
                    Color.fromRGBO(143, 39, 143, 0.3),
                    Colors.white54,
                    Colors.white,
                  ],
                ),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  const HomePageAppBar(),
                  const CbeCard(),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            topRight: Radius.circular(30),
                          ),
                        ),
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(15, 24, 15, 80),
                            child: Column(
                              children: [
                                SmallHeader(label: t('QUICK ACCESS')),
                                SmallHeader(
                                  label: t('Transaction Details'),
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  doesItHaveIcon: true,
                                  onTap: () => Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => const HistoryPage(),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                // ignore: prefer_const_constructors
                                GridContent(),
                                const SizedBox(height: 24),
                                CarouselSlider(
                                  options: CarouselOptions(
                                    aspectRatio: 39 / 9,
                                    autoPlay: true,
                                    onPageChanged: (index, reason) {
                                      setState(() => _currentIndex = index);
                                    },
                                  ),
                                  items: carouselImages.map((image) {
                                    return Container(
                                      width: double.infinity,
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 10.0),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.asset(image,
                                            fit: BoxFit.cover,
                                            width: double.infinity),
                                      ),
                                    );
                                  }).toList(),
                                ),
                                const SizedBox(height: 4),
                                ImageSliderIndicator(
                                  carouselImages: carouselImages,
                                  currentIndex: _currentIndex,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: kPurple,
          onPressed: _showQr,
          child: const Icon(FontAwesomeIcons.qrcode, color: Colors.white),
        ),
      ),
    );
  }
}

class SmallHeader extends StatelessWidget {
  final String label;
  final MainAxisAlignment mainAxisAlignment;
  final bool doesItHaveIcon;
  final VoidCallback? onTap;

  const SmallHeader({
    super.key,
    required this.label,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.doesItHaveIcon = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: mainAxisAlignment,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.purple,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (doesItHaveIcon)
            const Icon(Icons.arrow_right, color: Colors.purple),
        ],
      ),
    );
  }
}
