import 'package:flutter/material.dart';


void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    BackgroundPage(imagePath: "assets/plano.png"),
    BackgroundPage(imagePath: "assets/PlanoVERDE.png"),
    BackgroundPage(imagePath: "assets/PlanoAZUL.png"),
    BackgroundPage(imagePath: "assets/PlanoMorado.png"),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(""),
          actions: [
            IconButton(
              icon: const Icon(Icons.settings, color: Colors.black),
              onPressed: () {},
            ),
          ],
        ),

        body: pages[selectedIndex],

        /////// DRAWER ///////
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Suite Calculadora GeoGebra",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              _buildDrawerItem(Icons.clear, "Borrar todo"),
              _buildDrawerItem(Icons.search, "Abrir"),
              _buildDrawerItem(Icons.save, "Guardar"),
              _buildDrawerItem(Icons.share, "Compartir"),
              _buildDrawerItem(Icons.image, "Exportar imagen"),
              _buildDrawerItem(Icons.school, "Examen"),
              const Divider(),
              _buildDrawerItem(Icons.swap_horiz, "Cambiar calculadora"),
              _buildDrawerItem(Icons.settings, "Propiedades"),
              _buildDrawerItem(Icons.help_outline, "Ayuda & Comentarios"),
              const Divider(),
              _buildDrawerItem(Icons.login, "Abrir sesión"),
            ],
          ),
        ),

        ////// NAVBAR ABAJO ///////
        bottomNavigationBar: Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.calculate, "Álgebra", 1),
              _buildNavItem(Icons.architecture, "Herramientas", 2),
              _buildNavItem(Icons.table_chart, "Tabla", 3),
              _buildNavItem(Icons.grid_on, "Hoja de Cálculo", 0),
            ],
          ),
        ),
      ),
    );
  }

  ////// Drawer Item
  Widget _buildDrawerItem(IconData icon, String text) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
      onTap: () {
        Navigator.pop(context);
      },
    );
  }

  ////// Función Bottom Nav Item
  Widget _buildNavItem(IconData icon, String label, int index) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedIndex = index;
          });
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: selectedIndex == index ? Colors.red : Colors.black,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Orbitron',
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: selectedIndex == index ? Colors.red : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BackgroundPage extends StatelessWidget {
  final String imagePath;
  const BackgroundPage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
