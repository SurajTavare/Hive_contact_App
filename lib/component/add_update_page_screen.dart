import 'package:flutter/material.dart';

class addUpdatePage extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController numberController;
  final VoidCallback onTap;
  VoidCallback? onCancel;
  bool isUpdating;

  addUpdatePage({
    super.key,
    required this.nameController,
    required this.numberController,
    required this.onTap,
    this.onCancel,
    required this.isUpdating,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AlertDialog(
        title: Center(
          child: Text(isUpdating ? "Upadte Contact" :
          "Add Contact",
            style: Theme
                .of(context)
                .textTheme
                .titleLarge,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(hintText: "Enter Name"),
            ),
            SizedBox(height: 15),
            TextField(
              controller: numberController,
              textInputAction: TextInputAction.done,
              maxLength: 10,
              decoration: InputDecoration(hintText: "Enter Number"),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: onTap,
            child: Text(isUpdating? "Update" : "Add", style: Theme
                .of(context)
                .textTheme
                .bodyMedium),
          ),
          ElevatedButton(
            onPressed: onCancel ?? () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: Theme
                  .of(context)
                  .textTheme
                  .bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
