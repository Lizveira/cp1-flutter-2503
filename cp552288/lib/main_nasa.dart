import 'package:cp552288/core/http_client.dart';
import 'package:cp552288/data/datasources/mission_remote_datasource.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'presentation/nasa_home_screen.dart';
import 'presentation/nasa_home_view_model.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NasaHomeViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final httpClient = CustomHttpClient();
    final missionRemoteDatasource = MissionRemoteDatasource(httpClient);

    return MaterialApp(
      title: 'NASA - Missões',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        useMaterial3: true,
      ),
      home: const NasaHomeScreen(),
    );
  }
}
