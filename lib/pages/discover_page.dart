import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkcar_youtube/widgets/categories_widget.dart';
import 'package:parkcar_youtube/widgets/hero_widget.dart';
import 'package:parkcar_youtube/widgets/inprogres_widget.dart';
import 'package:parkcar_youtube/widgets/more_widget.dart';
import 'package:parkcar_youtube/widgets/nearby_Parking_widget.dart';
import '../theme/app_pallete.dart';



class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFFBFBFB),
      bottomNavigationBar: bottomNavigationBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeroWidget(),
            Gap(20),
            InprogresWidget(),
            Gap(20),
            NearbyParkingWidget(),
            Gap(20),
            CategoriesWidget(),
            Gap(20),
            MoreWidget(),
          ],
        ),
      ),
    );
  }

  BottomNavigationBar bottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppPallete.white,
      selectedItemColor: AppPallete.colorPrimary,
      unselectedItemColor: AppPallete.colorGray,
      showSelectedLabels: true,
      selectedLabelStyle: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      unselectedLabelStyle: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      items: [
        bottomNavigationBarItem(
          icon: 'assets/svgs/discover.svg',
          label: 'Discover',
        ),
        bottomNavigationBarItem(
          icon: 'assets/svgs/orders.svg',
          label: 'Orders',
        ),
        bottomNavigationBarItem(
          icon: 'assets/svgs/wallet.svg',
          label: 'Wallet',
        ),
        bottomNavigationBarItem(
          icon: 'assets/svgs/setting.svg',
          label: 'Setting',
        ),

      ],
    );
  }

  BottomNavigationBarItem bottomNavigationBarItem({
    required String label,
    required String icon,
}) {
    return BottomNavigationBarItem(
        icon: SvgPicture.asset(
          icon ,
        colorFilter: const ColorFilter.mode(AppPallete.colorGray, BlendMode.srcIn
           ),
          ),
        activeIcon:  SvgPicture.asset(
          icon ,
          colorFilter: const ColorFilter.mode(AppPallete.colorPrimary, BlendMode.srcIn
          ),
        ),
        label: label ,
      );
  }
}

