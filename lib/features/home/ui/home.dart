import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_learning/features/cart/ui/cart.dart';
import 'package:flutter_bloc_learning/features/home/bloc/home_bloc_bloc.dart';
import 'package:flutter_bloc_learning/features/home/ui/product_tile_widget.dart';
import 'package:flutter_bloc_learning/features/wishlist/ui/wishlist.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final HomeBlocBloc homeBlocBloc = HomeBlocBloc();

  @override
  void initState() {
    super.initState();

    homeBlocBloc.add(HomeInitilEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBlocBloc, HomeBlocState>(
      bloc: homeBlocBloc,

      listenWhen: (previous, current) => current is HomeActionState,
      buildWhen: (previous, current) => current is! HomeActionState,

      listener: (context, state) {
        if (state is HomeNavigatetoCartPageActionState) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Cart()),
          );
        } else if (state is HomeNavigatetoWishlistPageActionState) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Wishlist()),
          );
        } else if (state is HomeProductWishlistActionState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("item added successfully to wishlist")),
          );
        } else if (state is HomeProductCartActionState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("item added successfully to Cart")),
          );
        }
      },

      builder: (context, state) {
        switch (state.runtimeType) {
          case HomeLoadingState:
            return Scaffold(body: Center(child: CircularProgressIndicator()));

          case HomeLoadedSuccessState:
            final successState = state as HomeLoadedSuccessState;
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  "Rahul Grocery App",
                  style: TextStyle(color: Colors.white),
                ),
                // centerTitle: true,
                backgroundColor: Colors.teal,
                actions: [
                  IconButton(
                    icon: Icon(
                      Icons.favorite_border_outlined,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      homeBlocBloc.add(
                        HomeProductWishListButtonNavigationEvent(),
                      );
                    },
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      homeBlocBloc.add(HomeProductCartButtonNavigationEvent());
                    },
                  ),
                ],
              ),

              body: ListView.builder(
                itemCount: successState.products.length,
                itemBuilder: (context, index) {
                  return ProductTileWidget(
                    homeBlocBloc: homeBlocBloc,
                    productDataModel: successState.products[index],
                  );
                },
              ),
            );
          case HomeErrorState:
            return Scaffold(body: Center(child: Text("Error")));

          default:
            return SizedBox();
        }
      },
    );
  }
}
