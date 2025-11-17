import 'package:flutter/material.dart';
import 'package:tugasliimaaa/detail_page.dart';
import 'package:tugasliimaaa/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Makanan',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> books = [
      {
        'judul': 'Mie Ayam',
        'gambar': 'assets/mie.jpg',
        'deskripsi': 'Mie ayam adalah hidangan khas Indonesia yang terbuat dari mi gandum yang dibumbui dengan potongan daging ayam. Hidangan ini banyak terpengaruh dengan teknik penyajian kuliner yang digunakan dalam hidangan Tionghoa. Di Indonesia, mi ayam merupakan hidangan Tionghoa-Indonesia yang sangat terkenal.'
      },
      {
        'judul': 'Mochi',
        'gambar': 'assets/moci.jpg',
        'deskripsi': 'Mochi adalah kue Jepang yang terbuat dari beras ketan, ditumbuk sehingga lembut dan lengket, kemudian dibentuk menjadi bulat. Di Jepang, kue ini sering dibuat dan dimakan pada saat perayaan tradisional mochitsuki atau perayaan tahun baru Jepang. Kue ini dijual dan dapat diperoleh dengan mudah di toko-toko kue.'
      },
      {
        'judul': 'Sate',
        'gambar': 'assets/sate.jpg',
        'deskripsi': 'Sate adalah makanan yang terbuat dari daging yang dipotong kecil dan ditusuk sedemikian rupa dengan tusuk lidi tulang dari daun kelapa atau bambu, kemudian dipanggang menggunakan bara arang kayu. Sate disajikan dengan berbagai macam bumbu yang bergantung pada variasi resep sate.'
      },
      {
        'judul': 'Dimsum',
        'gambar': 'assets/dim.jpg',
        'deskripsi': 'Dimsum adalah istilah dari bahasa Kanton yang berarti "makanan kecil". Biasanya dimsum dimakan sebagai sarapan atau sarapan siang. Namun karena makanan ini populer di dunia dari Hong Kong, maka istilah dimsum lebih populer dibandingkan dianxin.'
      },
      {
        'judul': 'Bubur',
        'gambar': 'assets/bbubur.jpg',
        'deskripsi': 'Bubur ayam atau umum pula disebut buryam adalah salah satu jenis makanan dari Indonesia. Bubur nasi adalah beras yang dimasak dengan air yang banyak sehingga memiliki tekstur yang lembut dan berair. Bubur biasanya disajikan dalam suhu panas atau hangat.'
      },
    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 155, 165, 95),
      appBar: AppBar(title: Text('Daftar Makanan'), backgroundColor: const Color.fromARGB(255, 247, 237, 101), centerTitle: true),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          return ListTile(
            title: Text(book['judul']!),
            trailing: Icon(Icons.arrow_right),
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context)=> DetailPage(
                    judul: book['judul']!,
                    gambar: book['gambar']!,
                    deskripsi: book['deskripsi']!,
                  ),
                )
              );
            },
          );
        },
      ),
    );
  }
}
