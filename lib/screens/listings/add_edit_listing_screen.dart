import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/place_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/place.dart';

class AddEditListingScreen extends StatefulWidget {
  final Place? place;
  const AddEditListingScreen({super.key, this.place});

  @override
  State<AddEditListingScreen> createState() => _AddEditListingScreenState();
}

class _AddEditListingScreenState extends State<AddEditListingScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController categoryController;
  late TextEditingController addressController;
  late TextEditingController contactController;
  late TextEditingController descriptionController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.place?.name ?? '');
    categoryController = TextEditingController(
      text: widget.place?.category ?? '',
    );
    addressController = TextEditingController(
      text: widget.place?.address ?? '',
    );
    contactController = TextEditingController(
      text: widget.place?.contact ?? '',
    );
    descriptionController = TextEditingController(
      text: widget.place?.description ?? '',
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    categoryController.dispose();
    addressController.dispose();
    contactController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> saveListing() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = Provider.of<AuthProvider>(context, listen: false);
    final provider = Provider.of<PlaceProvider>(context, listen: false);

    final place = Place(
      id: widget.place?.id ?? '',
      name: nameController.text.trim(),
      category: categoryController.text.trim(),
      address: addressController.text.trim(),
      contact: contactController.text.trim(),
      description: descriptionController.text.trim(),
      latitude: widget.place?.latitude ?? 0,
      longitude: widget.place?.longitude ?? 0,
      createdBy:
          widget.place?.createdBy ?? auth.user!.uid, // assign current user
      timestamp: widget.place?.timestamp ?? DateTime.now(),
    );

    if (widget.place == null) {
      await provider.addPlace(place);
    } else {
      await provider.updatePlace(place);
    }

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.place != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? "Edit Listing" : "Add Listing")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Place/Service Name",
                ),
                validator: (val) => val!.isEmpty ? "Enter name" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: categoryController,
                decoration: const InputDecoration(labelText: "Category"),
                validator: (val) => val!.isEmpty ? "Enter category" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: addressController,
                decoration: const InputDecoration(labelText: "Address"),
                validator: (val) => val!.isEmpty ? "Enter address" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: contactController,
                decoration: const InputDecoration(labelText: "Contact Number"),
                keyboardType: TextInputType.phone,
                validator: (val) => val!.isEmpty ? "Enter contact" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: "Description"),
                maxLines: 3,
                validator: (val) => val!.isEmpty ? "Enter description" : null,
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: saveListing,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text(
                  "Save Listing",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
