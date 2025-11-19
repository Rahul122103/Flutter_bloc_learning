import 'package:flutter/material.dart';
import 'package:flutter_bloc_learning/features/cart/bloc/cart_bloc_bloc.dart';
import 'package:flutter_bloc_learning/features/home/model/home_product_data.dart';

class CartTileWidget extends StatelessWidget {
  final ProductDataModel productDataModel;

  final CartBlocBloc cartBlocBloc;

  const CartTileWidget({
    super.key,
    required this.productDataModel,
    required this.cartBlocBloc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        border: Border.all(color: Colors.black),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            width: double.maxFinite,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(productDataModel.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 10),
          Text(
            productDataModel.name,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            productDataModel.description,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
          ),

          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "₹${productDataModel.price.toString()}",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),

              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.favorite_border_outlined,
                      //  color: Colors.white,
                    ),
                    onPressed: () {
                      // cartBlocBloc.add(
                      //   HomeProductWishListButtonClickedEvent(
                      //     clickProduct: productDataModel,
                      //   ),
                      // );
                    },
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.shopping_bag_outlined,
                      // color: Colors.white,
                    ),
                    onPressed: () {
                      // homeBlocBloc.add(
                      //   HomeProductCartButtonClickedEvent(
                      //     clickProduct: productDataModel,
                      //   ),
                      // );
                      cartBlocBloc.add(
                        CartRemoveFromCartEvent(
                          productDataModel: productDataModel,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
