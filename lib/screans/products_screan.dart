import 'package:final_project/constants.dart';
import 'package:final_project/models/product_model.dart';

import 'package:final_project/services/get_cattegories.dart';
import 'package:final_project/widgets/custom_card.dart';
import 'package:flutter/material.dart';

class ProductScrean extends StatelessWidget {
  final String category;
  const ProductScrean({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.shopping_cart, color: Colors.white),
          ),
        ],
        backgroundColor: kPrimaryColor,
        centerTitle: true,
        title: Text(
          category,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 40, left: 20, right: 20),
        child: FutureBuilder<List<ProductModel>>(
          future: GetCattegories().getCattegoriesProduct(
            cattegoryName: category,
          ),
          builder: (context, snapshot) {
            // if (snapshot.hasData) {
            //   List<ProductModel> products = snapshot.data!;
            //   return GridView.builder(
            //     clipBehavior: Clip.none,
            //     itemCount: products.length,
            //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            //       crossAxisCount: 2,
            //       childAspectRatio: 1.3,
            //       crossAxisSpacing: 8,
            //       mainAxisSpacing: 60,
            //     ),
            //     itemBuilder: (context, index) =>
            //         CustomCard(product: products[index]),
            //   );
            // } else {
            //   return Center(child: CircularProgressIndicator());
            // }
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('there is an error ${snapshot.error}'));
            } else if (snapshot.hasData && snapshot.data!.isEmpty) {
              return Center(child: Text('there is no data'));
            } else {
              List<ProductModel> products = snapshot.data!;
              return GridView.builder(
                clipBehavior: Clip.none,
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 50,
                ),
                itemBuilder: (context, index) =>
                    CustomCard(product: products[index]),
              );
            }
          },
        ),
      ),
    );
  }
}
