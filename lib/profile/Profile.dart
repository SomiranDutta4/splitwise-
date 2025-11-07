import 'package:flutter/material.dart';
import 'package:splitwise_pro/theme/theme.dart';
import 'dart:convert';
import 'package:flutter/services.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  Map? userData;
  int index = 1;

  Future<String> loadData() async {
    var data = await rootBundle.loadString("assets/user.json");
    setState(() {
      userData = json.decode(data);
    });
    return "success";
  }

  Widget friendWidget(friend) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(friend["profilePic"]),
          radius: 24,
        ),
        title: Text(
          friend["name"],
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget friendReqWidget(friend) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(friend["profilePic"]),
          radius: 24,
        ),
        title: Text(
          friend["email"],
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        trailing: SizedBox(
          width: 96,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.person_add, color: Colors.green)),
              IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.close, color: Colors.red)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    if (userData ==null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        elevation: 0,
      ),
      body: 
      // Column(
        // padding: const EdgeInsets.symmetric(horizontal: 16),
        // child: 
        Column(
          children: [
            const SizedBox(height: 32),
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(userData!['profilePic']),
            ),
            const SizedBox(height: 16),
            Text(
              userData!['name'],
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              userData!['email'],
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            const SizedBox(height: 24),

            // Toggle Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: index == 0
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.surface,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {
                      setState(() {
                        index = 0;
                      });
                    },
                    child: Text(
                      'Friends',
                      style: TextStyle(
                          color: index == 0
                              ? Colors.white
                              : Theme.of(context).colorScheme.onSurface),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: index == 1
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.surface,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {
                      setState(() {
                        index = 1;
                      });
                    },
                    child: Text(
                      'Friend Requests',
                      style: TextStyle(
                          color: index == 1
                              ? Colors.white
                              : Theme.of(context).colorScheme.onSurface),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Friends / Friend Requests list
            Expanded(
              // height: 400,
              child:ListView(
              children: [
                if (index == 0) ...[
                  ...((userData!["friends"] as List<dynamic>).map((f) {
                    return friendWidget(f);
                  }).toList())
                ],
                if (index == 1) ...[
                  ...((userData!["friendReq"] as List<dynamic>).map((f) {
                    return friendReqWidget(f);
                  }).toList())
                ],
              ],
              )
            ),
            const SizedBox(height: 24),
          ],
        ),
      // ),
    );
  }
}
