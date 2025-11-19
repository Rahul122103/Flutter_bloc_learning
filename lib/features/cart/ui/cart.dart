import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_learning/features/cart/bloc/cart_bloc_bloc.dart';
import 'package:flutter_bloc_learning/features/cart/ui/cart_tile_widget.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  final CartBlocBloc cartBlocBloc = CartBlocBloc();

  @override
  void initState() {
    super.initState();
    cartBlocBloc.add(CartInitialEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cart Items")),

      body: BlocConsumer<CartBlocBloc, CartBlocState>(
        bloc: cartBlocBloc,
        listenWhen: (previous, current) => current is CartActionBlocState,
        buildWhen: (previous, current) => current is! CartActionBlocState,
        listener: (context, state) {},
        builder: (context, state) {
          switch (state.runtimeType) {
            case CartSuccessState:
              final successState = state as CartSuccessState;

              return ListView.builder(
                itemCount: successState.cartitems.length,
                itemBuilder: (context, index) {
                  return CartTileWidget(
                    cartBlocBloc: cartBlocBloc,
                    productDataModel: successState.cartitems[index],
                  );
                },
              );

            default:
          }

          return Container();
        },
      ),
    );
  }
}
