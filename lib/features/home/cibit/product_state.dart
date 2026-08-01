import 'package:ecommerce_app_api_26/features/home/data/models/product_model.dart';

abstract class ProductState{}
class ProductInitialState extends ProductState{
}
class ProductLoadingState extends ProductState{
}
class ProductSuccessState extends ProductState{
   List<ProductModel> products;
   ProductSuccessState(this.products) ;
}
class ProductErrorState extends ProductState{
  String? errorMessage;
  ProductErrorState(this.errorMessage);
}
