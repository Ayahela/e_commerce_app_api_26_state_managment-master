import 'package:ecommerce_app_api_26/features/categories/cubit/category_state.dart';
import 'package:ecommerce_app_api_26/features/categories/data/categories_api/categories_api.dart';
import 'package:ecommerce_app_api_26/features/categories/data/models/category_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit():super(CategoryInitialState());
  CategoriesApi categoriesApi=CategoriesApi();
  Future<void> getAllCategories()async{
    emit(CategoryLoadingState());
    try{
      List<CategoryModel> getCategories= await categoriesApi.getAllCategories();
      emit(CategorySuccessState(getCategories));
    }catch(e){
      emit(CategoryErrorState(e.toString()));
    }
  }

}