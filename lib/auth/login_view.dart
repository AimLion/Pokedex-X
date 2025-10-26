import 'package:flutter/material.dart';
import 'package:pokedex_x/global_resources.dart';
import 'package:pokedex_x/network/pokedex_services.dart';
import 'package:pokedex_x/views/dashboard_view.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fondo
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFFFDE03), // Amarillo inspirado en Pikachu
                  Color(0xFFFF5722), // Naranja cálido
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          // Contenido principal
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                spacing: 16,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Image.asset(
                      'assets/images/pokeball_logo.jpg',
                      height: 120,
                    ),
                  ),
                  const Text(
                    'Bienvenido a la Pokédex',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  // Campo de texto: Número del Pokémon
                  TextFormField(
                    controller: numberController,
                    keyboardType: TextInputType.number,
                    decoration: formsAUTH(false),
                    onChanged: (value) => validateInputs(),
                  ),
                  // Campo de texto: Contraseña (nombre del Pokémon)
                  TextFormField(
                    controller: nameController,
                    obscureText: true,
                    decoration: formsAUTH(true),
                    onChanged: (value) => validateInputs(),
                  ),
                  // Botón de iniciar sesión
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: isLoading ? const CircularProgressIndicator() :
                    ElevatedButton(
                      onPressed: isReady ? () async {
                        setState(() => isLoading = true);
                        Map<String, dynamic> postLogin = {
                          'id': int.parse(numberController.text.trim()),
                          'name': nameController.text.trim().toLowerCase(),
                        };

                        // Simular servicio de login
                        bool loginSuccess = await PokedexServices().login(postLogin);

                        setState(() => isLoading = false);
                        if (loginSuccess) {
                          Navigator.pushReplacement(context,MaterialPageRoute(
                            builder: (context) => const DashboardView()));
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content:Text('Login fallido. Inténtalo de nuevo.')),
                          );
                        }
                      } : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isReady ? Colors.redAccent : const Color.fromARGB(255, 255, 151, 151),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 32,
                        ),
                      ),
                      child: const Text(
                        'Iniciar Sesión',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void validateInputs() {
    String numberText = numberController.text.trim();
    String nameText = nameController.text.trim();

    bool isNumberValid = numberText.isNotEmpty && int.tryParse(numberText) != null;
    bool isNameValid = nameText.isNotEmpty;

    setState(() {
      isReady = isNumberValid && isNameValid;
    });
  }
}
