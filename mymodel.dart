import 'package:flutter/material.dart';

class MyModel extends StatelessWidget {
  var list;
  MyModel({required this.list});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(list[index]["name"] ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(list[index]["realname"] ),
              Text(list[index]["team"] ),
              Text(list[index]["firstappearance"] ),
              Text(list[index]["createdby"] ),
              Text(list[index]["publisher"] ),
              Image.network(
                list[index]["imageurl"] ??
                    "https://www.simplifiedcoding.net/demos/marvel/captainamerica.jpg",
              ),
              Text(list[index]["bio"] ),
            ],
          ),
        );
      },
    );
  }
}
