import 'dart:math';

import 'package:flutter/material.dart';

class Addgroup extends StatefulWidget {
  final Map<dynamic, dynamic> user;
  const Addgroup({super.key, required this.user});

  @override
  State<Addgroup> createState() => _AddgroupState();
}

class _AddgroupState extends State<Addgroup> {
  String groupName = "";
  Map<dynamic, dynamic>? members;
  String searchInput = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Group')),
      body: Center(
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
          child: Column(
            children: [
              Text(style: TextStyle(fontSize: 20), 'Enter Group details'),
              SizedBox(height: 40),
              Form(
                child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Group Name',
                        // prefixIcon: const Icon(Icons.lock),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onChanged: (val) => groupName = val,
                    ),
                    SizedBox(height: 20),
                    Text(style: TextStyle(fontSize: 16), 'Select Members'),
                    TextFormField(
                      decoration: InputDecoration(labelText: 'Enter name'),
                      onChanged: (val) => searchInput = val,
                    ),
                    SizedBox(height: 20),
                    // Expanded(child: 
                    
                    // )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
Widget makeCard(theme,object){
  return Scaffold();
}