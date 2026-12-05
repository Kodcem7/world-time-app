import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Map<String, dynamic> data = {};

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      data = Map<String, dynamic>.from(
          ModalRoute.of(context)!.settings.arguments as Map);
    }

    final bool isDaytime = data['isDaytime'] as bool;
    final List<Color> bgColors = isDaytime
        ? [Colors.lightBlue.shade300, Colors.blue.shade800]
        : [Colors.indigo.shade900, Colors.black];

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: bgColors,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 120.0),
            child: Column(
              children: <Widget>[
                TextButton.icon(
                  onPressed: () async {
                    final result =
                        await Navigator.pushNamed(context, '/location');
                    if (result is Map) {
                      setState(() {
                        data = Map<String, dynamic>.from(result);
                      });
                    }
                  },
                  icon: Icon(Icons.edit_location, color: Colors.grey[300]),
                  label: Text(
                    'Edit Location',
                    style: TextStyle(color: Colors.grey[300]),
                  ),
                ),
                const SizedBox(height: 20.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.white24,
                      backgroundImage: NetworkImage(data['flagUrl'] as String),
                      onBackgroundImageError: (_, __) {},
                    ),
                    const SizedBox(width: 12.0),
                    Text(
                      data['location'] as String,
                      style: const TextStyle(
                        fontSize: 28.0,
                        letterSpacing: 2.0,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),
                Text(
                  data['time'] as String,
                  style: const TextStyle(fontSize: 66.0, color: Colors.white),
                ),
                const SizedBox(height: 12.0),
                Icon(
                  isDaytime ? Icons.wb_sunny : Icons.nightlight_round,
                  color: Colors.white70,
                  size: 40.0,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
