import 'package:cbebirrbybr7/constants.dart';
import 'package:cbebirrbybr7/l10n/strings.dart';
import 'package:cbebirrbybr7/screens/receipt_page.dart';
import 'package:cbebirrbybr7/state/app_state.dart';
import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t('Transaction Details')),
        backgroundColor: kPurple,
        foregroundColor: Colors.white,
      ),
      body: ListenableBuilder(
        listenable: AppState.instance,
        builder: (context, _) {
          final list = AppState.instance.transactions;
          if (list.isEmpty) {
            return const Center(child: Text('No transactions yet'));
          }
          return ListView.separated(
            itemCount: list.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final tx = list[i];
              final pending = tx.status != 'Completed';
              final color = pending
                  ? Colors.grey
                  : tx.isDebit
                      ? Colors.red
                      : Colors.green;
              final sign = pending ? '' : (tx.isDebit ? '-' : '+');
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: color.withOpacity(0.12),
                  child: Icon(
                    tx.isDebit ? Icons.arrow_upward : Icons.arrow_downward,
                    color: color,
                  ),
                ),
                title: Text(tx.title),
                subtitle: Text(
                  '${tx.detail}\n${formatDate(tx.date)} • ${tx.status}',
                ),
                isThreeLine: true,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => ReceiptPage(tx: tx)),
                ),
                trailing: Text(
                  '$sign${formatMoney(tx.amount)}',
                  style: TextStyle(color: color, fontWeight: FontWeight.bold),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
