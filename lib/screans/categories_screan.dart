import 'package:final_project/constants.dart';
import 'package:final_project/screans/products_screan.dart';
import 'package:final_project/services/all_cattegories.dart';

import 'package:flutter/material.dart';

class CategoriesScrean extends StatefulWidget {
  @override
  State<CategoriesScrean> createState() => _CategoriesScreanState();
}

class _CategoriesScreanState extends State<CategoriesScrean> {
  late Future<List<dynamic>> categoriesFuture;

  @override
  void initState() {
    super.initState();
    categoriesFuture = AllCattegories().allCattegories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        centerTitle: true,
        title: Text(
          'Categories',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: categoriesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());
          if (snapshot.hasError)
            return Center(child: Text("Error: ${snapshot.error}"));
          final categories = snapshot.data ?? [];
          return GridView.builder(
            padding: EdgeInsets.all(20),
            itemCount: categories.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
            ),
            itemBuilder: (context, index) => GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ProductScrean(category: categories[index]),
                ),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: .5),
                          blurRadius: 10,
                          offset: Offset(10, 10),
                        ),
                      ],
                      gradient: LinearGradient(
                        colors: [Colors.white, kPrimaryColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Card(
                      elevation: 0,
                      child: Center(
                        child: Text(
                          categories[index],
                          style: TextStyle(color: kPrimaryColor, fontSize: 20),
                        ),
                      ),
                    ),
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
