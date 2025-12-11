import 'package:flutter/material.dart';

class GmailDrawer extends StatelessWidget {
  const GmailDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.white),
            child: Row(
              children: [
                Image.asset(
                  "assets/images/icone-gmail.jpg",
                  width: 50,
                ),
                SizedBox(width: 5),
                Text(
                  "Gmail",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          _drawerItem(
            icon: Icons.inbox,
            title: "Principale",
            count: "99+",
            selected: true,
          ),
          _drawerItem(
            icon: Icons.people_alt,
            title: "Réseaux sociaux",
            count: "32 nouveaux", //pour mettre le nombre de messages
            countColor: Colors.blue, 
          ),
          _drawerItem(
            icon: Icons.local_offer,
            title: "Promotions",
            count: "18 nouveaux",
            countColor: Colors.green,
          ),

          Divider(),//ligne horizontale qui sépare les deux sections
          //Déclaration des icône
          _drawerItem(icon: Icons.notifications, title: "Notifications"),
          _drawerItem(icon: Icons.star_border, title: "Favoris"),
          _drawerItem(icon: Icons.watch_later_outlined, title: "En attente"),
          _drawerItem(icon: Icons.label_important_outline, title: "Important", count: "84"),
          _drawerItem(icon: Icons.shopping_bag_outlined, title: "Achats", count: "1"),

          Divider(), 

          _drawerItem(icon: Icons.send, title: "Envoyés"),
          _drawerItem(icon: Icons.schedule_send, title: "Envois programmés"),
          _drawerItem(icon: Icons.outbox, title: "Boîte d'envoi"),
          _drawerItem(icon: Icons.drafts, title: "Brouillons", count: "4"),
          _drawerItem(icon: Icons.all_inbox, title: "Tous les messages"),
          _drawerItem(icon: Icons.report, title: "Spam"),
          _drawerItem(icon: Icons.delete, title: "Corbeille"),

          Divider(),


          Padding(
            padding: const EdgeInsets.all(12), //Pour la marge intérieur autour de l'élément
            child: Text(
              "LIBELLES",
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          _drawerItem(icon: Icons.folder, title: "Junk"),
          _drawerItem(icon: Icons.add, title: "Créer"),

          Divider(),

          _drawerItem(icon: Icons.settings, title: "Paramètres"),
          _drawerItem(icon: Icons.feedback, title: "Votre avis"),
          _drawerItem(icon: Icons.help, title: "Aide"),

        ],
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String title,
    String? count,
    bool selected = false,
    Color? countColor,
  }) {
    return Container(
      color: selected ? Colors.red.shade50 : Colors.transparent,
      child: ListTile(
        leading: Icon(icon, color: selected ? Colors.red : Colors.grey[700]),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            color: selected ? Colors.red : Colors.black,
          ),
        ),
        trailing: count != null
            ? Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
                decoration: BoxDecoration(
                  color: countColor ?? Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  count!,
                  style: TextStyle(
                    color: countColor != null ? Colors.white : Colors.grey[700],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
