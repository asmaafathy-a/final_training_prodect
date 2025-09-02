import 'package:final_project/helper/api.dart';
import 'package:final_project/models/product_model.dart';

class GetAllProducts {
  Future<List<ProductModel>> getAllProducts() async {
    print('fetching data');
    List<dynamic> data = await Api().get(
      url: 'https://fakestoreapi.com/products',
    );
    print('api response $data');

    List<ProductModel> productsList = [];
    for (int i = 0; i < data.length; i++) {
      productsList.add(ProductModel.fromJson(data[i]));
    }
    return productsList;
  }
}
