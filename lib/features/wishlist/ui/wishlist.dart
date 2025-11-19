import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_learning/features/wishlist/bloc/wishlist_bloc_bloc.dart';
import 'package:flutter_bloc_learning/features/wishlist/ui/wishlist_tile_widget.dart';

class Wishlist extends StatefulWidget {
  const Wishlist({super.key});

  @override
  State<Wishlist> createState() => _WishlistState();
}

class _WishlistState extends State<Wishlist> {
  final WishlistBlocBloc wishlistBlocBloc = WishlistBlocBloc();

  @override
  void initState() {
    super.initState();
    wishlistBlocBloc.add(WishListInitialEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("WishList Items ")),

      body: BlocConsumer<WishlistBlocBloc, WishlistBlocState>(
        bloc: wishlistBlocBloc,
        listenWhen: (previous, current) => current is WishlistActionBlocState,
        buildWhen: (previous, current) => current is! WishlistActionBlocState,
        listener: (context, state) {},
        builder: (context, state) {
          switch (state.runtimeType) {
            case WishListSuccessState:
              final successState = state as WishListSuccessState;

              return ListView.builder(
                itemCount: successState.wishlistitems.length,
                itemBuilder: (context, index) {
                  return WishListTileWidget(
                    wishlistBlocBloc: wishlistBlocBloc,
                    productDataModel: successState.wishlistitems[index],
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
