import 'package:flutter/material.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';
import 'package:pokedex_x/auth/login_view.dart';
import 'package:pokedex_x/global_resources.dart';
import 'package:pokedex_x/network/pokedex_services.dart';
import 'package:pokedex_x/components/region_card.dart';
import 'package:pokedex_x/views/search_view.dart';
import 'package:pokedex_x/views/teams/dashboardteams_view.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {

  @override
  void initState(){
    super.initState();

    getListRegions();
  }

  @override
  Widget build(BuildContext context) {
    int countRegionCard = MediaQuery.of(context).size.width ~/ 200;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text('Regiones de la Pokédex'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: isLoading ? const CircularProgressIndicator() : GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: countRegionCard, // Número de columnas en el grid
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 3 / 2, // Relación de aspecto de las tarjetas
          ),
          itemCount: regions.length,
          itemBuilder: (context, index) {
            final region = regions[index];
            // Expresión regular para encontrar el último número
            RegExp regExp = RegExp(r'\d+(?=/?$)');
            Match? match = regExp.firstMatch(region['url']);
            String? lastNumber = match!.group(0);
            return isLoading
            ? const CircularProgressIndicator() // Muestra un indicador de carga
            : RegionCard(
              name: region['name']!,
              id: int.parse(lastNumber!),
            );
          },
        ),
      ),
      floatingActionButtonLocation: ExpandableFab.location,
      floatingActionButton: ExpandableFab(
        type: ExpandableFabType.fan,
        children: [
          FloatingActionButton(
            onPressed: () {
              print('Logout button pressed');
              PokedexServices().logout();
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => const Login()));
            },
            backgroundColor: Colors.green,
            child: const Icon(Icons.logout),
          ),
          FloatingActionButton(
            onPressed: () {
              print('Search button pressed');
              Navigator.push(context,MaterialPageRoute(builder: (context) => const SearchView()));
            },
            backgroundColor: Colors.brown,
            child: const Icon(Icons.search),
          ),
          FloatingActionButton(
            onPressed: () {
              print('Create Date button pressed');
              Navigator.push(context,MaterialPageRoute(builder: (context) => const DashboardteamsView()));
            },
            backgroundColor: Colors.red[700],
            child: const Icon(Icons.catching_pokemon),
          )
        ],
      ),
    );
  }

  void getListRegions() async {
    setState(() {
      isLoading = true;
    });
    regions = await PokedexServices().getRegions();
    if (regions.isEmpty) {
      regions = regionsStatic;
    }
    setState(() {
      isLoading = false;
    });
  }
}
