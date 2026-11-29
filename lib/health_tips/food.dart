import 'package:zen_health/widget/menu_container.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../constants/image_constants.dart';
import '../information/food_information.dart';
import 'package:zen_health/constants/color_constants.dart';
import '../widget/glass_back_button.dart';




class Food extends StatelessWidget {
  const Food({super.key, required this.bmi,required this.heroTag,});
  final double bmi;
  final String heroTag;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Food Diet",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 1.0,
            color: AppColors.textDarkGreen,
          ),
        ),
        leading: const GlassBackButton(),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.bgLightGreen, AppColors.bgGreenAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.zero,
            scrollDirection: Axis.vertical,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Hero(
                  tag: heroTag,
                  child: CachedNetworkImage(
                    imageUrl: "${ImageConstants.imageBaseURL}assets/food/food.webp",
                    width: 300,
                    height: 300,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.lightGreen,
                      ),
                    ),
                    errorWidget: (context, url, error) => const Icon(
                      Icons.image_outlined,
                      size: 40,
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                  child: Wrap(
                    runSpacing: 20.0,
                    spacing: 30.0,
                    children: [
                      MenuContainer(title: "Breakfast", path: "assets/food/morning.webp",data: breakfast,),
                      MenuContainer(title: "Lunch", path: "assets/food/lunch.webp",data: lunch,),
                      MenuContainer(title: "Snacks", path: "assets/food/snacks.webp",data: snacks,),
                      MenuContainer(title: "Dinner", path: "assets/food/dinner.webp",data: dinner,),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
