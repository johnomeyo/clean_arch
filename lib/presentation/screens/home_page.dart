import 'package:crud/faetures/posts/data/models/unicorn_model.dart';
import 'package:crud/presentation/screens/edit_unicorn_page.dart';
import 'package:crud/presentation/screens/unicorn_details_page.dart';
import 'package:crud/services/crud_service.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final CrudService _crudService = CrudService();
  final TextEditingController unicornNameController = TextEditingController();
  final TextEditingController unicornColorController = TextEditingController();

  late Future<Response> _unicornsFuture;

  @override
  void initState() {
    super.initState();
    _unicornsFuture = _crudService.readAllItems();
  }

  Future<void> _refreshUnicorns() async {
    setState(() {
      _unicornsFuture = _crudService.readAllItems();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text('Add Unicorn'),
              content: Column(
                children: [
                  TextField(
                    decoration: const InputDecoration(labelText: 'Name'),
                    controller: unicornNameController,
                  ),
                  TextField(
                    decoration: const InputDecoration(labelText: 'Color'),
                    controller: unicornColorController,
                  ),
                  FilledButton.tonal(
                      onPressed: () {
                        final unicorn = Unicorn(
                          name: unicornNameController.text,
                          color: unicornColorController.text,
                        );
                        _crudService.createItem(unicorn).then((response) {
                          if (response.statusCode == 201) {
                            _refreshUnicorns();
                            Navigator.of(context).pop();
                            unicornNameController.clear();
                            unicornColorController.clear();
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Failed to add unicorn')),
                            );
                          }
                        });
                      }, child: const Text("Add Unicorn"))
                ],
              ),
            );
          },
        ),
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(
        title: const Text('Unicorns'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshUnicorns,
          ),
        ],
      ),
      body: FutureBuilder<Response>(
        future: _unicornsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData && snapshot.data!.data.isNotEmpty) {
            final unicorns = snapshot.data!.data as List;
            return ListView.builder(
              itemCount: unicorns.length,
              itemBuilder: (context, index) {
                final unicorn = Unicorn(name: unicorns[index]['name'], color: unicorns[index]['color'], id: unicorns[index]['_id']);
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    // trailing: IconButton(
                    //   icon: const Icon(Icons.delete),
                    //   onPressed: () {
                    //     _crudService.deleteItem(unicorn['_id']).then((response) {
                    //       if (response.statusCode == 200) {
                    //         _refreshUnicorns();
                    //       } else {
                    //         ScaffoldMessenger.of(context).showSnackBar(
                    //           const SnackBar(content: Text('Failed to delete unicorn')),
                    //         );
                    //       }
                    //     });
                    //   },
                    // ),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>  EditUnicornPage(unicorn: unicorn,),
                          ),
                        );
                      },
                    ),
                    leading: const Icon(Icons.star),
                    title: Text(unicorn.name),
                    subtitle: Text('Color: ${unicorn.color}'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              UnicornDetailPage(unicorn: unicorn),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          } else {
            return const Center(child: Text('No unicorns found.'));
          }
        },
      ),
    );
  }
}
