import 'package:cbebirrbybr7/constants.dart';
import 'package:cbebirrbybr7/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ReceiptPage extends StatelessWidget {
  final AppTransaction tx;
  const ReceiptPage({super.key, required this.tx});

  String get _qrData =>
      'DEMO|${tx.ref}|${tx.amount.toStringAsFixed(2)}|${tx.title}';

  String get _headline =>
      tx.status == 'Completed' ? 'Success' : tx.status;

  String get _plainText {
    final amt = 'ETB ${formatMoney(tx.amount)}';
    final verb = tx.status == 'Scheduled'
        ? 'has been scheduled from'
        : tx.isDebit
            ? 'has been debited from'
            : 'has been requested for';
    return '[DEMO - not a real transaction]\n'
        '$amt $verb $kDemoUser for ${tx.detail} on ${formatDate(tx.date)} '
        'with reference: ${tx.ref} via CBEBirr demo app (${tx.title}).';
  }

  @override
  Widget build(BuildContext context) {
    const bold = TextStyle(fontWeight: FontWeight.bold);
    final verb = tx.status == 'Scheduled'
        ? ' has been scheduled from '
        : tx.isDebit
            ? ' has been debited from '
            : ' has been requested for ';

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: kPurple,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Colors.white24,
                          child: Icon(Icons.verified_user_outlined,
                              color: Colors.white),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Thank you',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w600)),
                            Text(_headline,
                                style: const TextStyle(color: Colors.white70)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.check, color: kPurple, size: 40),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(18),
                ),
                child:
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text('Transaction Summary',
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 16)),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.red),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text('DEMO',
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Text.rich(
                            TextSpan(
                              style: const TextStyle(fontSize: 16, height: 1.4),
                              children: [
                                const TextSpan(text: 'ETB '),
                                TextSpan(
                                    text: formatMoney(tx.amount), style: bold),
                                TextSpan(text: verb),
                                const TextSpan(text: kDemoUser, style: bold),
                                const TextSpan(text: ' for '),
                                TextSpan(text: tx.detail, style: bold),
                                const TextSpan(text: ' on '),
                                TextSpan(
                                    text: formatDate(tx.date), style: bold),
                                const TextSpan(text: ' with reference: '),
                                TextSpan(text: tx.ref, style: bold),
                                const TextSpan(text: ' via CBEBirr demo app\'s '),
                                TextSpan(text: tx.title, style: bold),
                                const TextSpan(text: '.'),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          Center(
                            child: Container(
                              color: Colors.white,
                              padding: const EdgeInsets.all(8),
                              child: QrImageView(
                                data: _qrData,
                                version: QrVersions.auto,
                                size: 190,
                                backgroundColor: Colors.white,
                                errorCorrectionLevel: QrErrorCorrectLevel.H,
                                embeddedImage:
                                    const AssetImage('images/cbebirr.png'),
                                embeddedImageStyle: const QrEmbeddedImageStyle(
                                    size: Size(42, 42)),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset('images/cbebirr.png',
                                    height: 48),
                              ),
                              const SizedBox(width: 14),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('CBEBirr demo app',
                                        style: TextStyle(
                                            fontSize: 17, color: Colors.black54)),
                                    Text('Demo receipt - no real money moved',
                                        style: TextStyle(
                                            fontSize: 12, color: Colors.grey)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _Action(
                    icon: Icons.copy,
                    label: 'Copy details',
                    onTap: () async {
                      await Clipboard.setData(ClipboardData(text: _plainText));
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Details copied')),
                        );
                      }
                    },
                  ),
                  _Action(
                    icon: Icons.check_circle_outline,
                    label: 'Done',
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Action extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _Action({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: kPurple),
            const SizedBox(height: 4),
            Text(label),
          ],
        ),
      ),
    );
  }
}
