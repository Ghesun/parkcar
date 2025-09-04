import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkcar_youtube/models/categoriy.dart';
import 'package:parkcar_youtube/models/park.dart';
import 'package:parkcar_youtube/theme/app_pallete.dart';
import 'package:parkcar_youtube/widgets/container_widget.dart';
import 'package:parkcar_youtube/widgets/stats_widget.dart';

class CategoriesWidget extends StatelessWidget {
  const CategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      title: "Nearby \n  Categories",
      actionText: 'View All',
      onActionTap: () {},
      chlid: SizedBox(
        height: 120, // kasih tinggi biar widget keliatan
        child: ListView.separated(
          scrollDirection: Axis.horizontal, // scroll ke samping
          itemCount: categories.length,
          separatorBuilder: (context, index) =>
          const SizedBox(width: 16), // jarak antar item
          itemBuilder: (context, index) {
            return CategoriyItem(
              category: categories[index],
            ); // pake widget custom kamu
          },
        ),
      ),
    );
  }
}

class CategoriyItem extends StatelessWidget {
  final Category category;
  const CategoriyItem({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppPallete.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(category.icon,width:50,height: 50,
            ),
        const Gap(8),
        Text(category.name  ,style: GoogleFonts.plusJakartaSans(fontSize: 14,fontWeight: FontWeight.bold,color: AppPallete.colorTextSecondary),),

      ]),
    );
   }
  }