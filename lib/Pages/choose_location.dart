import 'package:flutter/material.dart';

import '../services/world_time.dart';

class ChooseLocation extends StatefulWidget {
  const ChooseLocation({super.key});

  @override
  State<ChooseLocation> createState() => _ChooseLocationState();
}

class _ChooseLocationState extends State<ChooseLocation> {
  final List<WorldTime> locations = [
    WorldTime(url: 'Europe/London', location: 'London', flag: 'gb'),
    WorldTime(url: 'Europe/Berlin', location: 'Berlin', flag: 'de'),
    WorldTime(url: 'Europe/Athens', location: 'Athens', flag: 'gr'),
    WorldTime(url: 'Europe/Istanbul', location: 'Istanbul', flag: 'tr'),
    WorldTime(url: 'Africa/Cairo', location: 'Cairo', flag: 'eg'),
    WorldTime(url: 'Africa/Nairobi', location: 'Nairobi', flag: 'ke'),
    WorldTime(url: 'America/Chicago', location: 'Chicago', flag: 'us'),
    WorldTime(url: 'America/New_York', location: 'New York', flag: 'us'),
    WorldTime(url: 'Asia/Seoul', location: 'Seoul', flag: 'kr'),
    WorldTime(url: 'Asia/Jakarta', location: 'Jakarta', flag: 'id'),
  ];

  bool loading = false;

  Future<void> updateTime(int index) async {
    setState(() => loading = true);
    final instance = locations[index];
    await instance.getTime();
    if (!mounted) return;
    Navigator.pop(context, instance.toArgs());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
        title: const Text('Choose a Location'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Stack(
        children: [
          ListView.builder(
            itemCount: locations.length,
            itemBuilder: (context, index) {
              final loc = locations[index];
              return Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 1.0, horizontal: 4.0),
                child: Card(
                  child: ListTile(
                    onTap: loading ? null : () => updateTime(index),
                    title: Text(loc.location),
                    leading: CircleAvatar(
                      backgroundColor: Colors.grey[300],
                      backgroundImage: NetworkImage(loc.flagUrl),
                      onBackgroundImageError: (_, __) {},
                    ),
                  ),
                ),
              );
            },
          ),
          if (loading)
            const ColoredBox(
              color: Colors.black26,
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}
