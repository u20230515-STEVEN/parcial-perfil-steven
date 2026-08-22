import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perfil de Steven',
      home: const StevenPage(),
    );
  }
}

class StevenPage extends StatelessWidget {
  const StevenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F1FF),

      appBar: AppBar(
        title: const Text('Perfil Personal'),
        centerTitle: true,
        backgroundColor: const Color(0xFF5B5FEF),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const SizedBox(height: 20),

            // Foto / icono
            // Foto / icono
            const CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFF6C63FF), // Se muestra como fondo mientras carga
              backgroundImage: AssetImage('assets/foto.jpg'), // Aquí llamamos a tu foto
            ),

            const SizedBox(height: 15),

            // Nombre
            const Text(
              'Steven Lucha',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF30304D),
              ),
            ),

            const SizedBox(height: 5),

            // Profesión
            const Text(
              'Diseñador Multimedia',
              style: TextStyle(
                fontSize: 17,
                color: Color(0xFF6969A8),
              ),
            ),

            const SizedBox(height: 25),

            // Descripción
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: const Column(
                children: [
                  Text(
                    'Sobre mí',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4B4BA8),
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Soy diseñador especializado en el área multimedia, '
                        'interesado en crear contenido visual, experiencias '
                        'digitales y proyectos creativos.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Habilidades
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: const [
                          Icon(
                            Icons.video_camera_front,
                            color: Color(0xFF5B5FEF),
                            size: 30,
                          ),
                          SizedBox(height: 8),
                          Text('Video'),
                        ],
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: const [
                          Icon(
                            Icons.palette,
                            color: Color(0xFF5B5FEF),
                            size: 30,
                          ),
                          SizedBox(height: 8),
                          Text('Diseño'),
                        ],
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: const [
                          Icon(
                            Icons.animation,
                            color: Color(0xFF5B5FEF),
                            size: 30,
                          ),
                          SizedBox(height: 8),
                          Text('Animación'),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Información
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.school,
                  color: Color(0xFF5B5FEF),
                ),
                title: const Text('Especialidad'),
                subtitle: const Text(
                  'Diseño y Producción Multimedia',
                ),
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.email,
                  color: Color(0xFF5B5FEF),
                ),
                title: const Text('Contacto'),
                subtitle: const Text(
                  'stevenluchas63@gmail.com',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}