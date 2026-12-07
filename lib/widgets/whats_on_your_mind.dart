import 'package:flutter/material.dart';
import '../core/app_images.dart';
import '../core/app_text_styles.dart';
import '../core/crop_rects.dart';
import 'cropped_image.dart';

class WhatsOnYourMind extends StatelessWidget {
  const WhatsOnYourMind({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          ClipOval(
            child: CroppedImage(
              asset: AppImages.whatsOnMind,
              rect: Crops.userAvatar,
              width: 40,
              height: 40,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "What's in Your Mind?",
                hintStyle: AppTextStyles.bodyLarge,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Icon(
            Icons.photo_library,
            color: Color(0xFF45BD62),
            size: 28,
          ),
        ],
      ),
    );
  }
}