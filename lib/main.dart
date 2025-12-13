import 'package:flutter/material.dart';
import 'dart:async';


final List<Map<String, String>> mockDataList = [
 
  {'name': 'Animals 1', 'imageUrl': 'assets/1.jpg'},
  {'name': 'Animals 2', 'imageUrl': 'assets/2.jpg'},
  {'name': 'Animals 3', 'imageUrl': 'assets/3.jpg'},
  {'name': 'Animals 4', 'imageUrl': 'assets/4.jpg'},
  {'name': 'Animals 5', 'imageUrl': 'assets/5.jpg'},
  {'name': 'Animals 6', 'imageUrl': 'assets/6.jpg'},
  {'name': 'Animals 7', 'imageUrl': 'assets/9.jpg'},
  {'name': 'Animals 8', 'imageUrl': 'assets/8.jpg'},
];

void main() {
  runApp(const CitizenPortalApp());
}
class CitizenPortalApp extends StatelessWidget {
  const CitizenPortalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Animals',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        appBarTheme: AppBarTheme(
          color: Colors.teal[600],
        ),
      ),
      home: const ServicesGridView(),
    );
  }
}
class ServicesGridView extends StatefulWidget {
  const ServicesGridView({super.key});

  @override
  State<ServicesGridView> createState() => _ServicesGridViewState();
}

class _ServicesGridViewState extends State<ServicesGridView> {
 
  List<Map<String, String>> _dataList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    await Future.delayed(const Duration(seconds: 2));
   
    setState(() {
      _dataList = mockDataList;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu, color: Colors.white),
        title: const Text('Animals ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.teal))
          : Padding(
              padding: const EdgeInsets.all(10.0),
              child: GridView.builder(
                itemCount: _dataList.length,
              
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, 
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  return ServiceCard(
                    name: _dataList[index]['name']!,
                    imageUrl: _dataList[index]['imageUrl']!,
                  );
                },
              ),
            ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final String name;
  final String imageUrl;

  const ServiceCard({super.key, required this.name, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)), 
        
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                      imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.image_not_supported, color: Colors.red, size: 50);
                      },
                  ),
                ),
              ),
              const SizedBox(height: 8),
             
              Text(
                name,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black87),
              ),
            ],
          ),
        ),
    
    );
  }
}