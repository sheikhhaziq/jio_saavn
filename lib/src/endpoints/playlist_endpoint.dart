import 'package:jio_saavn/src/client.dart';

class PlaylistEndpoint extends BaseClient {
  Future detailsById(String id) async {
    // api v4 does not contain media_preview_url
    // final response = await request(
    //   call: endpoints.albums.id,
    //   queryParameters: {'albumid': id},
    // );

    // pprint(response);
  }
}
