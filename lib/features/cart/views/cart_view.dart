import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/features/cart/data/cart_model.dart';
import 'package:hungry/features/cart/data/cart_repo.dart';

import 'package:hungry/features/cart/widgets/cart_item.dart';
import 'package:hungry/features/checkout/views/check_out_view.dart';
import 'package:hungry/shared/custom_snack.dart';
import 'package:hungry/shared/custom_text.dart';

import '../../../shared/custom_button.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {

 // final int itemCount =20;
  late List<int> quantities =[];
 final CartRepo _cartRepo = CartRepo();
 GetCartResponse? cartResponse;
 bool isLoading = false;
  bool isLoadingRemove = false;

 Future<void> getCartData()async{

  try {
    if(!mounted)return;
    setState(() {
      isLoading = true;
    });
    final res = await _cartRepo.getCartData();
    if(!mounted) return;
    final itemCount =res?.cartData.items.length??0;
    setState(() {
      cartResponse = res;
      quantities=List.generate(itemCount, (_)=> 1);
      isLoading = false;
    });
  }  catch (e) {
    if (!mounted) return;
    setState(() {
      isLoading = false;
      print(e.toString());
    });
  }
 }

 Future<void> removeCartItem(int id)async{
   try {
     setState(() {
       isLoadingRemove = true;
     });
      await _cartRepo.removeCartItem(id);

     setState(() {
       isLoadingRemove = false;
     });

   } catch (e) {
     setState(() {
       isLoadingRemove = false;
     });
    customSnack(e.toString());
   }
 }

  @override
  void initState() {
    // TODO: implement initState


    getCartData();
    super.initState();
  }

  void onAdd(int index) {
    setState(() {
      quantities[index] ++;
    });
  }

  void onMin(int index) {
    setState(() {
      if (quantities[index] > 1) {
        quantities[index] --;
      }
    });
  }

  void onRemove(int index){
    setState(() {
      quantities[index] = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0,backgroundColor: Colors.white,scrolledUnderElevation: 0,),
      body:isLoading?
      Center(child: CupertinoActivityIndicator())
      :Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ListView.builder(
          padding: EdgeInsets.only(bottom: 100, top: 10),
          itemCount:cartResponse?.cartData.items.length??2 ,
          itemBuilder: (context, index) {
            final item = cartResponse?.cartData.items[index];
            if(item == null){
              return CupertinoActivityIndicator();
            }

            return

             CartItem(
              image:item.image ,
              title: item.name,
              spicy: item.spicy,
              number: quantities[index],
              onAdd: ()=>onAdd(index),
              onMin: ()=>onMin(index),
              onRemove: () {
                removeCartItem(item.itemId);
                getCartData();
              },
            );
          },
        ),
      ),
      bottomSheet: Container(
        padding: EdgeInsets.all(10),
        height: 100,
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 10)],
          borderRadius: BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12)),

          color: Colors.white,
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(text: 'Total', weight: FontWeight.w800, size: 20),
                Gap(10),
                CustomText(text: '\$ ${cartResponse?.cartData.totalPrice}'??"0.0", weight: FontWeight.w800, size: 20),
              ],
            ),
            Spacer(),
            CustomButton(text: 'Checkout', onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return CheckOutView(
                  totalPrice: cartResponse?.cartData.totalPrice??"0.0",
                );
              }));
            }),
          ],
        ),
      ),
    );
  }
}
