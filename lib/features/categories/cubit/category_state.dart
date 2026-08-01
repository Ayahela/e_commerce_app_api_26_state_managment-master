import 'package:ecommerce_app_api_26/features/categories/data/models/category_model.dart';

abstract class CategoryState {}
class CategoryInitialState extends CategoryState{}
class CategoryLoadingState extends CategoryState{}
class CategorySuccessState extends CategoryState{
  List<CategoryModel> categories;
  CategorySuccessState(this.categories);
}
class CategoryErrorState extends CategoryState{
  String? categoriesErrorMessage;
  CategoryErrorState(this.categoriesErrorMessage);
}
