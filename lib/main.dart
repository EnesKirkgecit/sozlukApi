import 'package:flutter/material.dart';
import 'models/kelime.dart';
import 'services/api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Sözlük",
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  List<Kelime> kelimeler = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    kelimeler = await ApiService.getKelimeler();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("📚 Sözlük"),
        centerTitle: true,
        elevation: 2,
      ),

      body: kelimeler.isEmpty
          ? const Center(child: Text("Veri yok 😢"))
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: kelimeler.length,
              itemBuilder: (context, index) {
                var k = kelimeler[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 5,
                        color: Colors.grey.shade300,
                      )
                    ],
                  ),
                  child: ListTile(
                    title: Text(
                      k.ad,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    subtitle: Text(
                      "${k.anlam}\n${k.cumle}",
                      style: const TextStyle(color: Colors.grey),
                    ),

                    isThreeLine: true,

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.indigo),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => EditKelimeDialog(
                                kelime: k,
                                onUpdated: loadData,
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            await ApiService.deleteKelime(k.id!);
                            loadData();
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.indigo,
        icon: const Icon(Icons.add),
        label: const Text("Kelime Ekle"),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AddKelimeDialog(onAdded: loadData),
          );
        },
      ),
    );
  }
}

// ADD
class AddKelimeDialog extends StatefulWidget {
  final Function onAdded;

  const AddKelimeDialog({super.key, required this.onAdded});

  @override
  State<AddKelimeDialog> createState() => _AddKelimeDialogState();
}

class _AddKelimeDialogState extends State<AddKelimeDialog> {
  final adController = TextEditingController();
  final anlamController = TextEditingController();
  final cumleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Yeni Kelime"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: adController, decoration: const InputDecoration(labelText: "Kelime")),
          TextField(controller: anlamController, decoration: const InputDecoration(labelText: "Anlam")),
          TextField(controller: cumleController, decoration: const InputDecoration(labelText: "Cümle")),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("İptal")),
        ElevatedButton(
          onPressed: () async {
            await ApiService.addKelime(
              Kelime(
                ad: adController.text,
                anlam: anlamController.text,
                cumle: cumleController.text,
              ),
            );
            widget.onAdded();
            Navigator.pop(context);
          },
          child: const Text("Kaydet"),
        ),
      ],
    );
  }
}

// EDIT
class EditKelimeDialog extends StatefulWidget {
  final Kelime kelime;
  final Function onUpdated;

  const EditKelimeDialog({super.key, required this.kelime, required this.onUpdated});

  @override
  State<EditKelimeDialog> createState() => _EditKelimeDialogState();
}

class _EditKelimeDialogState extends State<EditKelimeDialog> {
  late TextEditingController adController;
  late TextEditingController anlamController;
  late TextEditingController cumleController;

  @override
  void initState() {
    super.initState();
    adController = TextEditingController(text: widget.kelime.ad);
    anlamController = TextEditingController(text: widget.kelime.anlam);
    cumleController = TextEditingController(text: widget.kelime.cumle);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Düzenle"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: adController),
          TextField(controller: anlamController),
          TextField(controller: cumleController),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("İptal")),
        ElevatedButton(
          onPressed: () async {
            await ApiService.updateKelime(
              Kelime(
                id: widget.kelime.id,
                ad: adController.text,
                anlam: anlamController.text,
                cumle: cumleController.text,
              ),
            );
            widget.onUpdated();
            Navigator.pop(context);
          },
          child: const Text("Güncelle"),
        ),
      ],
    );
  }
}