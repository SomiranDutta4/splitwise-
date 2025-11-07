import 'package:flutter/material.dart';

class FooterWidget extends StatelessWidget {
  final int currentIndex;         
  final void Function(int) onTap;

  const FooterWidget({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    Widget navButton(IconData icon, int index) {
      return IconButton(
        icon: Icon(
          icon,
        ),
        onPressed: () => onTap(index), 
      );
    }

return Container(
  height: 60,
  decoration: BoxDecoration(
    color: Theme.of(context).colorScheme.surface,
    boxShadow: [
      BoxShadow(
        color: Theme.of(context).colorScheme.shadow,
        blurRadius: 4,
        offset: const Offset(0, -2),
      ),
    ],
  ),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      navButton(Icons.home, 0),
      navButton(Icons.group, 1),
      navButton(Icons.analytics, 2),
      navButton(Icons.person, 3),
    ],
  ),
);
  }
}
