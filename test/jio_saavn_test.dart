import 'package:jio_saavn/src/endpoints/album_endpoint.dart';
import 'package:jio_saavn/src/endpoints/home_endpoint.dart';
import 'package:jio_saavn/src/endpoints/station_endpoint.dart';
import 'package:test/test.dart';

void main() {
  group('A group of tests', () {
    final homeEndpoint = HomeEndpoint(null);
    final stationEndpoint = StationEndpoint(null);
    final albumEndpoint = AlbumEndpoint(null);

    setUp(() {
      // Additional setup goes here.
    });

    test('First Test', () async {
      await homeEndpoint.getLaunchData();
    });
    test('radio Test', () async {
      final res = await stationEndpoint.getStationId(
        names: ["Alka Yagnik"],
        stationType: "artist",
      );
      print(res);
    });

    test('Albumdetails Test', () async {
      final res = await albumEndpoint.detailsById("69547529");
      print(res.toMap());
    });
  });
}
