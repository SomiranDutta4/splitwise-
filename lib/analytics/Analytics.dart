import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:splitwise_pro/details/detailsTransac.dart';

class Analytics extends StatefulWidget {
  final Map<dynamic, dynamic>? user;
  // final Function(Map) setTransaction;
  const Analytics({super.key, this.user});

  @override
  State<Analytics> createState() => _AnalyticsState();
}

class _AnalyticsState extends State<Analytics> {
  List<Map<String, dynamic>> transactions = [];

  @override
  void initState() {
    super.initState();
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    final String data = await rootBundle.loadString('assets/transactions.json');
    final List<dynamic> jsonResult = json.decode(data);
    setState(() {
      transactions = List<Map<String, dynamic>>.from(jsonResult);
    });
  }

  double findAmount(Map<String, dynamic> transaction) {
    final String? currentUserId = widget.user?['id'];
    if (currentUserId == null) return 0;

    double total = 0;
    if (transaction['paidBy']['id'] == currentUserId) {
      total = (transaction['amount'] ?? 0).toDouble();
      for (var user in transaction['users']) {
        if (user['user']['id'] == currentUserId) {
          total -= (user['amount'] ?? 0).toDouble();
          break;
        }
      }
    } else {
      // current user owes
      for (var user in transaction['users']) {
        if (user['user']['id'] == currentUserId) {
          total = -(user['amount'] ?? 0).toDouble();
          break;
        }
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recent Transactions'),
        centerTitle: true,
      ),
      body: transactions.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final tx = transactions[index];
                final paidBy = tx["paidBy"];
                final users = tx["users"] as List<dynamic>;
                final isGroup = tx["isGroupTransaction"] ?? false;
                final group = tx["group"] ?? {};
                final groupName = group["name"] ?? '';
                final time = DateFormat(
                  'dd MMM, hh:mm a',
                ).format(DateTime.parse(tx["time"]));

                final limitedUsers = users.length > 5
                    ? users.sublist(0, 5)
                    : users;
                final extraUsers = users.length - limitedUsers.length;

                final amt = findAmount(tx);
                final amtText = amt < 0 ? "You owe " : "You get ";

                return InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    // widget.setTransaction(tx);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context)=>DetailsTransaction(transaction: tx,userData: widget.user))
                    );
                    // Action to perform on tap
                    // You can navigate or open a detail page here
                    // Navigator.push(context, MaterialPageRoute(builder: (_) => TransactionDetail(tx: tx)));
                  },

                  child: Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundImage: NetworkImage(paidBy["profilePic"]),
                            radius: 22,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tx["title"],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Paid by ${paidBy["name"]}${isGroup ? " • $groupName" : ""}",
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    for (var user in limitedUsers)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 4,
                                        ),
                                        child: CircleAvatar(
                                          radius: 12,
                                          backgroundImage: NetworkImage(
                                            user["user"]["profilePic"],
                                          ),
                                        ),
                                      ),
                                    if (extraUsers > 0)
                                      CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Colors.grey[400],
                                        child: Text(
                                          '+$extraUsers',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    const Spacer(),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: amtText,
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: Colors.grey[700],
                                            ),
                                          ),
                                          TextSpan(
                                            text: '\$${amt.abs()}',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                              color: amt < 0
                                                  ? Colors.red
                                                  : Colors.green[700],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  time,
                                  style: TextStyle(
                                    color: Colors.grey[500],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
