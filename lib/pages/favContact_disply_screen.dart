import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

class favContactPage extends StatefulWidget {
  const favContactPage({super.key});

  @override
  State<favContactPage> createState() => _favContactPageState();
}

class _favContactPageState extends State<favContactPage> {
  Box? myContacts;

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
          var allContacts = myContacts!.values.toList();
          var favContacts = allContacts.where(
                  (contact) => contact['isFav'] == true)
              .toList();
          return favContacts.isNotEmpty
              ? ListView.builder(
                  itemCount: favContacts.length,
                  itemBuilder: (context, index) {
                    var contact = favContacts[index];
                    int ogIndex= allContacts.indexOf(contact);
                    return ListTile(
                      trailing: IconButton(
                        onPressed: () {
                          myContacts!.putAt(ogIndex, {
                            "name": favContacts[index]['name'],
                            "number": favContacts[index]['number'],
                            "isFav": false,
                          });
                        },
                        icon
                        // favContacts[index]['isFav'] == false
                        //     ? Icon(Icons.star_border_outlined, size: 25)
                        : Icon(
                          Icons.star,
                          size: 25,
                          color: Colors.blue,
                        ),
                      ),
                      title: Text("${favContacts[index]['name']}"),
                      subtitle: Text("${favContacts[index]['number']}"),
                    );
                  },
                )
              : Center(
                  child: Text(
                    "No Favourite Contact Yet",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade400,
                    ),
                  ),
                );
        },
      ),
    );
  }
}
