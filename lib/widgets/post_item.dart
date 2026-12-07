import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_images.dart';
import '../core/app_text_styles.dart';
import '../core/crop_rects.dart';
import 'cropped_image.dart';

class PostItem extends StatelessWidget {
  const PostItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              ClipOval(
                child: CroppedImage(
                  asset: AppImages.postCard,
                  rect: Crops.routeProfile,
                  width: 44,
                  height: 44,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Route', style: AppTextStyles.titleMedium),
                  Row(
                    children: [
                      Text(
                        '8h · ',
                        style: TextStyle(fontSize: 12, color: AppColors.gray),
                      ),
                      Icon(Icons.public, size: 12, color: AppColors.gray),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              const Icon(Icons.more_horiz, color: AppColors.black),
            ],
          ),
        ),
        CroppedImage(
          asset: AppImages.postCard,
          rect: Crops.routePost,
          width: double.infinity,
        ),
        const Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.favorite_border, color: AppColors.black, size: 26),
              SizedBox(width: 16),
              Icon(Icons.chat_bubble_outline, color: AppColors.black, size: 24),
              SizedBox(width: 16),
              Icon(Icons.send_outlined, color: AppColors.black, size: 24),
              Spacer(),
              Icon(Icons.bookmark_border, color: AppColors.black, size: 26),
            ],
          ),
        ),
      ],
    );
  }
}