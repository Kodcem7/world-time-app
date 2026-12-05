import 'package:flutter/material.dart';

import '../services/world_time.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  Future<void> setupWorldTime() async {
    final instance =
        WorldTime(location: 'Berlin', flag: 'de', url: 'Europe/Berlin');
    await instance.getTime();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/home',
        arguments: instance.toArgs());
  }

  @override
  void initState() {
    super.initState();
    setupWorldTime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[900],
      body: const Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
    );
  }
}
