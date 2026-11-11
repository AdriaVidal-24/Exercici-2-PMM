import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SliderScreen extends StatefulWidget {
  const SliderScreen({super.key});

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  var _valorSlider = 100.0;
  var _valorCheckBox = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sliders"),
      ),
      body: Container(
        padding: EdgeInsets.only(top: 50.0),
        child: Column(
          children: [
            _crearSlider(),
            SizedBox(height: 20.0,),
            _crearCheckBox(),
            _crearSwitch(),
            Expanded(
              child: _crearImatge(),
            )
          ]
        ),
      ),
    );
  }

  _crearSlider() {
    return Slider(
      activeColor: Colors.indigo,
      label: "Grandària de la imatge",
      divisions: 20,
      value: _valorSlider,
      min: 10,
      max: 400,
      onChanged: (_valorCheckBox) ? null : (valor) {
        setState(() {
            _valorSlider = valor;
          }
        );
      }
    );
  }

  _crearImatge() {
    return Image(
      image: NetworkImage("https://p.kindpng.com/picc/s/176-1766643_come-to-the-dart-side-flutter-custom-bottom.png"),
      width: _valorSlider,
      fit: BoxFit.contain,
    );
  }

  _crearCheckBox() {
    return CheckboxListTile(
      title: Text("Bloquejar el slider"),
      value: _valorCheckBox,
      onChanged: (estat) {
        setState(() {
            _valorCheckBox = estat!;
          }
        );
      }
    );
  }

  _crearSwitch() {
    return SwitchListTile(
      title: Text("Bloquejar el slider"),
      value: _valorCheckBox,
      onChanged: (estat) {
        setState(() {
            _valorCheckBox = estat!;
          }
        );
      }
    );
  }
}
