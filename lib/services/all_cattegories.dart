import 'package:final_project/helper/api.dart';

class AllCattegories {
  Future<List<dynamic>> allCattegories() async {
    List<dynamic> data = await Api().get(
      url: 'https://fakestoreapi.com/products/categories',
    );

    return data;
  }
}
