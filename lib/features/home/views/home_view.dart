import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:gap/gap.dart';
import 'package:hungry/features/home/data/repo/product_repo.dart';

import 'package:hungry/features/home/widgets/card_item.dart';
import 'package:hungry/features/home/widgets/food_category.dart';
import 'package:hungry/features/home/widgets/search_field.dart';
import 'package:hungry/features/home/widgets/user_header.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../Core/network/api_error.dart';
import '../../../shared/custom_snack.dart';
import '../../auth/data/auth_repo.dart';
import '../../auth/data/user_model.dart';
import '../../product/views/product_details_view.dart';
import '../data/models/product_model.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<String> category = ['All', 'Combos', 'Sliders', 'Classic'];
  int selectedIndex = 0;
  AuthRepo authRepo = AuthRepo();
  UserModel? userModel;
  TextEditingController controller = TextEditingController();

  final ProductRepo _productRepo = ProductRepo();
  List<ProductModel>? products;
  List<ProductModel>? allproducts;

  Future<void> getProfileData() async {
    try {
      final user = await authRepo.getProfileData();
      setState(() {
        userModel = user;
      });
    } catch (e) {
      String errorMsg = "error get profile Data ";
      if (e is ApiError) {
        errorMsg = e.message;
      }
      ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
    }
  }

  Future<void> getProducts() async {
    final res = await _productRepo.getProducts();
    setState(() {
      products = res;
      allproducts = res;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    getProducts();
    getProfileData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Skeletonizer(
        enabled: products == null,
        child: Scaffold(
          body: CustomScrollView(
            slivers: [
              //header
              SliverAppBar(
                elevation: 0,
                pinned: true,
                scrolledUnderElevation: 0,
                backgroundColor: Colors.white,
                toolbarHeight: 170,
                automaticallyImplyLeading: false,
                flexibleSpace: Padding(
                  padding: EdgeInsets.only(top: 40, right: 20, left: 20),
                  child: Column(
                    children: [
                      UserHeader(
                        userName: userModel?.name ?? "",
                        profileImage:
                            userModel?.image ??
                            "https://img.freepik.com/premium-vector/man-avatar-profile-picture-vector-illustration_268834-538.jpg",
                      ),
                      Gap(20),
                      SearchField(
                        controller: controller,
                        onChanged: (value){
                          final query = value.toLowerCase();
                          setState(() {
                            products =allproducts?.where((p)=>p.name.toLowerCase().startsWith(query)).toList();
                          });
                        },
                      ),
                      Gap(10),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 5,
                  ),
                  child: FoodCategory(
                    selectedIndex: selectedIndex,
                    category: category,
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    childCount: products?.length ?? 6,
                    (context, index) {
                      final product = products?[index];
                      if (product == null) {
                        return CupertinoActivityIndicator(color: Colors.grey);
                      }

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return ProductDetailsView(
                                  productId: product.id,
                                  productPrice: product.price,
                                );
                              },
                            ),
                          );
                        },
                        child: CardItem(
                          image: product.image,
                          text: product.name,
                          desc: product.desc.substring(0, 30),
                          rate: product.rate,
                        ),
                      );
                    },
                  ),

                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.7,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
