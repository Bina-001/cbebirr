import 'package:cbebirrbybr7/constants.dart';
import 'package:cbebirrbybr7/l10n/strings.dart';
import 'package:cbebirrbybr7/models/action_spec.dart';
import 'package:cbebirrbybr7/screens/transaction_page.dart';
import 'package:cbebirrbybr7/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

AppBar _bar(String title) => AppBar(
      title: Text(title),
      automaticallyImplyLeading: false,
      backgroundColor: kPurple,
      foregroundColor: Colors.white,
    );

class CardsPage extends StatelessWidget {
  const CardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) {
        final s = AppState.instance;
        return Scaffold(
          appBar: _bar(t('Cards')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Opacity(
                opacity: s.cardFrozen ? 0.5 : 1,
                child: Container(
                  height: 190,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      colors: [kPurple, AppState.cardTints[s.cardTint]],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('CBEBirr Virtual Card',
                          style: TextStyle(color: Colors.yellow)),
                      const Text('**** **** **** 4821',
                          style: TextStyle(
                              color: Colors.white, fontSize: 20, letterSpacing: 2)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('BIRUK',
                              style: TextStyle(color: Colors.white)),
                          Text(s.cardFrozen ? 'FROZEN' : 'ACTIVE',
                              style: const TextStyle(color: Colors.white)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                title: const Text('Freeze card'),
                value: s.cardFrozen,
                activeColor: kPurple,
                onChanged: s.setCardFrozen,
              ),
              ListTile(
                leading: const Icon(Icons.palette, color: kPurple),
                title: const Text('Change card color'),
                onTap: s.nextCardTint,
              ),
            ],
          ),
        );
      },
    );
  }
}

class BanksPage extends StatelessWidget {
  const BanksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) => Scaffold(
        appBar: _bar(t('Banks')),
        body: ListView.separated(
          itemCount: kBanks.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, i) => ListTile(
            leading:
                const Icon(FontAwesomeIcons.buildingColumns, color: kPurple),
            title: Text(kBanks[i]),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => openAction(context, transferSpec, bank: kBanks[i]),
          ),
        ),
      ),
    );
  }
}

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) => Scaffold(
        appBar: _bar(t('Services')),
        body: GridView.count(
          padding: const EdgeInsets.all(16),
          crossAxisCount: 3,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          children: billServices
              .map((s) => Material(
                    color: Colors.white,
                    elevation: 2,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => openAction(context, s),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(s.icon, color: kPurple, size: 28),
                          const SizedBox(height: 8),
                          Text(t(s.label),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ))
              .toList(),
        ),
      ),
    );
  }
}

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  Future<void> _changePin(BuildContext context) async {
    final cur = TextEditingController();
    final next = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Change PIN'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: cur,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 4,
              decoration: const InputDecoration(labelText: 'Current PIN'),
            ),
            TextField(
              controller: next,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 4,
              decoration: const InputDecoration(labelText: 'New PIN (4 digits)'),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(t('Cancel'))),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(t('Confirm'))),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final good = next.text.length == 4 &&
        AppState.instance.changePin(cur.text, next.text);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(good ? 'PIN changed' : 'Could not change PIN'),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) {
        final s = AppState.instance;
        return Scaffold(
          appBar: _bar(t('More')),
          body: ListView(
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.language, color: kPurple),
                title: Text('${t('Language')}: ${s.amharic ? 'አማርኛ' : 'English'}'),
                value: s.amharic,
                activeColor: kPurple,
                onChanged: s.setAmharic,
              ),
              SwitchListTile(
                secondary: const Icon(Icons.visibility_off, color: kPurple),
                title: const Text('Hide balance'),
                value: s.hideBalance,
                activeColor: kPurple,
                onChanged: (_) => s.toggleHide(),
              ),
              ListTile(
                leading: const Icon(Icons.lock, color: kPurple),
                title: const Text('Change PIN'),
                onTap: () => _changePin(context),
              ),
              ListTile(
                leading: const Icon(Icons.restart_alt, color: kPurple),
                title: const Text('Reset demo data'),
                onTap: () {
                  s.resetDemo();
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Demo data reset')));
                },
              ),
              ListTile(
                leading: const Icon(Icons.info_outline, color: kPurple),
                title: const Text('About'),
                onTap: () => showAboutDialog(
                  context: context,
                  applicationName: 'CBEBirr clone by Biruk',
                  applicationVersion: '1.0.0',
                  children: const [
                    Text('A demo clone. Not affiliated with CBE or CBEBirr. '
                        'All balances and transactions are simulated.'),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
