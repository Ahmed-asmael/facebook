class CropRect {
  const CropRect(this.left, this.top, this.width, this.height);

  final double left;
  final double top;
  final double width;
  final double height;
}

class Crops {
  static const CropRect createStory = CropRect(0.01, 0.0, 0.22, 0.66);
  static const CropRect story2 = CropRect(0.26, 0.01, 0.225, 0.98);
  static const CropRect story3 = CropRect(0.52, 0.01, 0.225, 0.98);
  static const CropRect story4 = CropRect(0.775, 0.01, 0.215, 0.98);
  static const CropRect userAvatar = CropRect(0.04, 0.26, 0.098, 0.47);
  static const CropRect routeProfile = CropRect(0.037, 0.05, 0.113, 0.105);
  static const CropRect routePost = CropRect(0.0, 0.207, 1.0, 0.65);
}