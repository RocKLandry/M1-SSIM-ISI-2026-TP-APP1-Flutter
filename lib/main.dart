import 'package:app_1/page/page_accueil.dart';
import 'package:app_1/page/page_contact.dart';
import 'package:app_1/page/page_parametre.dart';
import 'package:app_1/page/page_profil.dart';
import 'package:flutter/material.dart';

// Cette package est important et permet de creer des application en Flutter
void main() {
  // MonApplication est la classe mère permettant de lancer notre application
  runApp(MonApplication());
}

// StatelessWidget signifie que le Widget sera statique et le contenu ne changera pas
// Je definie la class MonApplication
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // MaterialApp réprsente notre application
      title: "M1 SSIM",

      // PageAccueil est une classe qu'on va creer et qui va se lancer à l'execution de notre app
      home: PageAccueil(),

      //On va définir les routes de notre application
      routes: {
        "/page-accueil": (context) => PageAccueil(),
        "/page-contact": (context) => PageContact(),
        "/page-profil": (context) => PageProfil(),
        "/page-parametre" : (context) => PageParametre(),
      },

      // On definit une route qui permettra de nous ramener sur la page d'acceuil si jamais l'utilisateur saisi une
      // route inexistante sur notre application
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => PageAccueil()),
    );
  }
}
