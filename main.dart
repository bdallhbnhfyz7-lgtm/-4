import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  // الكنترولات للصفحة الرئيسية
  TextEditingController first = TextEditingController();
  TextEditingController second = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: getPage(), // هنا نستدعي الصفحة حسب الـ index
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: "البحث"),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: "الإعدادات"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "الحساب"),
          ],
        ),
      ),
    );
  }

  // دالة تعرض الصفحة حسب الضغط على الـ BottomNavigationBar
  Widget getPage() {
    if (currentIndex == 0) {
      return homePage();
    } else if (currentIndex == 1) {
      return searchPage();
    } else if (currentIndex == 2) {
      return settingsPage();
    } else {
      return accountPage();
    }
  }

  // -------------------------
  // الصفحة الرئيسية
  // -------------------------
  Widget homePage() {
    return Scaffold(
      appBar: AppBar(title: Text("الصفحة الرئيسية")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: first,
              decoration: InputDecoration(labelText: "ادخل نص"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  second.text = first.text;
                });
              },
              child: Text("طباعة النص"),
            ),
            SizedBox(height: 20),
            TextField(
              controller: second,
              readOnly: true,
              decoration: InputDecoration(labelText: "الناتج"),
            ),
          ],
        ),
      ),
    );
  }

  // -------------------------
  // صفحة البحث
  // -------------------------
  Widget searchPage() {
    List<String> items = [
      "العنصر الأول",
      "العنصر الثاني",
      "العنصر الثالث",
      "العنصر الرابع",
      "العنصر الخامس",
    ];

    return Scaffold(
      appBar: AppBar(title: Text("صفحة البحث")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(items[index]),
            leading: Icon(Icons.label),
          );
        },
      ),
    );
  }

  // -------------------------
  // صفحة الإعدادات
  // -------------------------
  Widget settingsPage() {
    return Scaffold(
      appBar: AppBar(title: Text("الإعدادات")),
      body: Center(child: Text("هذه صفحة الإعدادات")),
    );
  }

  // -------------------------
  // صفحة الحساب
  // -------------------------
  Widget accountPage() {
    return Scaffold(
      appBar: AppBar(title: Text("الحساب")),
      body: Center(child: Text("صفحة الحساب")),
);
}
}
