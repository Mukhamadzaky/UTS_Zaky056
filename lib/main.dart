import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShop Mini',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
      ),
      home: const DashboardPage(), // Mulai dari Dashboard
    );
  }
}

// Model Produk
class Product {
  final String name;
  final double price;
  final IconData icon;
  final String description;
  final String category; // Menambahkan kategori

  Product({
    required this.name,
    required this.price,
    required this.icon,
    this.description = 'Deskripsi produk akan segera hadir.',
    required this.category,
  });
}

// Model Mahasiswa
class Student {
  String name; // Diubah menjadi mutable
  String nim;  // Diubah menjadi mutable
  String major; // Diubah menjadi mutable
  String email; // Menambahkan data tambahan

  Student({
    required this.name,
    required this.nim,
    required this.major,
    this.email = 'email@example.com',
  });
}

// Model Kontak
class Contact {
  final String name;
  final String phone;
  final String status;

  Contact({
    required this.name,
    required this.phone,
    required this.status,
  });
}

// Data Produk (Lebih banyak dan bervariatif)
final List<Product> allProducts = [
  // Elektronik
  Product(name: 'Laptop Gaming', price: 18000000, icon: Icons.laptop_mac, description: 'Laptop performa tinggi untuk gaming dan kerja.', category: 'Elektronik'),
  Product(name: 'Smartphone Pro', price: 12000000, icon: Icons.phone_iphone, description: 'Smartphone flagship dengan kamera 108MP.', category: 'Elektronik'),
  Product(name: 'Tablet 10"', price: 5000000, icon: Icons.tablet_mac, description: 'Tablet untuk hiburan dan produktivitas.', category: 'Elektronik'),
  Product(name: 'Smartwatch', price: 3000000, icon: Icons.watch, description: 'Smartwatch dengan fitur kesehatan.', category: 'Elektronik'),
  Product(name: 'Headphone Wireless', price: 2000000, icon: Icons.headphones, description: 'Headphone dengan noise cancellation.', category: 'Elektronik'),
  Product(name: 'Speaker Bluetooth', price: 1500000, icon: Icons.speaker_group, description: 'Speaker portabel dengan suara berkualitas.', category: 'Elektronik'),
  Product(name: 'Kamera Mirrorless', price: 15000000, icon: Icons.camera_alt, description: 'Kamera untuk fotografi dan videografi.', category: 'Elektronik'),
  Product(name: 'Drone FPV', price: 10000000, icon: Icons.airplanemode_active, description: 'Drone untuk perekaman udara.', category: 'Elektronik'),
  // Makanan
  Product(name: 'Nasi Goreng Spesial', price: 25000, icon: Icons.rice_bowl, description: 'Nasi goreng dengan telur, ayam, dan sayur.', category: 'Makanan'),
  Product(name: 'Bakso Urat', price: 20000, icon: Icons.local_dining, description: 'Bakso besar dengan urat dan kuah gurih.', category: 'Makanan'),
  Product(name: 'Sate Ayam', price: 30000, icon: Icons.local_fire_department, description: 'Sate ayam dengan bumbu kacang.', category: 'Makanan'),
  Product(name: 'Soto Ayam', price: 18000, icon: Icons.soup_kitchen, description: 'Soto ayam dengan kuah kuning dan sambal.', category: 'Makanan'),
  Product(name: 'Rendang Daging', price: 40000, icon: Icons.food_bank, description: 'Rendang daging sapi khas Padang.', category: 'Makanan'),
  Product(name: 'Gado-Gado', price: 22000, icon: Icons.eco, description: 'Gado-gado dengan sayur segar dan bumbu kacang.', category: 'Makanan'),
  Product(name: 'Martabak Manis', price: 25000, icon: Icons.icecream, description: 'Martabak manis dengan berbagai topping.', category: 'Makanan'),
  Product(name: 'Burger Spesial', price: 35000, icon: Icons.lunch_dining, description: 'Burger besar dengan daging sapi dan keju.', category: 'Makanan'),
  // Minuman
  Product(name: 'Es Kopi Susu', price: 15000, icon: Icons.local_cafe, description: 'Kopi susu dingin yang segar.', category: 'Minuman'),
  Product(name: 'Jus Alpukat', price: 12000, icon: Icons.local_drink, description: 'Jus alpukat dengan susu kental manis.', category: 'Minuman'),
  Product(name: 'Smoothies Mangga', price: 18000, icon: Icons.liquor, description: 'Smoothies mangga segar.', category: 'Minuman'),
  Product(name: 'Teh Tarik', price: 8000, icon: Icons.local_bar, description: 'Teh tarik hangat atau dingin.', category: 'Minuman'),
  Product(name: 'Air Mineral', price: 5000, icon: Icons.water_drop, description: 'Air mineral dalam kemasan.', category: 'Minuman'),
  Product(name: 'Es Krim Soda', price: 20000, icon: Icons.icecream, description: 'Es krim soda rasa buah.', category: 'Minuman'),
  // Fashion
  Product(name: 'Kemeja Pria', price: 150000, icon: Icons.checkroom, description: 'Kemeja lengan panjang, bahan katun.', category: 'Fashion'),
  Product(name: 'Dress Wanita', price: 250000, icon: Icons.checkroom, description: 'Dress casual untuk acara santai.', category: 'Fashion'),
  Product(name: 'Sepatu Olahraga', price: 400000, icon: Icons.sports, description: 'Sepatu running nyaman.', category: 'Fashion'),
  Product(name: 'Tas Ransel', price: 300000, icon: Icons.backpack, description: 'Tas ransel besar untuk sekolah/kuliah.', category: 'Fashion'),
  Product(name: 'Topi Snapback', price: 100000, icon: Icons.accessibility_new, description: 'Topi snapback model terbaru.', category: 'Fashion'),
  // Buku
  Product(name: 'Buku Fiksi', price: 120000, icon: Icons.menu_book, description: 'Novel fiksi terlaris.', category: 'Buku'),
  Product(name: 'Buku Non-Fiksi', price: 150000, icon: Icons.book, description: 'Buku pengembangan diri.', category: 'Buku'),
  Product(name: 'Kamus Bahasa', price: 200000, icon: Icons.book, description: 'Kamus Bahasa Indonesia - Inggris.', category: 'Buku'),
];

// Data Mahasiswa
Student studentInfo = Student( // Diubah menjadi mutable variable
  name: 'Mukhamad Zaky',
  nim: '231080200056',
  major: 'Informatika',
  email: 'mukzaky@example.com',
);

// Data Kontak
final List<Contact> contactList = [
  Contact(name: 'Febri', phone: '0812-3456-7890', status: 'Online'),
  Contact(name: 'Gavril', phone: '0823-4567-8901', status: 'Offline'),
  Contact(name: 'Bimas', phone: '0834-5678-9012', status: 'Away'),
  Contact(name: 'Bagas', phone: '0834-5658-9212', status: 'Away'),
  Contact(name: 'Irfan', phone: '0834-5678-9013', status: 'Online'),
  Contact(name: 'Yogi', phone: '0834-5678-9014', status: 'Away'),
  Contact(name: 'Ani', phone: '0813-1111-2222', status: 'Online'),
  Contact(name: 'Sari', phone: '0813-3333-4444', status: 'Offline'),
];

// Halaman Dashboard (Home)
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil 4 produk terbaru untuk ditampilkan di dashboard
    final recentProducts = allProducts.take(4).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ringkasan Profil di Dashboard
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.grey,
                            child: Icon(Icons.person, size: 30),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  studentInfo.name,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  'NIM: ${studentInfo.nim}',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                          // Tombol untuk pindah ke halaman profil
                          IconButton(
                            icon: const Icon(Icons.person),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const ProfilePage()),
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Jurusan: ${studentInfo.major}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Produk Terbaru di Dashboard
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Produk Terbaru',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  TextButton(
                    onPressed: () {
                      // Pindah ke halaman kategori untuk melihat semua produk
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CategoryPage()),
                      );
                    },
                    child: const Text('Lihat Semua'),
                  ),
                ],
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemCount: recentProducts.length,
              itemBuilder: (context, idx) {
                final prod = recentProducts[idx];
                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailPage(product: prod),
                        ),
                      );
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(60),
                          ),
                          child: Icon(prod.icon, size: 48, color: Theme.of(context).colorScheme.primary),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          prod.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Rp ${prod.price.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Tombol Akses Cepat ke Halaman Lain
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Menu',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _buildMenuCard(
                        context,
                        title: 'Profil',
                        icon: Icons.person,
                        color: Colors.blue,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ProfilePage()),
                        ),
                      ),
                      _buildMenuCard(
                        context,
                        title: 'Kategori',
                        icon: Icons.category,
                        color: Colors.green,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const CategoryPage()),
                        ),
                      ),
                      _buildMenuCard(
                        context,
                        title: 'Kontak',
                        icon: Icons.contacts,
                        color: Colors.orange,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ContactPage()),
                        ),
                      ),
                      _buildMenuCard(
                        context,
                        title: 'Edit Profil',
                        icon: Icons.edit,
                        color: Colors.purple,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const EditProfilePage()),
                        ),
                      ),
                      _buildMenuCard(
                        context,
                        title: 'Tentang Kami',
                        icon: Icons.info,
                        color: Colors.teal,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const AboutUsPage()),
                        ),
                      ),
                      _buildMenuCard(
                        context,
                        title: 'Akun',
                        icon: Icons.login,
                        color: Colors.red,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginPage()),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, {required String title, required IconData icon, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          width: (MediaQuery.of(context).size.width - 88) / 3, // 3 kolom dengan padding
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(60),
                ),
                child: Icon(icon, size: 36, color: color),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Halaman Profil
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Avatar dan Info Utama
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.grey,
                      child: Icon(Icons.person, size: 50),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      studentInfo.name,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'NIM: ${studentInfo.nim}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      'Jurusan: ${studentInfo.major}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      studentInfo.email,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Tombol Lihat Detail (sekarang menampilkan snackbar)
            FilledButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Detail mahasiswa ditampilkan')),
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Lihat Detail', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman Edit Profil
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController _nameController;
  late TextEditingController _nimController;
  late TextEditingController _majorController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller dengan data saat ini
    _nameController = TextEditingController(text: studentInfo.name);
    _nimController = TextEditingController(text: studentInfo.nim);
    _majorController = TextEditingController(text: studentInfo.major);
    _emailController = TextEditingController(text: studentInfo.email);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nimController.dispose();
    _majorController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    // Perbarui data studentInfo dengan nilai dari controller
    studentInfo = Student(
      name: _nameController.text,
      nim: _nimController.text,
      major: _majorController.text,
      email: _emailController.text,
    );
    // Tampilkan snackbar konfirmasi
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profil berhasil diperbarui!')),
    );
    // Kembali ke halaman sebelumnya
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profil'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveChanges,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, size: 50),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nimController,
              decoration: const InputDecoration(
                labelText: 'NIM',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _majorController,
              decoration: const InputDecoration(
                labelText: 'Jurusan',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const Spacer(),
            FilledButton(
              onPressed: _saveChanges,
              style: FilledButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Simpan Perubahan', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman Tentang Kami
class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Kami'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'MyShop Mini',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              'Selamat datang di MyShop Mini, aplikasi toko digital sederhana yang dirancang untuk menampilkan produk dan fitur dasar manajemen profil serta kontak.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            Text(
              'Fitur Utama:',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text('• Melihat daftar produk berdasarkan kategori'),
            const Text('• Melihat detail produk dan harga'),
            const Text('• Membeli produk'),
            const Text('• Melihat dan mengedit profil pengguna'),
            const Text('• Melihat daftar kontak'),
            const Text('• Menelepon kontak'),
            const Text('• Login dan Logout'),
            const Text('• Tentang Aplikasi'),
            const SizedBox(height: 16),
            Text(
              'Dikembangkan oleh:',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Mukhamad Zaky\nNIM: 231080200056\nJurusan: Informatika',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman Login
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Simulasi daftar akun
  final List<Map<String, String>> _accounts = [
    {'username': 'user1', 'password': 'pass1'},
    {'username': 'user2', 'password': 'pass2'},
  ];

  String _currentUsername = 'Guest'; // Default
  bool _isLoggedIn = false; // Status login

  late TextEditingController _usernameController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    final username = _usernameController.text;
    final password = _passwordController.text;

    final account = _accounts.firstWhere(
      (acc) => acc['username'] == username && acc['password'] == password,
      orElse: () => {'username': '', 'password': ''},
    );

    if (account['username'] != null && account['username']!.isNotEmpty) {
      setState(() {
        _currentUsername = username;
        _isLoggedIn = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login berhasil sebagai $_currentUsername!')),
      );
      // Kosongkan field
      _usernameController.clear();
      _passwordController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username atau password salah!')),
      );
    }
  }

  void _logout() {
    setState(() {
      _currentUsername = 'Guest';
      _isLoggedIn = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Logout berhasil.')),
    );
  }

  void _addAccount() {
    // Di sini seharusnya ada validasi dan proses penyimpanan akun
    // Untuk simulasi, kita hanya menambahkan ke list
    final newUsername = _usernameController.text;
    final newPassword = _passwordController.text;

    if (newUsername.isNotEmpty && newPassword.isNotEmpty) {
      _accounts.add({'username': newUsername, 'password': newPassword});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Akun $newUsername berhasil ditambahkan!')),
      );
      _usernameController.clear();
      _passwordController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username dan password tidak boleh kosong!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Status: ${_isLoggedIn ? "Login sebagai $_currentUsername" : "Belum Login"}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            if (!_isLoggedIn) ...[
              TextField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _login,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Login', style: TextStyle(color: Colors.white)),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: _addAccount,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Tambah Akun Baru', style: TextStyle(color: Colors.white)),
              ),
            ] else ...[
              FilledButton(
                onPressed: _logout,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Logout', style: TextStyle(color: Colors.white)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Halaman Kategori Produk
class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil kategori unik dari produk
    final categories = allProducts.map((p) => p.category).toSet().toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kategori Produk'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: categories.length,
        itemBuilder: (context, idx) {
          final cat = categories[idx];
          // Hitung jumlah produk dalam kategori ini
          final productCount = allProducts.where((p) => p.category == cat).length;
          return Card(
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getCategoryIcon(cat), // Gunakan fungsi untuk ikon kategori
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              title: Text(cat),
              subtitle: Text('$productCount Produk'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductListPage(
                      category: cat,
                      products: allProducts.where((p) => p.category == cat).toList(),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  // Fungsi untuk menentukan ikon berdasarkan kategori
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Elektronik': return Icons.electrical_services;
      case 'Makanan': return Icons.restaurant;
      case 'Minuman': return Icons.local_drink;
      case 'Fashion': return Icons.checkroom;
      case 'Buku': return Icons.menu_book;
      default: return Icons.category;
    }
  }
}

// Halaman Daftar Kontak
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Kontak'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: contactList.length,
        itemBuilder: (context, idx) {
          final contact = contactList[idx];
          Color statusColor = Colors.grey;
          if (contact.status == 'Online') statusColor = Colors.green;
          if (contact.status == 'Away') statusColor = Colors.orange;

          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: Text(contact.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(contact.phone),
                  Text(
                    contact.status,
                    style: TextStyle(color: statusColor),
                  ),
                ],
              ),
              trailing: IconButton(
                icon: const Icon(Icons.call, color: Colors.green),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text('Panggilan'),
                        content: Text('Menelepon ${contact.name} (${contact.phone})?'),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop(); // Tutup dialog
                            },
                            child: const Text('Batal'),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop(); // Tutup dialog
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Memanggil ${contact.name}...')),
                              );
                            },
                            child: const Text('Panggil'),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

// Halaman Daftar Produk dalam Kategori
class ProductListPage extends StatelessWidget {
  final String category;
  final List<Product> products;
  const ProductListPage({
    super.key,
    required this.category,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.8,
        ),
        itemCount: products.length,
        itemBuilder: (context, idx) {
          final prod = products[idx];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailPage(product: prod),
                  ),
                );
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(60),
                    ),
                    child: Icon(prod.icon, size: 48, color: Theme.of(context).colorScheme.primary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    prod.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Rp ${prod.price.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Halaman Detail Produk (sama seperti sebelumnya)
class ProductDetailPage extends StatefulWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(60),
                ),
                child: Icon(widget.product.icon, size: 64, color: Theme.of(context).colorScheme.primary),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              widget.product.name,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Rp ${widget.product.price.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.green, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            Text(
              'Deskripsi:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              widget.product.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const Spacer(),
            FilledButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text('Konfirmasi Pembelian'),
                      content: Text('Apakah Anda yakin ingin membeli ${widget.product.name}?'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // Tutup dialog
                          },
                          child: const Text('Batal'),
                        ),
                        FilledButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // Tutup dialog konfirmasi
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: const Text('Pembelian Berhasil'),
                                  content: Text('Anda telah berhasil membeli ${widget.product.name}. Terima kasih!'),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(); // Tutup popup sukses
                                        Navigator.of(context).pop(); // Kembali ke halaman sebelumnya
                                      },
                                      child: const Text('OK'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          child: const Text('Beli Sekarang'),
                        ),
                      ],
                    );
                  },
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Beli Produk Ini', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}