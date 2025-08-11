import 'package:crud/faetures/posts/data/models/unicorn_model.dart';
import 'package:crud/services/crud_service.dart';
import 'package:flutter/material.dart';

class EditUnicornPage extends StatefulWidget {
  final Unicorn unicorn;

  const EditUnicornPage({super.key, required this.unicorn});

  @override
  State<EditUnicornPage> createState() => _EditUnicornPageState();
}

class _EditUnicornPageState extends State<EditUnicornPage> {
  final CrudService _crudService = CrudService();
  final unicornNameController = TextEditingController();
  final unicornColorController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Pre-fill controllers with the current unicorn data
    unicornNameController.text = widget.unicorn.name;
    unicornColorController.text = widget.unicorn.color;
  }

  @override
  void dispose() {
    unicornNameController.dispose();
    unicornColorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Unicorn'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Unicorn Name'),
              controller: unicornNameController,
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(labelText: 'Unicorn Color'),
              controller: unicornColorController,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                if (widget.unicorn.id == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Unicorn ID not found.')),
                  );
                  return;
                }
                
                if (unicornColorController.text.isNotEmpty && unicornNameController.text.isNotEmpty) {
                  final updatedUnicornData = Unicorn(name: unicornNameController.text, color: unicornColorController.text);

                  try {
                    final response = await _crudService.updateItem(widget.unicorn.id!, updatedUnicornData);
                    
                    if (response.statusCode == 200) {
                      // ignore: use_build_context_synchronously
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Unicorn updated successfully')),
                      );
                      // Pop the page and return the updated unicorn
                      Navigator.of(context).pop(updatedUnicornData);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Failed to update unicorn. Status: ${response.statusCode}')),
                      );
                    }
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('An error occurred: $e')),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please fill in all fields')),
                  );
                }
              },
              child: const Text('Save Changes'),
            ),
          ],
        ),
      ),
    );
  }
}