import 'dart:ffi';

import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold qui est la structure mère d'une page
    return Scaffold(
      // Drawer est directeement rataché à Scaffold, c'est un widget qui s'utilise avec un mot clé Drawer
      // Il s'agit d'une fenetre deroulante qui s'affiche lorsqu'on clique sur le bouton hamberger
      drawer: Drawer(
        // ListView est un Widget qui permet d'afficher des contenus de façon verticale Et qui est scrolable,
        //tandis que le Widget Columns n'est pas scrolable
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.amber),
              child: Row(
                // spaceBetwen permet de placer le prmier element au debut; le derniers element à la fin et
                //les autres elements se partagerns l'espace du milieu
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("Menu"), Text("Autres")],
              ),
            ),

            //Pour afficher les autres éléments du Drawer, qui viendront après le drawerheader, on utilise ListTile
            ListTile(
              //leading permet de placer l'element en debut à gauche
              leading: Icon(Icons.home),
              title: Text("Accueil"),

              //trailing permet de placer l'element à la fin à droite
              trailing: Icon(Icons.chevron_right),

              tileColor: Colors.blue,

              // OnTap est une fonction qui permet d'executer une tache lorsqu'on clique sur l'element concerné
              //
              onTap: () {
                print("Navigation vers la page d'accueil");

                // Création d'une navigation sans retour en arriere
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/page-accueil",
                  (predicate) => false,   // p redicate permet de supprimer les routes du retour en arrière
                );
                // Création d'une navigation sans retour en arrier

              },
            ),

            // On va mettre en place un Divider qui permet e separer les elements dans le drawer
            // thickness est l'epaisseur  et height la hauteur
            Divider(thickness: 5, height: 5),

            ListTile(
              leading: Icon(Icons.contact_emergency),

              title: Text("Contact"),

              trailing: Icon(Icons.chevron_right),

              tileColor: Colors.blue,

              onTap: () {
                print("Navigation vers la page de contact");

               // Création d'une navigation sans retour en arriere
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/page-contact",
                  (predicate) => false,   // p redicate permet de supprimer les routes du retour en arrière
                );
                // Création d'une navigation sans retour en arriere
              },
            ),

            Divider(thickness: 5, height: 5),

            ListTile(
              leading: Icon(Icons.portable_wifi_off_outlined),

              title: Text("Profil"),

              trailing: Icon(Icons.chevron_right),

              tileColor: Colors.blue,

              onTap: () {
                print("Navigation vers la page de profil");

                // Création d'une navigation sans retour en arriere
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/page-profil",
                  (predicate) => false,   // p redicate permet de supprimer les routes du retour en arrière
                );
                // Création d'une navigation sans retour en arriere

              },
            ),
          ],
        ),
      ),

      // appBar aui est la partie supperieure en haut d'une page
      appBar: AppBar(
        // actions  est la partie droite de l'appbar
        actions: [
          Icon(Icons.person), // Une icone non-cliquable

          IconButton(
            // Une icone cliquable
            onPressed: () {
              print("Vous avez cliqué sur paramettre");

              // On va se deplacer vers la page_parametre  Navigator.pushNamed(context, "NomDeLaPage");
              // pushNamed permet de creer un bouton retour automatiquement depuis la fenetre qui s'ouvrira
              //  Navigator.pushNamed() permet une navigation avec retour en arrière
              Navigator.pushNamed(context, "/page-parametre");
            },
            icon: Icon(Icons.settings, color: Colors.white),
          ),
        ],

        title: Text("Accueil"),

        centerTitle: true,
        backgroundColor: Colors.pink, // Couleur de l'arrière plan
        foregroundColor: Colors.white, // Couleur du texte
      ),

      body: Center(
        // child permet d'ajouter un seul widget enfant dans le widget parnt deja existant
        // Column est un widget qui permet de disposer des elements de façon verticale les uns sur les autres
        child: Column(
          // MainAxisAlignment.center permet de center les elements du Widget columns par rapport à l'allignement
          //de l'axe principal (Vertical par defaut)
          mainAxisAlignment: MainAxisAlignment.center,

          // children est un widget ou liste widget qui permet de contenir plusirs elements
          children: [
            Text(
              "premier text",
              style: TextStyle(
                color: const Color.fromARGB(255, 2, 103, 2),
                fontWeight: FontWeight.bold,
                fontSize: 40,
              ),
            ),

            Text("Un autre text"),

           //On definit un container afin de mettre une mise en forme 
          Container(  
            width: 100,
            height: 100,
            decoration : BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.all(Radius.circular(10)),
              border: Border.all(

                width: 3,
                color: Colors.black,
              )
              
              
              ),


          )


          ],
        ),
      ),
    );
  }
}
