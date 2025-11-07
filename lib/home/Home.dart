import 'package:flutter/material.dart';
import 'package:splitwise_pro/home/GroupsPage.dart';
import 'package:splitwise_pro/home/Individual.dart';
import 'package:splitwise_pro/home/expanse.dart';

class HomePage extends StatefulWidget {
  final Map<dynamic, dynamic>? userData;

  const HomePage({super.key, required this.userData});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isLoading = true;
  bool showingGroups = true;
  bool isAdding = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => checkAuth());
    isLoading = false;
  }

  // 🔒 Auth check
  void checkAuth() {
    if (widget.userData == null) {
      // Not logged in → go to login and clear all previous routes
      Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
    }
  }

  void toggleAdding() {
    setState(() {
      isAdding = !isAdding;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Optional loader if you want a delay before rendering UI
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (isAdding) {
      return Expanse(toggleAdding: toggleAdding);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Column(
        children: [
          // Toggle buttons: Groups / Individuals
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: showingGroups
                        ? theme.colorScheme.primary
                        : theme.colorScheme.surface,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {
                    setState(() {
                      showingGroups = true;
                    });
                  },
                  child: Text(
                    'Groups',
                    style: TextStyle(
                      color: showingGroups
                          ? Colors.white
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: !showingGroups
                        ? theme.colorScheme.primary
                        : theme.colorScheme.surface,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {
                    setState(() {
                      showingGroups = false;
                    });
                  },
                  child: Text(
                    'Individuals',
                    style: TextStyle(
                      color: !showingGroups
                          ? Colors.white
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Actual content
          Expanded(
            child: showingGroups
                ? GroupsPage(user: widget.userData!)
                : IndividualPaymentsPage(user: widget.userData),
          ),
        ],
      ),

      // FAB for adding expenses
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            isAdding = true;
          });
        },
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        tooltip: 'Add Payment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
