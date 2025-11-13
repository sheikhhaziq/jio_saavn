import 'package:dio/dio.dart';
import 'package:jio_saavn/src/endpoints/album_endpoint.dart';
import 'package:jio_saavn/src/endpoints/home_endpoint.dart';

class JioSaavn {
  final HomeEndpoint home;
  final AlbumEndpoint albums;

  JioSaavn([BaseOptions? options])
    : home = HomeEndpoint(options),
      albums = AlbumEndpoint(options);
}
