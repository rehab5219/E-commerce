import 'package:dio/dio.dart';
import 'package:e_commerce/features/home/data/networking/local_status_codes.dart';
import 'package:e_commerce/features/home/presentation/cubit/cubit/products_cubit.dart';
import 'package:e_commerce/features/home/presentation/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Response response;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f8ff),
      appBar: AppBar(
        centerTitle: true,
        title: const Text("E-Commerce", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: BlocBuilder<ProductsCubit, ProductsState>(
        builder: (context, state) {
          if (state is ProductsLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is ProductsLoaded) {
            final products = state.products;
            return Padding(
              padding: const EdgeInsets.all(10),
              child: GridView.builder(
                itemCount: state.products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio:
                      0.7, 
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(product: state.products[index]);
                },
              ),
            );
          } else if (state is ProductsError) {
            return RefreshIndicator(
              onRefresh: () async {
                context.read<ProductsCubit>().getProductsResponse();
                return Future.value();
              },
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(state.error.icon, size: 100, color: Colors.red),
                    SizedBox(height: 10),
                    Center(
                      child: Text(
                        state.error.message,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 25, color: Colors.red),
                      ),
                    ),
                    SizedBox(height: 20),
                    Visibility(
                      visible:
                          state.error.statusCode ==
                          LocalStatusCodes.connectionError,
                      child: TextButton(
                        onPressed: () {
                          context.read<ProductsCubit>().getProductsResponse();
                        },
                        child: Text("Try Again"),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Container();
          }
        },
      ),
    );
  }
}
