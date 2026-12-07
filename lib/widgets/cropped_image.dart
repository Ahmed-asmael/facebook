import 'package:flutter/material.dart';
import '../core/crop_rects.dart';

class CroppedImage extends StatelessWidget {
  const CroppedImage({
    super.key,
    required this.asset,
    required this.rect,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
  });

  final String asset;
  final CropRect rect;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final alignX =
    rect.width >= 1 ? 0.0 : (2 * rect.left) / (1 - rect.width) - 1;
    final alignY =
    rect.height >= 1 ? 0.0 : (2 * rect.top) / (1 - rect.height) - 1;

    return SizedBox(
      width: width,
      height: height,
      child: FittedBox(
        fit: fit,
        clipBehavior: Clip.hardEdge,
        child: ClipRect(
          child: Align(
            alignment: Alignment(alignX, alignY),
            widthFactor: rect.width,
            heightFactor: rect.height,
            child: Image.asset(asset),
          ),
        ),
      ),
    );
  }
}