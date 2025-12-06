import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyShop Mini',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        useMaterial3: true,
        fontFamily: 'Segoe UI',
      ),
      home: const HomeScreenUltra(),
    );
  }
}

// --- DATA DUMMY (Gambar pakai link Pexels yang stabil) ---
final Map<String, List<Map<String, String>>> appData = {
  'Makanan': [
    {
      'name': 'Burger King Premium',
      'price': 'Rp 45.000',
      'image': 'https://images.pexels.com/photos/1639557/pexels-photo-1639557.jpeg?auto=compress&cs=tinysrgb&w=600',
      'desc': 'Daging sapi wagyu pilihan dengan keju cheddar meleleh, saus spesial rahasia koki, dan sayuran organik segar yang dipetik langsung dari kebun hidroponik. Disajikan dengan roti brioche yang lembut dan hangat.'
    },
    {
      'name': 'Nasi Goreng Spesial',
      'price': 'Rp 25.000',
      'image': 'https://images.pexels.com/photos/3926124/pexels-photo-3926124.jpeg?auto=compress&cs=tinysrgb&w=600',
      'desc': 'Resep warisan nusantara dengan toping ayam suwir, telur mata sapi setengah matang, kerupuk udang renyah, dan acar segar sebagai pelengkap kenikmatan.'
    },
    {
      'name': 'Pizza Pepperoni',
      'price': 'Rp 90.000',
      'image': 'https://images.pexels.com/photos/315755/pexels-photo-315755.jpeg?auto=compress&cs=tinysrgb&w=600',
      'desc': 'Pizza tipis ala Italia yang dipanggang dalam tungku kayu tradisional, dengan topping pepperoni sapi berlimpah dan keju mozzarella yang lumer di mulut.'
    },
  ],
  'Minuman': [
    {
      'name': 'Caramel Macchiato',
      'price': 'Rp 28.000',
      'image': 'https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg?auto=compress&cs=tinysrgb&w=600',
      'desc': 'Perpaduan sempurna antara espresso robusta yang kuat, susu segar yang di-steam lembut, dan sirup karamel manis yang pas untuk menemani harimu.'
    },
    {
      'name': 'Fresh Orange Juice',
      'price': 'Rp 15.000',
      'image': 'https://images.pexels.com/photos/1337825/pexels-photo-1337825.jpeg?auto=compress&cs=tinysrgb&w=600',
      'desc': 'Perasan jeruk asli 100% tanpa tambahan gula, air, dan pengawet. Kaya akan vitamin C untuk menjaga daya tahan tubuh.'
    },
  ],
  'Elektronik': [
    {
      'name': 'MacBook Pro M2',
      'price': 'Rp 21.000.000',
      'image': 'https://images.pexels.com/photos/18105/pexels-photo.jpg?auto=compress&cs=tinysrgb&w=600',
      'desc': 'Laptop performa tinggi dengan chip M2 terbaru untuk profesional kreatif. Layar Retina Display yang memukau dan baterai tahan hingga 20 jam.'
    },
    {
      'name': 'iPhone 15 Pro',
      'price': 'Rp 18.500.000',
      'image': 'https://images.pexels.com/photos/788946/pexels-photo-788946.jpeg?auto=compress&cs=tinysrgb&w=600',
      'desc': 'Smartphone dengan desain titanium yang ringan namun kuat. Dilengkapi sistem kamera tercanggih untuk hasil foto dan video profesional.'
    },
  ],
};

// --- 1. HOME SCREEN ---
class HomeScreenUltra extends StatelessWidget {
  const HomeScreenUltra({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: const Text(
                "Jelajahi Kategori",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildCategoryChip(context, Icons.fastfood_rounded, "Makanan", Colors.orange),
                  _buildCategoryChip(context, Icons.local_cafe_rounded, "Minuman", Colors.brown),
                  _buildCategoryChip(context, Icons.devices_other_rounded, "Elektronik", Colors.blueAccent),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: const Text(
                "Sedang Populer 🔥",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              height: 240,
              child: ListView(
                physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 24, right: 10),
                children: [
                  _buildPopularCard(context, "Burger King", "Rp 45.000", appData['Makanan']![0]),
                  _buildPopularCard(context, "MacBook Pro", "Rp 21.000.000", appData['Elektronik']![0]),
                  _buildPopularCard(context, "Caramel Latte", "Rp 28.000", appData['Minuman']![0]),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF3F51B5),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        gradient: LinearGradient(
          colors: [Color(0xFF3949AB), Color(0xFF5C6BC0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))
        ]
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("MyShop Mini", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              const Spacer(),
              const Text("Halo, Reza!", style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              const Text("Temukan barang favoritmu hari ini.", style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(BuildContext context, IconData icon, String label, Color color) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => ProductListScreen(categoryName: label)));
      },
      child: Column(
        children: [
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: color.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))
              ]
            ),
            child: Icon(icon, color: color, size: 30),
          ),
          const SizedBox(height: 10),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Colors.black54)),
        ],
      ),
    );
  }

  Widget _buildPopularCard(BuildContext context, String name, String price, Map<String, String> data) {
    return GestureDetector(
      onTap: () {
         Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(product: data)));
      },
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 16, bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))
          ]
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Hero( 
                tag: data['name']!,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.network(
                    data['image']!,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, _, __) => Container(
                      color: Colors.grey[300], 
                      child: const Center(child: Icon(Icons.broken_image, color: Colors.grey))
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1),
                  const SizedBox(height: 4),
                  Text(price, style: const TextStyle(color: Color(0xFF3F51B5), fontWeight: FontWeight.bold)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// --- 2. PRODUCT LIST SCREEN ---
class ProductListScreen extends StatelessWidget {
  final String categoryName;
  const ProductListScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final products = appData[categoryName] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName, style: const TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: products.isEmpty 
        ? const Center(child: Text("Kosong")) 
        : GridView.builder(
            padding: const EdgeInsets.all(20),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.7, 
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final item = products[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(product: item)));
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, spreadRadius: 1)
                    ]
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Hero( 
                          tag: item['name']!,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                            child: Image.network(
                              item['image']!,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (ctx, _, __) => Container(
                                color: Colors.grey[200], 
                                child: const Center(child: Icon(Icons.image, color: Colors.grey))
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(item['name']!, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 2),
                              const SizedBox(height: 5),
                              Text(item['price']!, style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          ),
    );
  }
}

// --- 3. PRODUCT DETAIL SCREEN (UPDATED: Draggable Sheet) ---
class ProductDetailScreen extends StatelessWidget {
  final Map<String, String> product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Gambar Background Full Screen
          // Jadi kalau sheet ditarik ke bawah, gambar tetap kelihatan full
          Positioned.fill(
            child: Hero(
              tag: product['name']!,
              child: Image.network(
                product['image']!,
                fit: BoxFit.cover,
                errorBuilder: (ctx, _, __) => const Center(child: Icon(Icons.broken_image, size: 50)),
              ),
            ),
          ),
          
          // 2. Tombol Back
          Positioned(
            top: 50, left: 20,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),

          // 3. Draggable Scrollable Sheet (Fitur Tarik Atas Bawah)
          DraggableScrollableSheet(
            initialChildSize: 0.55, // Awal muncul segini (setengah lebih dikit)
            minChildSize: 0.4,      // Bisa ditarik ke bawah sampai segini biar gambar lega
            maxChildSize: 0.9,      // Bisa ditarik full ke atas buat baca deskripsi
            builder: (BuildContext context, ScrollController scrollController) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, -5))]
                ),
                child: ListView(
                  controller: scrollController, // Wajib pasang controller ini
                  padding: EdgeInsets.zero,
                  children: [
                     // Indikator Garis (Handle Bar)
                     Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)))),
                     const SizedBox(height: 30),
                     
                     // Header Nama & Harga
                     Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Expanded(
                           child: Text(product['name']!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, height: 1.1)),
                         ),
                         const SizedBox(width: 10),
                         Text(product['price']!, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo)),
                       ],
                     ),
                     const SizedBox(height: 25),
                     
                     // Deskripsi
                     const Text("Deskripsi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                     const SizedBox(height: 10),
                     Text(
                       product['desc']!,
                       style: const TextStyle(color: Colors.black54, height: 1.6, fontSize: 15),
                     ),
                     
                     // Spacer supaya teks paling bawah gak ketutupan tombol Beli
                     const SizedBox(height: 100), 
                  ],
                ),
              );
            },
          ),
        ],
      ),
      // Tombol Beli Melayang
      floatingActionButton: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        height: 55,
        child: FloatingActionButton.extended(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Berhasil dimasukkan keranjang!")));
          },
          backgroundColor: const Color(0xFF3F51B5),
          label: const Text("Beli Sekarang", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
          elevation: 5,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}