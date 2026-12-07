import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_images.dart';
import '../core/crop_rects.dart';
import 'cropped_image.dart';

class CreateStoryItem extends StatelessWidget {
  const CreateStoryItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 220,
      margin: const EdgeInsets.only(right: 8),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          Column(
            children: [
              CroppedImage(
                asset: AppImages.storiesRow,
                rect: Crops.createStory,
                width: 120,
                height: 165,
                fit: BoxFit.cover,
              ),
              const Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Create a Story',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 151,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: AppColors.blue,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2),
                ),
                child: const Icon(
                  Icons.add,
                  color: AppColors.white,
                  size: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StoryItem extends StatelessWidget {
  const StoryItem({super.key, required this.rect});

  final CropRect rect;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 220,
      margin: const EdgeInsets.only(right: 8),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: CroppedImage(
        asset: AppImages.storiesRow,
        rect: rect,
        width: 120,
        height: 220,
        fit: BoxFit.cover,
      ),
    );
  }
}