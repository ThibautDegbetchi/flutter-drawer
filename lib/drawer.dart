import 'package:flutter/material.dart';

class AnimatedDrawerPage extends StatefulWidget {
  @override
  _AnimatedDrawerPageState createState() => _AnimatedDrawerPageState();
}

class _AnimatedDrawerPageState extends State<AnimatedDrawerPage> {
  double xOffset = 0;
  double yOffset = 0;
  double scaleFactor = 1;
  bool isDrawerOpen = false;

  void openDrawer() {
    setState(() {
      xOffset = 260;
      yOffset = 80;
      scaleFactor = 0.8;
      isDrawerOpen = true;
    });
  }

  void closeDrawer() {
    setState(() {
      xOffset = 0;
      yOffset = 0;
      scaleFactor = 1;
      isDrawerOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0D1B2A), // fond du menu (bleu nuit)
      body: Stack(
        children: [
          /// -----------------------------
          /// ✔️ MENU LATÉRAL
          /// -----------------------------
          Container(
            padding: EdgeInsets.only(top: 80, left: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bouton de fermeture
                IconButton(
                  icon: Icon(Icons.close, color: Colors.white, size: 28),
                  onPressed: () {
                    if (isDrawerOpen) closeDrawer();
                  },
                ),
                SizedBox(height: 40),

                drawerItem(Icons.home, "Home"),
                drawerItem(Icons.search, "Search"),
                drawerItem(Icons.star, "Favorites"),
                drawerItem(Icons.help_outline, "Help"),

                SizedBox(height: 40),
                drawerItem(Icons.history, "History"),
                drawerItem(Icons.notifications, "Notification"),

                Spacer(),
                drawerItem(Icons.dark_mode, "Dark Mode"),
              ],
            ),
          ),

          /// -----------------------------
          /// ✔️ CONTENU PRINCIPAL ANIMÉ
          /// -----------------------------
          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            transform: Matrix4.translationValues(xOffset, yOffset, 0)
              ..scale(scaleFactor)
              ..rotateY(isDrawerOpen ? -0.2 : 0), // effet 3D optionnel
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
              isDrawerOpen ? BorderRadius.circular(30) : BorderRadius.zero,
            ),
            child: ClipRRect(
              borderRadius:
              isDrawerOpen ? BorderRadius.circular(30) : BorderRadius.zero,
              child: Stack(
                children: [
                  Scaffold(
                    appBar: AppBar(
                      backgroundColor: Colors.white,
                      elevation: 0,
                      leading: isDrawerOpen
                          ? IconButton(
                        icon: Icon(Icons.close, color: Colors.black),
                        onPressed: closeDrawer,
                      )
                          : IconButton(
                        icon: Icon(Icons.menu, color: Colors.black),
                        onPressed: openDrawer,
                      ),
                    ),
                    body: Center(
                      child: Text(
                        "Contenu principal",
                        style: TextStyle(fontSize: 22),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget drawerItem(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 22),
          SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(color: Colors.white, fontSize: 18),
          )
        ],
      ),
    );
  }
}
