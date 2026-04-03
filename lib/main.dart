import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() => runApp(SouthernLuxuryApp());

class SouthernLuxuryApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 19, 54, 21),
        ),
        fontFamily: 'Tajawal',
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> favorites = [];
  final List<Map<String, dynamic>> cities = [
    {
      'name': 'ابها',
      'image': 'assets/images/abha.jpg',
      'desc': 'عروس الجنوب وسيدة الضباب',
      'places': [
        {'name': 'منتزه السودة السياحي', 'type': 'سياحة', 'loc': 'السودة'},
        {'name': 'مطل الشرقي', 'type': 'سياحة', 'loc': 'مطل الشرقي ابها'},
        {'name': ' مزرعة الليوان ', 'type': 'سياحة', 'loc': 'مزرعة الليلوان'},
        {'name': 'سد ابها ', 'type': 'سياحة', 'loc': 'سد ابها'},
        {'name': 'مدماك', 'type': 'سياحة', 'loc': ' مدماك'},
        {
          'name': 'بيفاندا سد ضبوعي',
          'type': 'سياحة',
          'loc': 'بيفاندا سد ضبوعي',
        },
        {'name': 'مطل السحاب', 'type': 'سياحة', 'loc': 'مطل السحاب'},
        {'name': 'طبب التاريخيه', 'type': 'سياحة', 'loc': 'طبب التاريخيه'},
        {
          'name': 'مزرعة الفراولة',
          'type': 'سياحة',
          'loc': 'مزرعة الفراولة ابها',
        },
        {'name': 'ابو خيال ', 'type': 'سياحة', 'loc': 'ابو خيال'},
        {'name': 'شارع الفن', 'type': 'سياحة', 'loc': 'شارع الفن'},
        {'name': 'المفتاحة', 'type': 'سياحة', 'loc': 'المفتاحة'},
        {'name': 'مجمع سكاي فيلج', 'type': 'سياحة', 'loc': 'مجمع سكاي فيلج'},
        {'name': 'بني مازن', 'type': 'سياحة', 'loc': 'بني مازن'},
        {'name': 'واحة عسيب', 'type': 'سياحة', 'loc': 'واحة عسيب'},
        {'name': 'مزرعة اعناب', 'type': 'سياحة', 'loc': 'مزرعة اعناب ابها'},
        {'name': 'التوت الاسود', 'type': 'سياحة', 'loc': 'التوت الاسود ابها'},

        {'name': 'قصور ابو نقطة', 'type': 'تراث', 'loc': 'قصور ابو نقطة'},
        {'name': 'قصور البو سراح ', 'type': 'تراث', 'loc': 'قصور البو سراح'},
        {
          'name': 'قرية توق التراثية',
          'type': 'تراث',
          'loc': 'قرية توق التراثية',
        },

        {
          'name': 'متحف لجوان التراثي',
          'type': 'تراث',
          'loc': 'متحف لجوان التراثي',
        },
        {
          'name': 'قرية رجال ألمع التراثية',
          'type': 'تراث',
          'loc': ' رجال المع',
        },
        {'name': 'بسطة القابل', 'type': 'تراث', 'loc': 'بسطة القابل'},
        {'name': ' قرية النصب', 'type': 'تراث', 'loc': 'قرية النصب'},
        {'name': 'سنسنو', 'type': 'مطاعم', 'loc': 'مطعم سينسو - أبها'},
        {'name': 'فلنت', 'type': 'كوفيهات', 'loc': 'فلنت'},
        {'name': 'كيريو', 'type': 'كوفيهات', 'loc': 'كيريو كافيه | Qiryo'},
        {'name': 'DM', 'type': 'كوفيهات', 'loc': 'كوفي دي ام ابها'},
        {'name': 'OUT OF LINE', 'type': 'كوفيهات', 'loc': 'OUT OF LINE ابها'},
        {'name': 'REAP', 'type': 'كوفيهات', 'loc': 'REAPكوفي ابها '},
        {'name': 'DORM', 'type': 'كوفيهات', 'loc': 'DORMكوفي ابها '},
      ],
    },
    {
      'name': 'النماص',
      'image': 'assets/images/namas.jpg',
      'desc': 'سويسرا العرب وهدوء الطبيعة',
      'places': [
        {'name': 'قصر المقر الحضاري', 'type': 'تراث', 'loc': 'قصر المقر'},
        {'name': 'متحف ابن صوفان', 'type': 'تراث', 'loc': 'متحف ابن صوفان'},
        {
          'name': 'منتزه شارع الضباب',
          'type': 'سياحة',
          'loc': 'منتزه شارع الضباب',
        },
        {'name': 'منتزه غيل', 'type': 'سياحة', 'loc': 'منتزه غيل'},
        {'name': 'قصور العسابلة', 'type': 'سياحة', 'loc': 'قصور العسابلة'},
        {
          'name': 'مطعم لهيب الجمر',
          'type': 'مطاعم',
          'loc': 'مطعم لهيب الجمر النماص',
        },
        {'name': 'يُغمه', 'type': 'كوفيهات', 'loc': 'يغمه'},
        {'name': 'شقفة', 'type': 'كوفيهات', 'loc': 'شقفه'},
        {'name': 'PIVOT', 'type': 'مطاعم', 'loc': 'PIVOT'},
      ],
    },
    {
      'name': 'جيزان',
      'image': 'assets/images/jazan.jpg',
      'desc': 'أرض الفل والكادي وجزر فرسان',
      'places': [
        {'name': 'وادي لجب الشهير', 'type': 'سياحة', 'loc': 'وادي لجب جازان'},
        {
          'name': 'القرية التراثية بجازان',
          'type': 'تراث',
          'loc': 'القرية التراثية جازان',
        },
        {
          'name': 'مطاعم المرسى للأسماك',
          'type': 'مطاعم',
          'loc': 'مطعم المرسى جازان',
        },
        // --- كوفيهات جازان ---
        {
          'name': 'Dose Cafe — جازان',
          'type': 'كوفيهات',
          'loc': 'Dose Cafe — جازان',
        },
        {
          'name': 'Half Million Cafe — جازان',
          'type': 'كوفيهات',
          'loc': 'Half Million Cafe — جازان',
        },
        {
          'name': 'Barn’s Cafe — جازان',
          'type': 'كوفيهات',
          'loc': 'Barn’s Cafe — جازان',
        },
        {
          'name': 'Dr.Cafe — جازان',
          'type': 'كوفيهات',
          'loc': 'Dr.Cafe — جازان',
        },
        {
          'name': 'Kiffa Roasters — جازان',
          'type': 'كوفيهات',
          'loc': 'Kiffa Roasters — جازان',
        },
        {
          'name': 'Urban Cafe — جازان',
          'type': 'كوفيهات',
          'loc': 'Urban Cafe — جازان',
        },
        {
          'name': 'Chapter Cafe — جازان',
          'type': 'كوفيهات',
          'loc': 'Chapter Cafe — جازان',
        },
        {
          'name': 'Mug Cafe — جازان',
          'type': 'كوفيهات',
          'loc': 'Mug Cafe — جازان',
        },
        {
          'name': 'Coffee Time — جازان',
          'type': 'كوفيهات',
          'loc': 'Coffee Time — جازان',
        },
        {
          'name': 'Cafe Bateel — جازان',
          'type': 'كوفيهات',
          'loc': 'Cafe Bateel — جازان',
        },
        {
          'name': 'Route Cafe — صبيا',
          'type': 'كوفيهات',
          'loc': 'Route Cafe — صبيا',
        },
        {
          'name': 'Whiff Coffee — صبيا',
          'type': 'كوفيهات',
          'loc': 'Whiff Coffee — صبيا',
        },
        {
          'name': 'V60 Cafe — أبو عريش',
          'type': 'كوفيهات',
          'loc': 'V60 Cafe — أبو عريش',
        },
        {
          'name': 'Peak Cafe — أبو عريش',
          'type': 'كوفيهات',
          'loc': 'Peak Cafe — أبو عريش',
        },

        // --- حدائق جازان (سياحة) ---
        {
          'name': 'حديقة الكورنيش الشمالي — جازان',
          'type': 'سياحة',
          'loc': 'حديقة الكورنيش الشمالي — جازان',
        },
        {
          'name': 'حديقة الكورنيش الجنوبي — جازان',
          'type': 'سياحة',
          'loc': 'حديقة الكورنيش الجنوبي — جازان',
        },
        {
          'name': 'حديقة الأمير محمد بن ناصر — جازان',
          'type': 'سياحة',
          'loc': 'حديقة الأمير محمد بن ناصر — جازان',
        },
        {
          'name': 'حديقة المملكة — جازان',
          'type': 'سياحة',
          'loc': 'حديقة المملكة — جازان',
        },
        {
          'name': 'حديقة الروضة — جازان',
          'type': 'سياحة',
          'loc': 'حديقة الروضة — جازان',
        },
        {
          'name': 'حديقة المطار — جازان',
          'type': 'سياحة',
          'loc': 'حديقة المطار — جازان',
        },
        {
          'name': 'حديقة صبيا العامة — صبيا',
          'type': 'سياحة',
          'loc': 'حديقة صبيا العامة — صبيا',
        },
        {
          'name': 'حديقة الملك فهد — صبيا',
          'type': 'سياحة',
          'loc': 'حديقة الملك فهد — صبيا',
        },
        {
          'name': 'حديقة أبو عريش — أبو عريش',
          'type': 'سياحة',
          'loc': 'حديقة أبو عريش — أبو عريش',
        },
        {
          'name': 'حديقة الدرب — الدرب',
          'type': 'سياحة',
          'loc': 'حديقة الدرب — الدرب',
        },
      ],
    },
    {
      'name': 'نجران',
      'image': 'assets/images/najran.jpg',
      'desc': 'مدينة الأخدود والنخيل',
      'places': [
        {
          'name': 'آثار الأخدود التاريخية',
          'type': 'تراث',
          'loc': 'الاخدود نجران',
        },
        {
          'name': 'غابة سقام - منتزه الملك فهد',
          'type': 'سياحة',
          'loc': 'غابة سقام نجران',
        },
        {'name': 'مطعم مكان الهندي', 'type': 'مطاعم', 'loc': 'مطعم مكان نجران'},
        {
          'name': 'بارن كافيه نجران',
          'type': 'كوفيهات',
          'loc': 'Barn Cafe Najran',
        },
      ],
    },
    {
      'name': 'الباحة',
      'image': 'assets/images/albaha.jpg',
      'desc': 'لؤلؤة الجبال وغابات العرعر',
      'places': [
        {
          'name': 'قرية ذي عين التراثية',
          'type': 'تراث',
          'loc': 'ذي عين الباحة',
        },
        {
          'name': 'غابة رغدان السياحية',
          'type': 'سياحة',
          'loc': 'غابة رغدان الباحة',
        },
        {
          'name': 'مطعم ومخبز الجنوب',
          'type': 'مطاعم',
          'loc': 'مطعم الجنوب الباحة',
        },
        // --- كوفيهات الباحة ---
        {
          'name': 'Dose Cafe — الباحة',
          'type': 'كوفيهات',
          'loc': 'Dose Cafe — الباحة',
        },
        {
          'name': 'Half Million Cafe — الباحة',
          'type': 'كوفيهات',
          'loc': 'Half Million Cafe — الباحة',
        },
        {
          'name': 'Barn’s Cafe — الباحة',
          'type': 'كوفيهات',
          'loc': 'Barn’s Cafe — الباحة',
        },
        {
          'name': 'Dr.Cafe — الباحة',
          'type': 'كوفيهات',
          'loc': 'Dr.Cafe — الباحة',
        },
        {
          'name': 'Kiffa Roasters — الباحة',
          'type': 'كوفيهات',
          'loc': 'Kiffa Roasters — الباحة',
        },
        {
          'name': 'Urban Cafe — الباحة',
          'type': 'كوفيهات',
          'loc': 'Urban Cafe — الباحة',
        },
        {
          'name': 'Chapter Cafe — الباحة',
          'type': 'كوفيهات',
          'loc': 'Chapter Cafe — الباحة',
        },
        {
          'name': 'Mug Cafe — الباحة',
          'type': 'كوفيهات',
          'loc': 'Mug Cafe — الباحة',
        },
        {
          'name': 'Coffee Time — الباحة',
          'type': 'كوفيهات',
          'loc': 'Coffee Time — الباحة',
        },
        {
          'name': 'Cafe Bateel — الباحة',
          'type': 'كوفيهات',
          'loc': 'Cafe Bateel — الباحة',
        },
        {
          'name': 'Route Cafe — بلجرشي',
          'type': 'كوفيهات',
          'loc': 'Route Cafe — بلجرشي',
        },
        {
          'name': 'Whiff Coffee — بلجرشي',
          'type': 'كوفيهات',
          'loc': 'Whiff Coffee — بلجرشي',
        },
        {
          'name': 'Peak Cafe — المندق',
          'type': 'كوفيهات',
          'loc': 'Peak Cafe — المندق',
        },
        {
          'name': 'V60 Cafe — المندق',
          'type': 'كوفيهات',
          'loc': 'V60 Cafe — المندق',
        },

        // --- حدائق الباحة (سياحة) ---
        {
          'name': 'غابة رغدان — الباحة',
          'type': 'سياحة',
          'loc': 'غابة رغدان — الباحة',
        },
        {
          'name': 'منتزه الأمير حسام — الباحة',
          'type': 'سياحة',
          'loc': 'منتزه الأمير حسام — الباحة',
        },
        {
          'name': 'منتزه خيرة — الباحة',
          'type': 'سياحة',
          'loc': 'منتزه خيرة — الباحة',
        },
        {
          'name': 'منتزه الشكران — الباحة',
          'type': 'سياحة',
          'loc': 'منتزه الشكران — الباحة',
        },
        {
          'name': 'حديقة السلام — الباحة',
          'type': 'سياحة',
          'loc': 'حديقة السلام — الباحة',
        },
        {
          'name': 'حديقة المطار — الباحة',
          'type': 'سياحة',
          'loc': 'حديقة المطار — الباحة',
        },
        {
          'name': 'منتزه غابة شهبة — بلجرشي',
          'type': 'سياحة',
          'loc': 'منتزه غابة شهبة — بلجرشي',
        },
        {
          'name': 'حديقة بلجرشي العامة — بلجرشي',
          'type': 'سياحة',
          'loc': 'حديقة بلجرشي العامة — بلجرشي',
        },
        {
          'name': 'منتزه المندق — المندق',
          'type': 'سياحة',
          'loc': 'منتزه المندق — المندق',
        },
        {
          'name': 'حديقة القرى — القرى',
          'type': 'سياحة',
          'loc': 'حديقة القرى — القرى',
        },
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'مرحباً ألف',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w900,
            fontFamily: 'Tajawal',
          ),
        ), // <-- هذا القوس هو اللي كان ناقص ويقفل العنوان
        actions: [
          IconButton(
            icon: const Icon(Icons.map, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MapPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.account_circle,
              size: 32,
              color: Colors.white,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
              );
            },
          ),
        ], // <-- هذا يقفل قائمة الأزرار
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 19, 54, 21),
      ), // <-- وهذا القوس يقفل الـ AppBar بالكامل
      drawer: _buildDrawer(context),
      body: ListView.builder(
        padding: EdgeInsets.all(15),
        itemCount: cities.length,
        itemBuilder: (context, index) {
          return _buildCityCard(context, cities[index]);
        },
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 19, 54, 21),
              image: DecorationImage(
                image: const AssetImage('assets/images/sekt2.jpg'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  const Color.fromARGB(255, 19, 54, 21).withOpacity(0.6),
                  BlendMode.darken,
                ),
              ),
            ),
            accountName: Text("سكة الجنوب"),
            accountEmail: Text("وجهتك القادمة في قلب السحاب"),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.person,
                color: Color.fromARGB(255, 19, 54, 21),
                size: 40,
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.star_border, color: Colors.yellow),
            title: Text('المفضلة'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      FavoritesPage(favoritePlaces: favorites),
                ),
              );
            },
          ),

          Spacer(),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('تسجيل الخروج'),
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
                (Route<dynamic> route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCityCard(BuildContext context, Map<String, dynamic> city) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => CityDetailsPage(city: city)),
      ),
      child: Container(
        height: 180,
        margin: EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(city['image']!),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              colors: [Colors.black.withOpacity(0.8), Colors.transparent],
            ),
          ),
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                city['name']!,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(city['desc']!, style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}

class CityDetailsPage extends StatelessWidget {
  final Map<String, dynamic> city;
  CityDetailsPage({required this.city});

  Future<void> _openGoogleMap(String query) async {
    final String encodedQuery = Uri.encodeComponent(query);
    final Uri url = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=$encodedQuery",
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            city['name']!,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: 'Tajawal',
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 19, 54, 21),
          iconTheme: const IconThemeData(color: Colors.white),
          bottom: TabBar(
            isScrollable: true,
            labelColor: Colors.amber,
            unselectedLabelColor: Colors.white,
            indicatorColor: Colors.amber,
            tabs: [
              Tab(text: '🏙️ سياحة'),
              Tab(text: '🥘 مطاعم'),
              Tab(text: '☕ كوفيهات'),
              Tab(text: '🏛️ تراث'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildList(city['places'], 'سياحة'),
            _buildList(city['places'], 'مطاعم'),
            _buildList(city['places'], 'كوفيهات'),
            _buildList(city['places'], 'تراث'),
          ],
        ),
      ),
    );
  }

  Widget _buildList(List<dynamic> places, String type) {
    final filtered = places.where((p) => p['type'] == type).toList();
    return ListView.builder(
      padding: EdgeInsets.all(10),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            title: Text(
              filtered[index]['name'],
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('اضغط على الموقع للذهاب'),
            trailing: IconButton(
              icon: Icon(Icons.location_on, color: Colors.red, size: 30),
              onPressed: () => _openGoogleMap(filtered[index]['loc']),
            ),
          ),
        );
      },
    );
  }
}

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 19, 54, 21),
              Color.fromARGB(255, 46, 125, 50),
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Icon(Icons.landscape_rounded, size: 100, color: Colors.white),
                Text(
                  'سكة الجنوب',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Tajawal',
                  ),
                ),
                SizedBox(height: 40),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 25),
                  padding: EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    children: [
                      // خانة البريد الإلكتروني
                      TextField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.email_outlined),
                          hintText: 'البريد الإلكتروني',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),

                      // خانة كلمة المرور
                      TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.lock_outline),
                          hintText: 'كلمة المرور',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                      SizedBox(height: 30),

                      // زر الدخول الاحترافي
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => HomePage()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange.shade700,
                          minimumSize: Size(double.infinity, 55),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text(
                          'دخول',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FavoritesPage extends StatelessWidget {
  final List<Map<String, dynamic>> favoritePlaces;

  FavoritesPage({required this.favoritePlaces});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'المفضلة',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Tajawal',
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 19, 54, 21),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: favoritePlaces.isEmpty
          ? const Center(
              child: Text(
                'لا توجد أماكن في المفضلة بعد',
                style: TextStyle(fontFamily: 'Tajawal', fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: favoritePlaces.length,
              itemBuilder: (context, index) {
                final place = favoritePlaces[index];
                return ListTile(
                  leading: const Icon(
                    Icons.location_on,
                    color: Color.fromARGB(255, 19, 54, 21),
                  ),
                  title: Text(
                    place['name'] ?? 'مكان غير معروف',
                    style: const TextStyle(
                      fontFamily: 'Tajawal',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  // قائمة المواقع السياحية (الدبابيس)
  final Set<Marker> _southMarkers = {
    Marker(
      markerId: const MarkerId('abha_dam'),
      position: const LatLng(18.2166, 42.5000),
      infoWindow: const InfoWindow(
        title: 'سد أبها',
        snippet: 'إطلالة سياحية رائعة',
      ),
    ),
    Marker(
      markerId: const MarkerId('soudah'),
      position: const LatLng(18.2671, 42.3681),
      infoWindow: const InfoWindow(
        title: 'منتزه السودة',
        snippet: 'أعلى قمة في المملكة',
      ),
    ),
    Marker(
      markerId: const MarkerId('almaz'),
      position: const LatLng(18.1945, 42.3353),
      infoWindow: const InfoWindow(
        title: 'رجال ألمع',
        snippet: 'قرية تراثية عالمية',
      ),
    ),
    Marker(
      markerId: const MarkerId('raghadan'),
      position: const LatLng(20.0163, 41.4633),
      infoWindow: const InfoWindow(
        title: 'غابة رغدان - الباحة',
        snippet: 'طبيعة خلابة في الباحة',
      ),
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('خريطة سكة الجنوب السياحية'),
        backgroundColor: const Color.fromARGB(255, 19, 54, 21),
      ),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: LatLng(18.2166, 42.5000), // تبدأ الخريطة من أبها
          zoom: 10.0,
        ),
        myLocationEnabled: true, // يظهر الدائرة الزرقاء لموقعك
        myLocationButtonEnabled: true, // يظهر زر العودة لموقعك
        markers: _southMarkers, // يضع الدبابيس اللي عرفناها فوق
      ),
    );
  }
}
