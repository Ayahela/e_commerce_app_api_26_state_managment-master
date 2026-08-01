import 'package:ecommerce_app_api_26/features/home/cibit/product_state.dart';
import 'package:flutter/material.dart';

import '../../../home/data/models/product_model.dart';
import '../../../home/data/products_api/products_api.dart';
import '../../../home/presentation/widgets/product_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/product_by_category_cubit.dart';
class CategoryProducts extends StatelessWidget {
  const CategoryProducts({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(

      create: (context)=>ProductByCategoriesCubit()..getAllProductsByCategories(id),
      child: Scaffold(
        body: BlocBuilder<ProductByCategoriesCubit,ProductState>(
            builder: (context,state){
            if(state is ProductLoadingState){
              return Center(child: CircularProgressIndicator());
            }else if(state is ProductErrorState){
              return Center(
                child: Text(
                  "Error",
                  style: TextStyle(fontSize: 25, color: Colors.red),
                ),
              );
            }else if(state is ProductSuccessState){
              final products= state.products;
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return ProductCard(
                        title: product.title,
                        price: product.price,
                        description: product.description,
                        image: product.images![0],
                      );
                    },
                  ),
                ),
              );
            }
            return SizedBox.shrink();
            }
        )
      ),
    );
  }
}
// FutureBuilder(
// future: ProductsApi().getProductsByCategory(id),
// builder: (context, snapshot) {
// if (snapshot.connectionState == ConnectionState.waiting) {
// return Center(child: CircularProgressIndicator());
// }
// if (snapshot.hasError || snapshot.data == null) {
// return Center(
// child: Text(
// "Error",
// style: TextStyle(fontSize: 25, color: Colors.red),
// ),
// );
// }
// List<ProductModel>? products = snapshot.data;
// return SingleChildScrollView(
// child: Padding(
// padding: const EdgeInsets.all(16.0),
// child: GridView.builder(
// shrinkWrap: true,
// physics: const NeverScrollableScrollPhysics(),
// gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// crossAxisCount: 2,
// childAspectRatio: 0.7,
// crossAxisSpacing: 16,
// mainAxisSpacing: 16,
// ),
// itemCount: products!.length,
// itemBuilder: (context, index) {
// final product = products[index];
// return ProductCard(
// title: product.title,
// price: product.price,
// description: product.description,
// image: product.images![0],
// );
// },
// ),
// ),
// );
// },
// ),