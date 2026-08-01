import 'package:ecommerce_app_api_26/features/home/cibit/product_state.dart';
import 'package:ecommerce_app_api_26/features/home/data/models/product_model.dart';
import 'package:ecommerce_app_api_26/features/home/data/products_api/products_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductCubit extends Cubit<ProductState>{
  ProductCubit():super(ProductInitialState());
  ProductsApi productsApi=ProductsApi();
  Future<void> getAllProducts()async{
  emit(ProductLoadingState());
  try{
    List<ProductModel> getProducts =await productsApi.getAllProducts();
    emit(ProductSuccessState(getProducts));

  }
  catch(e){
emit(ProductErrorState(e.toString()));
  }
  }
}