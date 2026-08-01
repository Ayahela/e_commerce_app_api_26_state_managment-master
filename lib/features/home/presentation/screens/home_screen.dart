import 'package:ecommerce_app_api_26/features/home/cibit/product_cubit.dart';
import 'package:ecommerce_app_api_26/features/home/cibit/product_state.dart' show ProductLoadingState, ProductState, ProductSuccessState;
import 'package:ecommerce_app_api_26/features/home/data/models/product_model.dart';
import 'package:ecommerce_app_api_26/features/home/data/products_api/products_api.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app_api_26/features/home/presentation/widgets/product_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cibit/product_state.dart' show ProductState, ProductLoadingState, ProductSuccessState, ProductErrorState;
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {


    return BlocProvider(
////////////////////////////////////////////////////////////
      create: (context)=>ProductCubit()..getAllProducts(),
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          toolbarHeight: 80,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Welcome,', style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
                  const Text('Our Shop', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.black)),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.notifications_none, color: Colors.blue),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // Search
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      )
                    ],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: 'Search products...',
                      border: InputBorder.none,
                      icon: Icon(Icons.search, color: Colors.blue),
                    ),
                  ),
                ),
              ),
              // Products Grid
              BlocBuilder<ProductCubit,ProductState>(
                  builder: (context,state){
                    if(state is ProductLoadingState){
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }else if(state is ProductErrorState){
                      return Text("Error",style: TextStyle(fontSize: 25,color: Colors.red),);
                    }else if(state is ProductSuccessState) {
                      final products=state.products;
                      return Padding(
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
                      );

                    }
                   return SizedBox.shrink();
                  }
              ),

            ],
          ),
        ),
      ),
    );
  }
}

// FutureBuilder(future: ProductsApi().getAllProducts(), builder: (context, snapshot) {
// if (snapshot.connectionState==ConnectionState.waiting){
// return Center(
// child: CircularProgressIndicator(),
// );
// }
// if(snapshot.hasError||snapshot.data==null){
// return Center(child: Text("Error",style: TextStyle(fontSize: 25,color: Colors.red),));
// }
// List<ProductModel>? products = snapshot.data;

// },),

