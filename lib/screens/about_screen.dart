import 'package:flutter/material.dart';

List<Map<String, dynamic>> member = [
  {"name": "Aliyan Alfin Izzudien", "nim": 124230021},
  {"name": "Aurelia Rana Anefi", "nim": 124230026},
  {"name": "Naimatul Ulumiyah", "nim": 124230042},
];

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 0, 9, 61),
        foregroundColor: Colors.white,
        title: const Text(
          "About Us",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView.separated(
          itemBuilder: (context, index){
            return ListTile(
              leading: CircleAvatar(
                child: Text(member[index]['name'].substring(0,1)),
              ),
              title: Text("${member[index]['name']}"),
              subtitle: Text("${member[index]['nim']}"),
            );
          }, 
          separatorBuilder: (context, index)=> Divider(), 
          itemCount: member.length
        )
      ),
    );
  }
}
