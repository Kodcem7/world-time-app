import 'package:flutter/material.dart';

import 'Pages/choose_location.dart';
import 'Pages/home.dart';
import 'Pages/loading.dart';

void main() => runApp(MaterialApp(
      title: 'World Time',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const Loading(),
        '/home': (context) => const Home(),
        '/location': (context) => const ChooseLocation(),
      },
    ));
