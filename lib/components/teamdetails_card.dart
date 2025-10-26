import 'package:flutter/material.dart';

class TeamCard extends StatelessWidget {
  final String teamName;
  final List<Map<String, dynamic>> pokemons;

  const TeamCard({
    required this.teamName,
    required this.pokemons, 
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    int countRegionCard = MediaQuery.of(context).size.width ~/ 125;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ExpansionTile(
        title: Text(
          teamName,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: countRegionCard, // Tres columnas en el grid
                mainAxisSpacing: 2,
                crossAxisSpacing: 2,
                childAspectRatio: 7 / 3, // Mantener las celdas cuadradas
              ),
              itemCount: pokemons.length,
              itemBuilder: (context, index) {
                final pokemon = pokemons[index];
                return _buildPokemonCard(pokemon);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPokemonCard(Map<String, dynamic> pokemon) {
    return Chip(
      backgroundColor: Colors.red[700],
      label: Text(
        pokemon['name'],
        style: const TextStyle(fontSize: 10, color: Colors.white),
      ),
    );
  }
}
