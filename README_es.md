# Pokedex X - Aplicación Móvil en Flutter

## Descripción General
Pokedex X es un navegador completo de información sobre Pokemon desarrollado con Flutter. Esta aplicación funciona como una Pokedex moderna e interactiva que permite a los usuarios explorar Pokemon de diferentes regiones, crear equipos personalizados y acceder a información detallada sobre cada Pokemon.

## Características
- **Sistema de Autenticación**: Sistema de inicio de sesión seguro usando credenciales Pokemon
- **Pokedex Regional**: Explorar Pokemon organizados por sus regiones nativas
- **Función de Búsqueda**: Función de búsqueda rápida para encontrar Pokemon específicos
- **Constructor de Equipos**: Crear y gestionar equipos Pokemon personalizados
- **Información Detallada**: Acceso a datos completos sobre cada Pokemon incluyendo:
  - Información de tipo
  - Cadenas evolutivas
  - Estadísticas base
  - Conjunto de movimientos
  - Variantes regionales

## Implementación Técnica
- Desarrollado con Flutter para compatibilidad multiplataforma (iOS y Android)
- Integración REST API con [PokeAPI](https://pokeapi.co/)
- Persistencia de datos local usando base de datos SQLite
- Gestión de estado usando setState nativo de Flutter
- Preferencias compartidas para gestión de sesiones de usuario
- Componentes UI personalizados para un diseño consistente

## Estructura del Proyecto
```
lib/
├── auth/                 # Vistas relacionadas con autenticación
├── components/          # Componentes UI reutilizables
├── database/           # Implementación de base de datos local
├── network/           # Servicios API y llamadas de red
├── views/            # Vistas principales de la aplicación
│   └── teams/       # Características de gestión de equipos
├── global_resources.dart  # Variables globales y utilidades
└── main.dart            # Punto de entrada de la aplicación
```

## Dependencias
- `http`: Llamadas API a PokeAPI
- `sqflite`: Gestión de base de datos local
- `shared_preferences`: Gestión de sesiones de usuario
- `flutter_expandable_fab`: Componentes UI mejorados

## Resultados de Aprendizaje
- Implementación de integración REST API
- Persistencia de datos local con SQLite
- Gestión de estado en Flutter
- Principios de arquitectura limpia
- Diseño de interfaz de usuario
- Desarrollo multiplataforma

## Mejoras Futuras
- Funcionalidad en modo sin conexión
- Filtros de búsqueda avanzados
- Características sociales para compartir equipos
- Sistema de simulación de batallas
- Integración con Pokemon HOME

## Instalación
1. Clonar el repositorio
2. Asegurarse de tener Flutter instalado y configurado
3. Ejecutar `flutter pub get` para instalar dependencias
4. Ejecutar `flutter run` para iniciar la aplicación

## Desarrollador
Este proyecto fue desarrollado como parte de mi portafolio académico, demostrando competencia en desarrollo de aplicaciones móviles usando Flutter y comprensión de principios de arquitectura de software.
