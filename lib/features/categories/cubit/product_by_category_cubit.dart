import 'package:ecommerce_app_api_26/features/categories/cubit/category_state.dart';
import 'package:ecommerce_app_api_26/features/home/cibit/product_state.dart';
import 'package:ecommerce_app_api_26/features/home/data/models/product_model.dart';
import 'package:ecommerce_app_api_26/features/home/data/products_api/products_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductByCategoriesCubit extends Cubit<ProductState>{
  ProductByCategoriesCubit():super(ProductInitialState());
  ProductsApi productsApi=ProductsApi();
  Future<void> getAllProductsByCategories(int categoryId)async{
    emit(ProductLoadingState());
    try{
      List<ProductModel> getProductsByCategories= await productsApi.getProductsByCategory(categoryId);
      emit(ProductSuccessState(getProductsByCategories));
    }catch(e){
      emit(ProductErrorState(e.toString()));
    }
  }

}