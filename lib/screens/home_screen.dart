import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_images.dart';
import '../core/crop_rects.dart';
import '../widgets/cropped_image.dart';
import 'feed_tab.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.white,
          surfaceTintColor: AppColors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          titleSpacing: 16,
          title: const Text(
            'facebook',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              letterSpacing: -1,
              color: AppColors.blue,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.add_circle,
                color: AppColors.black,
                size: 28,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.search,
                color: AppColors.black,
                size: 28,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.messenger,
                color: AppColors.black,
                size: 26,
              ),
            ),
            const SizedBox(width: 8),
          ],
          bottom: TabBar(
            indicatorColor: AppColors.blue,
            labelColor: AppColors.blue,
            unselectedLabelColor: AppColors.gray,
            tabs: [
              const Tab(icon: Icon(Icons.home)),
              const Tab(icon: Icon(Icons.ondemand_video_outlined)),
              const Tab(icon: Icon(Icons.storefront_outlined)),
              const Tab(icon: Icon(Icons.account_circle_outlined)),
              const Tab(icon: Icon(Icons.notifications_none)),
              Tab(
                icon: ClipOval(
                  child: CroppedImage(
                    asset: AppImages.whatsOnMind,
                    rect: Crops.userAvatar,
                    width: 26,
                    height: 26,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            FeedTab(),
            SizedBox(),
            SizedBox(),
            SizedBox(),
            SizedBox(),
            SizedBox(),
          ],
        ),
      ),
    );
  }
}