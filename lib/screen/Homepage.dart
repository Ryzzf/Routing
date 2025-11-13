import 'package:flutter/material.dart';
import 'package:routing/model/makanan.dart';
import 'package:routing/screen/halamandetail.dart';

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    var menus = Makanan();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Menu Makanan"),
        backgroundColor: Colors.orangeAccent,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: menus.menu.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 3,
            child: InkWell(
              hoverColor: const Color.fromARGB(255, 140, 140, 140),
              splashColor: const Color.fromARGB(255, 0, 0, 0),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HalamanDetail(
                      menu: menus.menu[index],
                      harga: menus.harga[index],
                    ),
                  ),
                );
              },
              child: ListTile(
                leading: const Icon(
                  Icons.restaurant_menu,
                  color: Colors.deepOrange,
                ),
                title: Text(
                  menus.menu[index],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Rp ${menus.harga[index]}'),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
