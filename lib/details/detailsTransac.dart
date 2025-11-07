import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DetailsTransaction extends StatefulWidget {
  final Map<dynamic, dynamic>? transaction;
  final Map<dynamic, dynamic>? userData;
  const DetailsTransaction({super.key, required this.transaction,required this.userData});

  @override
  State<DetailsTransaction> createState() => _DetailsTransactionState();
}

class _DetailsTransactionState extends State<DetailsTransaction> {
  bool paidByMe=false;

  @override
  void initState() {
    super.initState();
    if(widget.transaction!['paidBy']['id']==widget.userData!['id']){
      setState(() {
        paidByMe=true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final transaction = widget.transaction!;
    final theme = Theme.of(context).colorScheme;
    final date = DateTime.tryParse(transaction['time'] ?? '');
    final formattedDate = date != null
        ? DateFormat('dd MMM yyyy, hh:mm a').format(date)
        : '';

    return Scaffold(
      appBar: AppBar(
        title: Text(transaction['title'] ?? 'Transaction Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (transaction['isGroupTransaction'] == true &&
                transaction['group'] != null &&
                transaction['group'].isNotEmpty)
              Card(
                color: theme.surface,
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.group, color: theme.onSurface),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Group Transaction",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: theme.onSurface,
                            ),
                          ),
                          Text(
                            transaction['group']['name'] ?? '',
                            style: TextStyle(
                              fontSize: 16,
                              color: theme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

            // 👤 Paid By
            _buildSectionTitle("Paid By", theme),
            _buildUserTile(transaction['paidBy'], theme),
            const SizedBox(height: 16),

            // 💰 Amount
            _buildSectionTitle("Total Amount", theme),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "₹${transaction['amount']}",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: theme.onSurface,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 👥 Split Among
            _buildSectionTitle("Split Among", theme),
            ...List.generate((transaction['users'] as List).length, (index) {
              final userObj =
                  (transaction['users'] as List)[index]['user'] ?? {};
              final amount =
                  (transaction['users'] as List)[index]['amount'] ?? 0;
              return _buildUserTile(userObj, theme, amount: amount);
            }),

            const SizedBox(height: 16),
            // 🕒 Time
            _buildSectionTitle("Date & Time", theme),
            Text(formattedDate, style: TextStyle(color: theme.onSurface)),
          ],
        ),
      ),
      floatingActionButton: paidByMe?null:
      Transform.translate(
        offset: const Offset(0, -25), // lift it slightly upward
        child: FloatingActionButton.extended(
          onPressed: () {
            // your logic here
          },
          label: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
            child: Text(
              'Settle',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14), // boxy but a bit rounded
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  // 📘 Section Title Helper
  Widget _buildSectionTitle(String title, ColorScheme theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: theme.onSecondary,
        ),
      ),
    );
  }

  // 👤 User Tile Helper
  Widget _buildUserTile(Map user, ColorScheme theme, {num? amount}) {
    return Card(
      color: theme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(user['profilePic'] ?? ''),
          radius: 22,
        ),
        title: Text(
          user['name'] ?? '',
          style: TextStyle(color: theme.onSurface, fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          user['email'] ?? '',
          style: TextStyle(color: theme.onSurface),
        ),
        trailing: amount != null
            ? Text(
                "₹$amount",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: theme.onTertiary,
                ),
              )
            : null,
      ),
    );
  }
}
