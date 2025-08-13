import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

import '../component/add_update_page_screen.dart';

class contactListPage extends StatefulWidget {
  const contactListPage({super.key});

  @override
  State<contactListPage> createState() => _contactListPageState();
}

class _contactListPageState extends State<contactListPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  Box? myContacts;

  void addContact() {
    myContacts!.add({
      "name": nameController.text,
      "number": numberController.text,
      "isFav": false,
    });
  }

  bool validation({required String name, required String number}) {
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          width: 330,
          backgroundColor: Colors.red,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.warning_rounded),
              SizedBox(width: 10),
              Text(" Please Enter Name", style: TextStyle(fontSize: 15)),
            ],
          ),
        ),
      );
      return false;
    }
    if (number.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          width: 330,
          backgroundColor: Colors.red,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.warning_rounded),
              SizedBox(width: 10),
              Text(
                "Number should have 10 Digits",
                style: TextStyle(fontSize: 15),
              ),
            ],
          ),
        ),
      );
      return false;
    }
    return true;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    myContacts = Hive.box("contacts");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: myContacts!.listenable(),
        builder: (context, box, _) {
          return box.length != 0
              ? ListView.builder(
                  itemCount: box.length,
                  itemBuilder: (context, index) {
                    final Map<dynamic, dynamic> contact = box.getAt(index);
                    return Card(
                      elevation: 5,
                      color: Colors.grey.shade300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ListTile(
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () {
                                nameController.text = contact['name'];
                                numberController.text = contact['number'];
                                myContacts!.putAt(index, {
                                  "name": nameController.text,
                                  "number": numberController.text,
                                  "isFav": true,
                                });
                                nameController.clear();
                                numberController.clear();
                              },
                              icon: contact['isFav'] == false
                                  ? Icon(Icons.star_border_outlined, size: 25)
                                  : Icon(
                                      Icons.star,
                                      size: 25,
                                      color: Colors.blue,
                                    ),
                            ),
                            IconButton(
                              onPressed: () {
                                nameController.text = contact['name'];
                                numberController.text = contact['number'];
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => addUpdatePage(
                                      isUpdating: true,
                                      nameController: nameController,
                                      numberController: numberController,
                                      onTap: () {
                                        var contact= myContacts!.getAt(index);
                                        var isFav=contact['isFav'];
                                        if (validation(
                                          name: nameController.text,
                                          number: numberController.text,
                                        )) {
                                          myContacts!.putAt(index, {
                                            "name": nameController.text,
                                            "number": numberController.text,
                                            "isFav": isFav,
                                          });
                                          nameController.clear();
                                          numberController.clear();
                                          Navigator.pop(context);
                                        }
                                      },
                                      onCancel: () {
                                        nameController.clear();
                                        numberController.clear();
                                        Navigator.pop(context);
                                      },
                                    ),
                                  ),
                                );
                              },
                              icon: Icon(Icons.edit, color: Colors.green),
                            ),
                            IconButton(
                              onPressed: () {
                                myContacts!.deleteAt(index);
                              },
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                        title: Text("${contact['name']}"),
                        subtitle: Text("${contact['number']}"),
                      ),
                    );
                  },
                )
              : Center(
                  child: Text(
                    "No Contact Yet",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade400,
                    ),
                  ),
                );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return addUpdatePage(
                  isUpdating: false,
                  nameController: nameController,
                  numberController: numberController,
                  onTap: () {
                    if (validation(
                      name: nameController.text,
                      number: numberController.text,
                    )) {
                      addContact();
                      Navigator.pop(context);
                      numberController.clear();
                      nameController.clear();
                    }
                  },
                  onCancel: () {
                    Navigator.pop(context);
                    numberController.clear();
                    nameController.clear();
                  },
                );
              },
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
