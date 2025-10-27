import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class GroupFormScreen extends StatefulWidget {
  const GroupFormScreen({super.key});

  @override
  State<GroupFormScreen> createState() => _GroupFormScreenState();
}

class _GroupFormScreenState extends State<GroupFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _typeController = TextEditingController();
  final FirestoreService _firestoreService = FirestoreService();

  Future<void> _saveGroup() async {
    if (_formKey.currentState!.validate()) {
      await _firestoreService.addGroup(
        _nameController.text.trim(),
        _typeController.text.trim(),
      );

      setState(() {
        _nameController.clear();
        _typeController.clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Group saved successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Group Name'),
                validator: (value) => value == null || value.isEmpty
                    ? 'Enter a group name'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _typeController,
                decoration: const InputDecoration(labelText: 'Group Type'),
                validator: (value) => value == null || value.isEmpty
                    ? 'Enter a group type'
                    : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _saveGroup,
                icon: const Icon(Icons.save), // 👈 your icon
                label: const Text('Save'), // 👈 button text
              )
            ],
          ),
        ),
      ),
    );
  }
}
