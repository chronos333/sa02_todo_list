import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: TodoListView()));
}

class TodoListView extends StatefulWidget {
  const TodoListView({super.key});

  @override
  State<TodoListView> createState() => _TodoListViewState();
}

class _TodoListViewState extends State<TodoListView> {
  final TextEditingController _tarefasController = TextEditingController();

  final List<Map<String, dynamic>> _tarefas = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lista de Tarefas"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            TextField(
              controller: _tarefasController,
              decoration: InputDecoration(labelText: "Digite uma Tarefa..."),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _adicionarTarefa,
              child: Text("Adicionar Tarefa"),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _tarefas.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      _tarefas[index]["titulo"],
                      style: TextStyle(
                        decoration: _tarefas[index]["concluida"]
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    leading: Checkbox(
                      value: _tarefas[index]["concluida"],
                      onChanged: (bool? valor) {
                        setState(() {
                          _tarefas[index]["concluida"] = valor!;
                        });
                      },
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () => _deletarTarefa(index),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _adicionarTarefa() {
    if (_tarefasController.text.trim().isNotEmpty) {
      setState(() {
        _tarefas.add({
          "titulo": _tarefasController.text.trim(),
          "concluida": false,
        });
      });

      _tarefasController.clear(); // limpa o input
    }
  }

  void _deletarTarefa(int index) {
    setState(() {
      _tarefas.removeAt(index);
    });
  }
}
