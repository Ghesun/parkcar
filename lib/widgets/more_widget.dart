import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:parkcar_youtube/models/park.dart';
import 'package:parkcar_youtube/theme/app_pallete.dart';
import 'package:parkcar_youtube/widgets/container_widget.dart';
import 'package:parkcar_youtube/widgets/stats_widget.dart';

class MoreWidget extends StatelessWidget {
  const MoreWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      title: "Nearby \n  Categories",
      actionText: 'View All',
      onActionTap: () {},
      chlid: SizedBox(
        height: 400, // kasih tinggi biar ListView bisa scroll
        child: ListView.separated(
          scrollDirection: Axis.vertical, // scroll ke bawah
          itemCount: freshlots.length,
          separatorBuilder: (context, index) =>
          const SizedBox(height: 16), // jarak antar item ke bawah
          itemBuilder: (context, index) {
            return MoreItem(
              park: freshlots[index],
            );
          },
        ),
      ),
    );
  }
}

class MoreItem extends StatelessWidget {
  final Park park;
  const MoreItem({
    super.key,
    required this.park,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppPallete.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 76,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage(park.image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Gap(16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                park.title,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppPallete.colorTextSecondary,
                ),
              ),
              const Gap(8),
              Row(
                children: [
                  StatsWidget(
                    icon: 'assets/svgs/routing.svg',
                    text: park.distance,
                  ),
                  const Gap(4),
                  StatsWidget(
                    icon: 'assets/svgs/dollar.svg',
                    text: park.price,
                  ),
                ],
              ),
              const Gap(8),
              Row(
                children: [
                  RatingStars(
                    valueLabelVisibility: false,
                    starSize: 18,
                    starSpacing: 2,
                    value: park.rating ?? 0, // ✅ sudah diganti dari ratingStar
                    starColor: AppPallete.colorOrange,
                    starOffColor: AppPallete.colorDisable,
                    starBuilder: (index, color) {
                      return SvgPicture.asset(
                        'assets/svgs/star.svg',
                        colorFilter:
                        ColorFilter.mode(color!, BlendMode.srcIn),
                      );
                    },
                  ),
                  const Gap(2),
                  Text(
                    NumberFormat("#,###").format(park.ratingCount ?? 0), // ✅ format bener
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppPallete.colorPrimaryDark,
                    ),
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
