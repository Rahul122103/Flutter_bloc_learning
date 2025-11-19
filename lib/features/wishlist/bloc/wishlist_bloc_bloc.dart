import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_learning/data/wishlist_items.dart';
import 'package:flutter_bloc_learning/features/home/model/home_product_data.dart';
import 'package:meta/meta.dart';

part 'wishlist_bloc_event.dart';
part 'wishlist_bloc_state.dart';

class WishlistBlocBloc extends Bloc<WishlistBlocEvent, WishlistBlocState> {
  WishlistBlocBloc() : super(WishlistBlocInitial()) {
    on<WishListInitialEvent>(wishListInitialEvent);

    on<WishListRemoveEvent>(wishListRemoveEvent);
  }

  FutureOr<void> wishListInitialEvent(
    WishListInitialEvent event,
    Emitter<WishlistBlocState> emit,
  ) {
    emit(WishListSuccessState(wishlistitems: wishlistitems));
  }

  FutureOr<void> wishListRemoveEvent(
    WishListRemoveEvent event,
    Emitter<WishlistBlocState> emit,
  ) {
    wishlistitems.remove(event.productDataModel);
    emit(WishListSuccessState(wishlistitems: wishlistitems));
  }
}
