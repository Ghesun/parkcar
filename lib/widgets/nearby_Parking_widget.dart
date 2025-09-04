import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkcar_youtube/models/park.dart';
import 'package:parkcar_youtube/theme/app_pallete.dart';
import 'package:parkcar_youtube/widgets/container_widget.dart';
import 'package:parkcar_youtube/widgets/stats_widget.dart';

class NearbyParkingWidget extends StatelessWidget {
  const NearbyParkingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      title: "Browse \n Categories",
      actionText: 'View All',
      onActionTap: () {},
      chlid: SizedBox(
        height: 220, // kasih tinggi biar widget keliatan
        child: ListView.separated(
          scrollDirection: Axis.horizontal, // scroll ke samping
          itemCount: parks.length,
          separatorBuilder: (context, index) =>
          const SizedBox(width: 16), // jarak antar item
          itemBuilder: (context, index) {
            return NearbyParkingItem(
              park: parks[index],
            ); // pake widget custom kamu
          },
        ),
      ),
    );
  }
}

class NearbyParkingItem extends StatelessWidget {
  final Park park;
  const NearbyParkingItem({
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
      child: Column(children: [
        image(),
        const Gap(10),
        content(),
      ]),
    );
  }

  Column content() {
    return Column(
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
        SizedBox(
          width: 170,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              StatsWidget(
                text: park.distance,
                icon: 'assets/svgs/routing.svg',
              ),
              StatsWidget(
                text: park.price,
                icon: 'assets/svgs/dollar.svg',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Container image() {
    return Container(
      height: 100,
      width: 170,
      padding: const EdgeInsets.all(10),
      alignment: Alignment.topLeft,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(14),
        image: DecorationImage(
          image: AssetImage(park.image),
          fit: BoxFit.cover,
        ),
      ),
      child: (park.type != null && park.typeText != null)
          ? Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: park.type == ParkType.discount
              ? AppPallete.colorPink
              : AppPallete.colorPrimaryDark,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Text(
          park.typeText!.toUpperCase(),
          style: GoogleFonts.plusJakartaSans(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: AppPallete.white,
          ),
        ),
      )
          : null,
    );
  }
}
