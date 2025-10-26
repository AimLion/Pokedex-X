import 'package:flutter/material.dart';
import 'package:pokedex_x/global_resources.dart';
import 'package:pokedex_x/views/pokemon_view.dart';

class PokemonListCard extends StatelessWidget {
  final String name;
  final String spriteUrl;
  final List<String> types;

  const PokemonListCard({
    required this.name,
    required this.spriteUrl,
    required this.types,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    String secondType = types.length == 1 ? 'vacio' : types[1];
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              getTypeColor(types[0]),
              getTypeColor(secondType)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          leading: Image.network(
            spriteUrl,
            height: 48,
            width: 48,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.image_not_supported,
                size: 48,
                color: Colors.white,
              );
            },
          ),
          title: Text(
            name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          subtitle: Wrap(
            spacing: 8,
            children: types.map((type) => _buildTypeChip(type)).toList(),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            color: Colors.white,
          ),
          onTap: () => Navigator.push(context,MaterialPageRoute(builder: (context) => IndividualView(namePokemon: name))),
        ),
      ),
    );
  }

  Widget _buildTypeChip(String type) {
    Color typeColor = getTypeColor(type);
    return Chip(
      label: Text(
        type,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: typeColor,
    );
  }
}
