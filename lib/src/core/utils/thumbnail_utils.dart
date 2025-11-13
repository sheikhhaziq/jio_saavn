import 'package:gyawun_shared/gyawun_shared.dart';

List<Thumbnail> thumbnailsFromString(String imageUrl) {
  final url = imageUrl.replaceAll('http:', 'https:');
  return [
    Thumbnail(
      width: 50,
      height: 50,
      url: url.replaceAll('150x150', '50x50').replaceAll('500x500', '50x50'),
    ),
    Thumbnail(
      width: 150,
      height: 150,
      url: url.replaceAll('50x50', '150x150').replaceAll('500x500', '150x150'),
    ),
    Thumbnail(
      width: 500,
      height: 500,
      url: url.replaceAll('150x150', '500x500').replaceAll('50x50', '500x500'),
    ),
  ];
}
