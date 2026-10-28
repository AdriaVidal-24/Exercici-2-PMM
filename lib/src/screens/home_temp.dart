import 'package:flutter/material.dart';

class HomePageTemp extends StatelessWidget
{
  final elements = ['Element 1', 'Element 2', 'Element 3', 'Element 4'];

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(title: Text('Components Temp')),
      body: ListView(children: _crearElementsCurt()),
    );
  }

  List<Widget> _crearElements()
  {
    List<Widget> llista = [];
    for (String element in elements)
    {
      final tempWidget = ListTile(title: Text(element));
      llista.add(tempWidget);
      llista.add(Divider());
    }
    return llista;
  }

  List<Widget> _crearElementsCurt()
  {
    var widgets = elements.map((element)
      {
        return Column(
          children: [
            ListTile(
              leading: Icon(Icons.flutter_dash),
              title: Text(element),
              subtitle: Text("Texte"),
              trailing: Icon(Icons.ice_skating),
              onTap: () {
                print("S'ha premut el botó!");
              },
            ),
            Divider(),
          ],
        );
      }
    );

    return widgets.toList();
  }
}
