import 'dart:async';

import 'package:flutter/material.dart';

class ListViewScreen extends StatefulWidget {
  const ListViewScreen({super.key});

  @override
  State<ListViewScreen> createState() => _ListViewScreenState();
}

class _ListViewScreenState extends State<ListViewScreen> {
  List<int> _llistaNombres = [];
  int _darrerItem = 0;
  bool _estaCarregant = false;
  ScrollController _scrollController = new ScrollController();

  @override
  void dispose() {
    // TODO: implement dispose
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _carregaNou();
    _scrollController.addListener(() {
        print(_scrollController.position.pixels);
        if (_scrollController.position.atEdge) {
          if (_scrollController.position.pixels == 0) {
            print("Scroll al principi.");
          }
          else {
            print("Scroll al final.");
            // _carregaNou();
            fetchData();
          }
        }
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Llistes"),
      ),
      body: Stack(
        children: [
          _crearLlistes(),
          _crearLoading(),
        ]),  
    );
  }

  Widget _crearLlistes() {
    return RefreshIndicator(
      onRefresh: obtenirPagina,
      child: ListView.builder(
        controller: _scrollController,
        itemCount: _llistaNombres.length,
        itemBuilder: (BuildContext context, int index) {
          return FadeInImage(
            placeholder: AssetImage('assets/jar-loading.gif'),
            image: NetworkImage("https://picsum.photos/id/${_llistaNombres[index]}/200/300")
          );
        }
      ),
    );
  }

  void _carregaNou() {
    for (int i = 0; i < 5; i++) {
      _llistaNombres.add(_darrerItem);
      _darrerItem++;
    }
    setState(()  {});
  }

  Future<void> fetchData() async{
    if (_estaCarregant) return;
    _estaCarregant = true;
    setState(()  { });
    final duration = new Duration(seconds: 2);
    Timer(duration, peticioHTTP);
  }

  void peticioHTTP() {
    _estaCarregant = false;
    _carregaNou();
    _scrollController.animateTo(
      _scrollController.position.pixels + 100,
      duration: Duration(milliseconds: 250),
      curve: Curves.fastOutSlowIn
    );
  }

  _crearLoading() {
    if (_estaCarregant) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator()
            ],
          ),
          SizedBox(height: 15.0)
        ],
      );
    }
    else {
      return Container();
    }
  }

  Future<Null> obtenirPagina() async{
    final duration = new Duration(seconds: 2);
    new Timer(duration, () {
        // Purgam la llista de nombres
        _llistaNombres.clear();
        _darrerItem++;
        _carregaNou();
      }
    );
    return Future.delayed(duration);
  }
}
