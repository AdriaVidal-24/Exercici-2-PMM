import 'package:flutter/material.dart';

class AlertScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pàgina Alert'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: ()  {mostrarAlerta(context);},
          child: Text("Botó alerta!"),
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.blue,
            shape: StadiumBorder()
          )
        ),
      )
    );
  }

  void mostrarAlerta(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          title: Text("Títol de l'alerta"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Aquest és el contingut personalitzable de l'alerta."),
              FlutterLogo(size: 50.0,),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: Text("Cancel·lar")), 
            TextButton(onPressed: () => Navigator.of(context).pop(), child: Text("D'acord"))
          ],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
        );
      }
    );
  }
}
