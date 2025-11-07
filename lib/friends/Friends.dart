import 'package:flutter/material.dart';

class FriendsPage extends StatelessWidget {
  final Map<dynamic, dynamic> ?user;

  const FriendsPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final friends = user!['friends'] as List<dynamic>? ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Friends'),
        centerTitle: true,
      ),
      body: friends.isEmpty
          ? const Center(child: Text('No friends yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: friends.length,
              itemBuilder: (context, index) {
                final friend = friends[index];
                final double owes = (friend['owes'] ?? 0).toDouble();
                final bool iOwe = owes < 0;

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    leading: CircleAvatar(
                      radius: 24,
                      backgroundImage: NetworkImage(friend['profilePic'] ?? ''),
                    ),
                    title: Text(
                      friend['name'] ?? '',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      friend['email'] ?? '',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 14,
                      ),
                    ),
                    trailing: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: iOwe ? 'You owe: ' : 'You get: ',
                            style: TextStyle(
                              color:
                                  Theme.of(context).colorScheme.onSurface,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: "\$${owes.abs().toStringAsFixed(2)}",
                            style: TextStyle(
                              color: iOwe ? Colors.red : Colors.greenAccent,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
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
