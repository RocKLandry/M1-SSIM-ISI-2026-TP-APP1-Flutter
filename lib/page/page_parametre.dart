import 'package:flutter/material.dart';

class PageParametre extends StatelessWidget {
  const PageParametre({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(

      appBar: AppBar(

        // Permet de supprimer le button retour qui par defaut est crée par  Navigator.pushNamed()
        automaticallyImplyLeading: false,

        title: Text("Paramètre"),

      ),

      body: Center(

        child: Text("Contenu de la page"),
      ),
    );
  }
}