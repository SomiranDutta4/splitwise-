import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DetailsGroup extends StatefulWidget {
  final Map<dynamic, dynamic>? group;
  final double owes;

  const DetailsGroup({super.key, required this.group, required this.owes});

  @override
  State<DetailsGroup> createState() => _DetailsGroupState();
}

class _DetailsGroupState extends State<DetailsGroup> {
  @override
  Widget build(BuildContext context) {
    final group = widget.group;
    final theme = Theme.of(context).colorScheme;

    if (group == null) {
      return const Scaffold(body: Center(child: Text("No group data")));
    }

    final members = group['members'] as List<dynamic>? ?? [];
    final transactions = group['transactions'] as List<dynamic>? ?? [];

    return Scaffold(
      appBar: AppBar(title: Text(group['name'] ?? 'Group Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Members Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Members",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: widget.owes < 0
                            ? 'You owe a total of '
                            : 'You get a total of ',
                        style: TextStyle(fontSize: 15),
                      ),
                      TextSpan(
                        text: widget.owes.toString(),
                        style: TextStyle(
                          color: widget.owes < 0 ? Colors.red : Colors.white,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...members.map((member) {
              final user = member['user'] ?? {};
              final double balance = (member['getsMoney'] ?? 0).toDouble();
              final bool iOwe = balance < 0;

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(user['profilePic'] ?? ''),
                  ),
                  title: Text(
                    user['name'] ?? '',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: theme.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    user['email'] ?? '',
                    style: TextStyle(color: theme.onSurface),
                  ),
                  trailing: Text(
                    (iOwe ? '-' : '+') +
                        "\$${balance.abs().toStringAsFixed(2)}",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: iOwe ? Colors.red : Colors.greenAccent,
                      fontSize: 16,
                    ),
                  ),
                ),
              );
            }),

            const SizedBox(height: 16),
            // 🔹 Transactions Section
            const Text(
              "Transactions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...transactions.map((txn) {
              final paidBy = txn['paidBy'] ?? {};
              final date = DateTime.tryParse(txn['date'] ?? '');
              final formattedDate = date != null
                  ? DateFormat('dd MMM yyyy, hh:mm a').format(date)
                  : '';

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ExpansionTile(
                  leading: CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(paidBy['profilePic'] ?? ''),
                  ),
                  title: Text(
                    txn['description'] ?? '',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: theme.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    "Paid by ${paidBy['name'] ?? ''} • \$${txn['amount']}",
                    style: TextStyle(color: theme.onSurface),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Split Details:",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: theme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          ...List.generate((txn['split'] as List).length, (
                            index,
                          ) {
                            final split = txn['split'][index];
                            final userObj = split['user'] ?? {};
                            final double amount = (split['amount'] ?? 0)
                                .toDouble();
                            final bool iOwe = amount < 0;

                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 2.0,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    userObj['name'] ?? '',
                                    style: TextStyle(
                                      color: theme.onSurface,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    (iOwe ? '-' : '+') +
                                        "\$${amount.abs().toStringAsFixed(2)}",
                                    style: TextStyle(
                                      color: iOwe
                                          ? Colors.red
                                          : Colors.greenAccent,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                          const SizedBox(height: 6),
                          Text(
                            "Date: $formattedDate",
                            style: TextStyle(color: theme.onSurface),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
