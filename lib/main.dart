
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Studio Mochi',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  // Lista de datos con tus links de GitHub
  final List<Map<String, String>> servicios = const [
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/BODA1.jpg", "titulo": "Bodas", "subtitulo": "Momentos inolvidables"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/CUMPLEA%C3%91OS.jpg", "titulo": "Cumpleaños", "subtitulo": "Celebraciones especiales"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/FOTO1.jpg", "titulo": "Retratos", "subtitulo": "Sesiones individuales"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/FOTO2.jpg", "titulo": "Moda", "subtitulo": "Editorial y estilo"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/FOTO3.jpg", "titulo": "Maternidad", "subtitulo": "Dulce espera"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/FOTO4.jpg", "titulo": "Graduaciones", "subtitulo": "Logros alcanzados"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/FOTO5.jpg", "titulo": "Publicidad", "subtitulo": "Impacto visual"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/FOTO6.jpg", "titulo": "Arquitectura", "subtitulo": "Espacios y diseño"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/eventos%20y%20personas.jpg", "titulo": "Eventos", "subtitulo": "Social y corporativo"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/producto%20y%20comercial.jpg", "titulo": "Productos", "subtitulo": "E-commerce profesional"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/mascotas.jpg", "titulo": "Mascotas", "subtitulo": "Tus mejores amigos"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/foto%20%2B%20video.jpg", "titulo": "Foto + Video", "subtitulo": "Cobertura completa"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/7580f0b909a9a75bf1e2a57e686f147b.jpg", "titulo": "Naturaleza", "subtitulo": "Paisajes y más"},
    {"url": "https://raw.githubusercontent.com/valeria4c/imagenes/main/6d68af227fb0593af272060494a0bf16.jpg", "titulo": "Corporativo", "subtitulo": "Perfil profesional"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("STUDIO MOCHI 22PX", style: TextStyle(color: Color(0xFF2B3A67), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: servicios.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 columnas
          childAspectRatio: 0.75, // Ajusta la altura de las celdas
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Imagen con bordes redondeados arriba
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.network(
                      servicios[index]['url']!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(child: Icon(Icons.error));
                      },
                       loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                // Información inferior
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        servicios[index]['titulo']!,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        maxLines: 1,
                      ),
                      Text(
                        servicios[index]['subtitulo']!,
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                        maxLines: 1,
                      ),
                      const SizedBox(height: 4),
                      // Estrellitas en color naranja
                      Row(
                        children: List.generate(5, (i) => const Icon(Icons.star, color: Color(0xFFFFA726), size: 16)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
