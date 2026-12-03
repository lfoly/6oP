import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'database.dart';
import 'formulario.dart';

class TelaPrincipal extends StatefulWidget {
  const new({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  late Database db;
  List docs = [];

  atualizarLista() {
    db = Database();
    db.inicializar();
    db.listar().then(
      (value) => {
        setState(() {
          docs = value;
        }),
      },
    );
  }

  @override
  void initState() {
    atualizarLista();
    super.initState();
  }

  void _abrirFormulario() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Formulario()),
    ).then((_) {
      setState(() {
        atualizarLista();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agenda Firebase Flutter")),
      body: ListView.builder(
        itemCount: docs.length,
        itemBuilder: ((context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              contentPadding: const EdgeInsets.only(right: 30, left: 36),
              title: Text(docs[index]['nome']),
              trailing: Text(docs[index]['email']),
              subtitle: Text(docs[index]['telefone']),
              onLongPress: () {
                db.excluir(docs[index]['id']);
                setState(() {
                  atualizarLista();
                });
              },
            ),
          );
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _abrirFormulario();
        },
        tooltip: 'Novo Contato',
        child: const Icon(Icons.add),
      ),
    );
  }
}
