import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Global Reciprocal Colleges',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red.shade900),
      ),
      home: const MyHomePage(title: 'Global Reciprocal Colleges'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red.shade900,
        title: Text(widget.title),
      ),

// Navigation buttons
      drawer: Drawer(
        child: ListView(
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.red),
              child: Center(
                child: Text("Menu",
                    style: TextStyle(color: Colors.white, fontSize: 20)),
              ),
            ),
            ListTile(title: Text("Home")),
            ListTile(title: Text("Events")),
            ListTile(title: Text("Academics")),
            ListTile(title: Text("Downloadable Forms")),
            ListTile(title: Text("Student Services")),
            ListTile(title: Text("Alumni Services")),
            ListTile(title: Text("Contact Us")),
            ListTile(title: Text("About Us")),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
// GRC Logo at the top
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.red, width: 2),
                  ),
                  child: Image.network(
                    "https://www.erovoutika.ph/assets/images/logo/universities-logo/univ-logo36.webp",
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.school, size: 50, color: Colors.red);
                    },
                  ),
                ),
                const SizedBox(height: 30),

// Courses Section
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 20,
                  runSpacing: 20,
                  children: [
                    _buildCourseCard(
                        context,
                        "ACCOUNTANCY",
                        "assets/images/accountancy.jpg",
                        const AccountancyPage()),
                    _buildCourseCard(
                        context,
                        "BUSINESS ADMINISTRATION",
                        "assets/images/business.jpg",
                        const BusinessPage()),
                    _buildCourseCard(
                        context,
                        "EDUCATION",
                        "assets/images/education.jpg",
                        const EducationPage()),
                    _buildCourseCard(
                        context,
                        "COMPUTER STUDIES",
                        "assets/images/computer.jpg",
                        const ComputerPage()),
                  ],
                ),
                const SizedBox(height: 30),

// Mission & Vision Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: Colors.red.shade900,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'MISSION',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'GRC is creating a culture for successful, socially responsible, '
                                  'morally upright skilled workers and highly competent professionals '
                                  'through values-based quality education.',
                              style: TextStyle(fontSize: 16, color: Colors.white),
                              textAlign: TextAlign.justify,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.only(left: 10),
                        decoration: BoxDecoration(
                          color: Colors.red.shade900,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'VISION',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'A global community of excellent individuals with values.',
                              style: TextStyle(fontSize: 16, color: Colors.white),
                              textAlign: TextAlign.justify,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

// Action Buttons
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 20,
                  runSpacing: 20,
                  children: [
                    _buildActionButton(Icons.list_sharp, "ADMISSIONS"),
                    _buildActionButton(Icons.school_sharp, "APPLY SCHOLARSHIP"),
                    _buildActionButton(Icons.book_sharp, "GRC LIBRARY"),
                    _buildActionButton(Icons.people_sharp, "ALUMNI"),
                  ],
                ),
                const SizedBox(height: 40),

// Counter
                const Text('You have pushed the button this many times:'),
                Text(
                  '$_counter',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            ),
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

// Function to build course cards with image
  Widget _buildCourseCard(
      BuildContext context, String title, String imagePath, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.red, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              height: 70,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.image_not_supported, size: 50, color: Colors.red);
              },
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 14, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }

// Function to build action buttons
  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 35,
          backgroundColor: Colors.red.shade900,
          child: Icon(icon, size: 35, color: Colors.white),
        ),
        const SizedBox(height: 8),
        Text(label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            )),
      ],
    );
  }
}

// Individual Pages
class AccountancyPage extends StatelessWidget {
  const AccountancyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _CoursePage(
      title: "Accountancy",
      imageUrl: "assets/images/accountancy.jpg",
    );
  }
}

class BusinessPage extends StatelessWidget {
  const BusinessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _CoursePage(
      title: "Business Administration",
      imageUrl: "assets/images/business.jpg",
    );
  }
}

class EducationPage extends StatelessWidget {
  const EducationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _CoursePage(
      title: "Education",
      imageUrl: "assets/images/education.jpg",
    );
  }
}

class ComputerPage extends StatelessWidget {
  const ComputerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _CoursePage(
      title: "Computer Studies",
      imageUrl: "assets/images/computer.jpg",
    );
  }
}

// Reusable Course Page
class _CoursePage extends StatelessWidget {
  final String title;
  final String imageUrl;

  const _CoursePage({required this.title, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red.shade900,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red, width: 2),
              ),
              child: Image.asset(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported, size: 50, color: Colors.red),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Welcome to the $title Program",
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
