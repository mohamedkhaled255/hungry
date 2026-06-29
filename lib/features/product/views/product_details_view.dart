import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Core/network/api_error.dart';
import 'package:hungry/features/cart/data/cart_model.dart';
import 'package:hungry/features/cart/data/cart_repo.dart';
import 'package:hungry/features/home/data/models/topping_model.dart';
import 'package:hungry/features/home/data/repo/product_repo.dart';

import 'package:hungry/shared/custom_button.dart';
import 'package:hungry/shared/custom_text.dart';

import '../widgets/spicy_slider.dart';
import '../widgets/topping_card.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key, required this.productId, required this.productPrice});
  final int productId;
  final String productPrice;

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  double value = 0.5;
  final ProductRepo _productRepo = ProductRepo();
  List<ToppingModel>? toppings;
  List<ToppingModel>? options;

  bool isLoading = false;
  List<int> selectedTopping = [];
  List<int> selectedOptions = [];

  final CartRepo _cartRepo = CartRepo();

  Future<void> getToppings() async {
    final res = await _productRepo.getToppings();
    setState(() {
      toppings = res;
    });
  }

  Future<void> getOptions() async {
    final res = await _productRepo.getOptions();
    setState(() {
      options = res;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    getToppings();
    getOptions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SpicySlider(
                value: value,
                onChanged: (v) => setState(() {
                  value = v;
                }),
              ),
              Gap(30),
              CustomText(text: 'Toppings', size: 25, weight: FontWeight.bold),
              Gap(40),
              SingleChildScrollView(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(toppings?.length ?? 6, (index) {
                    final topping = toppings?[index];
                    final id = topping?.id ?? 1;
                    if (topping == null) {
                      return CupertinoActivityIndicator();
                    }

                    final isSelected = selectedTopping.contains(id);

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: ToppingCard(
                        color: isSelected
                            ? Colors.green.shade200
                            : Colors.grey.shade300,
                        title: topping.name,
                        imageUrl: topping.image,
                        onAdd: () {
                          setState(() {
                            if (selectedTopping.contains(id)) {
                              selectedTopping.remove(id);
                            } else {
                              selectedTopping.add(id);
                            }
                          });
                        },
                      ),
                    );
                  }),
                ),
              ),
              CustomText(
                text: 'Side options',
                size: 25,
                weight: FontWeight.bold,
              ),
              Gap(20),
              SingleChildScrollView(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(options?.length ?? 6, (index) {
                    final option = options?[index];
                    final id = option?.id ?? 1;
                    if (option == null) {
                      return CupertinoActivityIndicator();
                    }
                    final isSelected = selectedOptions.contains(id);

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: ToppingCard(
                        color: isSelected
                            ? Colors.green.shade200
                            : Colors.grey.shade300,
                        title: option.name,
                        imageUrl: option.image,
                        onAdd: () {
                          setState(() {
                            if (selectedOptions.contains(id)) {
                              selectedOptions.remove(id);
                            } else {
                              selectedOptions.add(id);
                            }
                          });
                        },
                      ),
                    );
                  }),
                ),
              ),
              Gap(200),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        padding: EdgeInsets.all(10),
        height: 100,
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 10)],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),

          color: Colors.white,
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(text: 'Total', weight: FontWeight.w800, size: 20),
                Gap(10),
                CustomText(text: '\$ ${widget.productPrice}'??"0.0", weight: FontWeight.w800, size: 20),
              ],
            ),
            Spacer(),
            CustomButton(
              text: 'Add to Cart',
              gap: 6,
              widget: isLoading?CupertinoActivityIndicator(color: Colors.grey,) :Icon(Icons.shopping_cart,color: Colors.white,),
              onTap: () async {
                try {
                  setState(() {
                    isLoading = true;
                  });
                  final cartItem = CartModel(
                    productId: widget.productId,
                    qty: 1,
                    spicy: value,
                    toppings: selectedTopping,
                    options: selectedOptions,
                  );
                  await _cartRepo.addToCart(
                    CartRequestModel(items: [cartItem]),
                  );
                  setState(() {
                    isLoading = false;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Added to cart successfully")),
                  );

                } catch (e) {
                  setState(() {
                    isLoading = false;
                  });
                  throw ApiError(message: e.toString());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
