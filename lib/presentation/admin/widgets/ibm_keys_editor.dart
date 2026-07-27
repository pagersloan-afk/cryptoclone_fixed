import 'package:ecommerce_app/presentation/admin/common/readable_field.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class IBMKeysEditor extends StatefulWidget {
  const IBMKeysEditor({super.key});

  @override
  State<IBMKeysEditor> createState() => _IBMKeysEditorState();
}

class _IBMKeysEditorState extends State<IBMKeysEditor> {
  final keyControllers = List.generate(5, (_) => TextEditingController());

  @override
  void initState() {
    super.initState();
    FirebaseFirestore.instance
        .collection('SystemConfig')
        .doc('ibmKeys')
        .get()
        .then((doc) {
          if (doc.exists) {
            final keys = List<String>.from(doc['keys'] ?? []);
            for (int i = 0; i < keys.length && i < 5; i++) {
              keyControllers[i].text = keys[i];
            }
          }
        });
  }

  Future<void> saveKeys() async {
    final keys = keyControllers
        .map((c) => c.text.trim())
        .where((k) => k.isNotEmpty)
        .toList();

    await FirebaseFirestore.instance
        .collection('SystemConfig')
        .doc('ibmKeys')
        .set({'keys': keys});

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('IBM Keys updated')));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'IBM Product Keys',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 12),
          ...List.generate(5, (i) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ReadableField(
                controller: keyControllers[i],
                label: 'Key ${i + 1}',
              ),
            );
          }),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: saveKeys, child: const Text('Save Keys')),
        ],
      ),
    );
  }
}
