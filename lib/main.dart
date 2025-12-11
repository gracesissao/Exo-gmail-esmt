import 'package:flutter/material.dart';
import 'package:gmail_exo/components/gmail_drawer.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GmailHome(),
    );
  }
}

class GmailHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: GmailDrawer(),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
               Padding(
  padding: const EdgeInsets.all(12.0),
  child: Builder(
    builder: (context) => Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(40),
      ),
      height: 45,
      child: Row(
        children: [
          
          /// BOUTON MENU (ouvre le Drawer)
          IconButton(
            icon: Icon(Icons.menu, color: Colors.grey[700]),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),

          SizedBox(width: 5),

          Icon(Icons.search, color: Colors.grey),
          SizedBox(width: 10),

          Expanded(
            child: Text(
              "Rechercher dans les messages",
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),

          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.grey[300],
            child: Text("G"),
          )
        ],
      ),
    ),
  ),
),


            SizedBox(height: 5),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                "Toutes les boîtes de réception",
                style: TextStyle(
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: [

                  buildMailTile(
                    icon: Icons.sell,
                    title: "Toutes les promos",
                    subtitle: "Machine Learnia - ...",
                    trailing: "27 nouveaux",
                  ),

                  buildMailTile(
                    icon: Icons.person,
                    title: "École de technologie supérieure",
                    subtitle: "L'ETS, un tremplin vers...",
                    trailing: "08:28",
                  ),

                  buildMailTile(
                    icon: Icons.group,
                    title: "Tous les réseaux",
                    subtitle: "Suggestions d'ami(e)s...",
                    trailing: "32 nouveaux",
                  ),

                  buildMailTile(
                    icon: Icons.account_circle,
                    title: "Duolingo",
                    subtitle: "Découvre le bilan...",
                    trailing: "8 déc.",
                  ),
                ],
              ),
            ),

            // ---------- BOUTON "Nouveau message" ----------
            Padding(
              padding: const EdgeInsets.all(15),
              child: Align(
                alignment: Alignment.bottomRight,
                child: FloatingActionButton.extended(
                  onPressed: () {},
                  label: Text("Nouveau message"),
                  icon: Icon(Icons.edit),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// CARTE EMAIL REUTILISABLE
  /// Au lieu de remettre plusieurs fois l'autre partie du code, on utilise le buildMailTile pour éviter ça
  Widget buildMailTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String trailing,
  }) {
    return ListTile(
      leading: CircleAvatar(
        child: Icon(icon),
        backgroundColor: Colors.grey[300],
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(
        subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        trailing,
        style: TextStyle(
          color: Colors.grey[700],
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
