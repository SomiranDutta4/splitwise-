import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:splitwise_pro/details/detailsGroup.dart';
import 'package:splitwise_pro/home/AddGroup.dart';

class GroupsPage extends StatefulWidget {
  final Map<dynamic,dynamic>user;
  const GroupsPage({super.key,required this.user});
  @override
  State<GroupsPage> createState() => _GroupsPageState();
}

class _GroupsPageState extends State<GroupsPage> {
  List<dynamic> groups = [];
  bool isLoading = true;

  Future<void> loadGroups() async {
    String data = await rootBundle.loadString("assets/groups.json");
    setState(() {
      groups = json.decode(data);
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    loadGroups();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Groups',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline, size: 28),
                  color: Theme.of(context).colorScheme.primary,
                  onPressed: () {
                    Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>Addgroup(user: widget.user))
                    );
                  },
                ),
              ],
            ),
            isLoading
                ? const Center(child: CircularProgressIndicator())
                : Expanded(
                    child: ListView.builder(
                      itemCount: groups.length,
                      itemBuilder: (context, index) {
                        final group = groups[index];
                        final members = group['members'];
                        final transactions = group['transactions'];
                        double owe = 0;
                        for (var member in group['members']) {
                          owe += member['getsMoney'];
                        }
                        return InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailsGroup(owes: owe,group: group),
                                    
                              ),
                            );
                          },
                          child: Card(
                            elevation: 2,
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Group name and transaction count
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        group['name'],
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        "${transactions.length} txns",
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),

                                  // Member avatars
                                  SizedBox(
                                    height: 40,
                                    child: Stack(
                                      children: List.generate(members.length, (
                                        i,
                                      ) {
                                        final profile =
                                            members[i]['user']['profilePic'];
                                        return Positioned(
                                          left: i * 25,
                                          child: CircleAvatar(
                                            radius: 18,
                                            backgroundColor: Colors.white,
                                            child: CircleAvatar(
                                              radius: 16,
                                              backgroundImage: NetworkImage(
                                                profile,
                                              ),
                                            ),
                                          ),
                                        );
                                      }),
                                    ),
                                  ),
                                  const SizedBox(height: 10),

                                  // Net balance summary
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.account_balance_wallet_outlined,
                                        color: Colors.teal[400],
                                        size: 18,
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          _buildBalanceSummary(members),
                                          style: TextStyle(
                                            color: Colors.grey[800],
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Text(
                                          owe.toString(),
                                          style: TextStyle(
                                            color: owe<0?Colors.redAccent:Colors.white,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  String _buildBalanceSummary(List<dynamic> members) {
    int positives = members.where((m) => m['getsMoney'] > 0).length;
    int negatives = members.where((m) => m['getsMoney'] < 0).length;
    return "$positives members to receive, $negatives to pay";
  }
}
