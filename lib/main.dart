import 'package:flutter/material.dart';
import 'database/database_helper.dart';
import 'package:pokedex_x/auth/login_view.dart';
import 'package:pokedex_x/auth/splash_screen.dart';
import 'package:pokedex_x/views/dashboard_view.dart';
import 'package:pokedex_x/views/pokemon_view.dart';
import 'package:pokedex_x/views/regionlist_view.dart';
import 'package:pokedex_x/views/search_view.dart';
import 'package:pokedex_x/views/teams/createteams_view.dart';
import 'package:pokedex_x/views/teams/dashboardteams_view.dart';
import 'package:pokedex_x/views/teams/team_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await DatabaseHelper.instance.database; // Inicializa la base de datos
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokedex X',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(137, 68, 137, 255)),
        useMaterial3: true,
      ),
      routes: {
        '/splashscreen': (context) => const SplashScreen(),
        '/login': (context) => const Login(),
        '/dashboard': (context) => const DashboardView(),
        '/regionList': (context) => const RegionlistView(idRegion: 1, nameRegion: ''),
        '/pokemonInfo': (context) => const IndividualView(namePokemon: ''),
        '/search': (context) => const SearchView(),
        '/teams/dashboard': (context) => const DashboardteamsView(),
        '/teams/create': (context) => const CreateteamsView(),
        '/teams/info': (context) => const TeamView(),
      },
      home: const SplashScreen(),
      // home: const DashboardView(),
    );
  }
}
