import 'package:final_project/helper/api.dart';
import 'package:final_project/models/product_model.dart';

class GetCattegories {
  Future<List<ProductModel>> getCattegoriesProduct({
    required String cattegoryName,
  }) async {
    List<dynamic> data = await Api().get(
      url: 'https://fakestoreapi.com/products/category/$cattegoryName',
    );

    List<ProductModel> productsList = [];
    for (int i = 0; i < data.length; i++) {
      productsList.add(ProductModel.fromJson(data[i]));
    }
    return productsList;
  }
}
