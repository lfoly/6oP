import 'package:material_ui/material_ui.dart';
import 'contato.dart';
import 'database.dart';

class Formulario extends StatefulWidget {
  const new({super.key});

  @override
  State<Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<Formulario> {
  final Database db = Database();
  TextEditingController nomeCtrl = TextEditingController();
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController telefoneCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dados do Contato")),
      body: Container(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              controller: nomeCtrl,
              decoration: const InputDecoration(labelText: "Nome"),
            ),
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: telefoneCtrl,
              decoration: const InputDecoration(labelText: "Telefone"),
            ),
            ElevatedButton(
              onPressed: () {
                Database db = Database();
                db.incluir(
                  Contato(
                    nome: nomeCtrl.text,
                    email: emailCtrl.text,
                    telefone: telefoneCtrl.text,
                  ),
                );
               Navigator.pop(context);
              },
              child: Text("Gravar"),
            ),
          ],
        ),
      ),
    );
  }
}
