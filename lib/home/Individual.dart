import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:splitwise_pro/details/detailsTransac.dart';

class IndividualPaymentsPage extends StatefulWidget {
  final Map? user;
  const IndividualPaymentsPage({super.key, required this.user});

  @override
  State<IndividualPaymentsPage> createState() => _IndividualPaymentsPageState();
}

class _IndividualPaymentsPageState extends State<IndividualPaymentsPage> {
  List<dynamic> payments = [];
  bool isLoading = true;

  Future<void> loadPayments() async {
    String data = await rootBundle.loadString("assets/individual.json");
    setState(() {
      payments = json.decode(data);
      isLoading = false;
    });
  }

  double findAmount(Map<String, dynamic> transaction) {
    final String currentUserId = widget.user?['id'];
    double total = 0;

    if (transaction['paidBy']['id'] == currentUserId) {
      total = transaction['amount'].toDouble();
      for (var user in transaction['users']) {
        if (user['user']['id'] == currentUserId) {
          total -= user['amount'].toDouble();
          break;
        }
      }
    } else {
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
  void initState() {
    super.initState();
    loadPayments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: payments.length,
                itemBuilder: (context, index) {
                  final txn = payments[index];
                  final paidBy = txn['paidBy'];
                  final amt = findAmount(txn);

                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      // widget.setTransaction(txn);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailsTransaction(
                            transaction: txn,
                            userData: widget.user,
                          ),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 2,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 9,
                        ),
                        leading: CircleAvatar(
                          radius: 24,
                          backgroundImage: NetworkImage(paidBy['profilePic']),
                        ),
                        title: Text(
                          txn['title'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle:
                            // Column(
                            // crossAxisAlignment: CrossAxisAlignment.start,
                            // children: [
                            Padding(
                              padding: const EdgeInsets.only(top:8.0),
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: amt < 0 ? 'You owe: ' : 'You get: ',
                                      style: TextStyle(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onPrimary,
                                        // fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "\$${amt.abs().toStringAsFixed(2)}",
                                      style: TextStyle(
                                        color: amt < 0
                                            ? Colors.red
                                            : Colors.greenAccent,
                                        // fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        // ],
                        // ),
                        trailing: Text(
                          "\$${txn['amount']}",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
