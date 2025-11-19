import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_learning/data/cart_items.dart';
import 'package:flutter_bloc_learning/data/grocery_data.dart';
import 'package:flutter_bloc_learning/data/wishlist_items.dart';
import 'package:flutter_bloc_learning/features/home/model/home_product_data.dart';
import 'package:meta/meta.dart';

part 'home_bloc_event.dart';
part 'home_bloc_state.dart';

class HomeBlocBloc extends Bloc<HomeBlocEvent, HomeBlocState> {
  HomeBlocBloc() : super(HomeBlocInitial()) {
    on<HomeInitilEvent>(homeInitilEvent);

    on<HomeProductCartButtonNavigationEvent>(
      homeProductCartButtonNavigationEvent,
    );

    on<HomeProductWishListButtonNavigationEvent>(
      homeProductWishListButtonNavigationEvent,
    );

    on<HomeProductWishListButtonClickedEvent>(
      homeProductWishListButtonClickedEvent,
    );
    on<HomeProductCartButtonClickedEvent>(homeProductCartButtonClickedEvent);
  }
  FutureOr<void> homeInitilEvent(
    HomeInitilEvent event,
    Emitter<HomeBlocState> emit,
  ) async {
    emit(HomeLoadingState());

    await Future.delayed(Duration(seconds: 3));
    emit(
      HomeLoadedSuccessState(
        products: GroceryData.groceryProducts
            .map(
              (e) => ProductDataModel(
                id: e['id'],
                name: e['name'],
                description: e['description'],
                price: e['price'],
                imageUrl: e['imageUrl'],
              ),
            )
            .toList(),
      ),
    );
  }

  FutureOr<void> homeProductCartButtonNavigationEvent(
    HomeProductCartButtonNavigationEvent event,
    Emitter<HomeBlocState> emit,
  ) {
    print("Cart Navigate Clicked (App Bar)");
    emit(HomeNavigatetoCartPageActionState());
  }

  FutureOr<void> homeProductWishListButtonNavigationEvent(
    HomeProductWishListButtonNavigationEvent event,
    Emitter<HomeBlocState> emit,
  ) {
    print("WishList Navigate Clicked (App Bar)");
    emit(HomeNavigatetoWishlistPageActionState());
  }

  FutureOr<void> homeProductWishListButtonClickedEvent(
    HomeProductWishListButtonClickedEvent event,
    Emitter<HomeBlocState> emit,
  ) {
    print("wishlist clicked");
    wishlistitems.add(event.clickProduct);
    emit(HomeProductWishlistActionState());
  }

  FutureOr<void> homeProductCartButtonClickedEvent(
    HomeProductCartButtonClickedEvent event,
    Emitter<HomeBlocState> emit,
  ) {
    print("Add to cart  clicked");
    cartitems.add(event.clickProduct);
    emit(HomeProductCartActionState());
  }
}
