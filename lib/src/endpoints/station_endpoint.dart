import 'package:jio_saavn/src/client.dart';
import 'package:jio_saavn/src/core/endpoints.dart';

class StationEndpoint extends BaseClient {
  StationEndpoint(super.options);
  Future getStationId({
    String language = "",
    String stationType = "",
    List<String> names = const [],
  }) async {
    final params = <String, dynamic>{
      "language": language,
      "name": names[0],
      "api_version": 4,
      "__call": "webradio.createFeaturedStation",
    };
    String endpoint = "";
    if (stationType == "featured") {
      endpoint = endpoints.radio.featuredRadio;
    } else if (stationType == "artist") {
      params['query'] = names[0];
      endpoint = endpoints.radio.artistRadio;
    } else if (stationType == 'entyty') {
      params['entity_id'] = names.map((e) => '"$e"').toList();
      params['entity_type'] = 'queue';
      endpoint = endpoints.radio.entityRadio;
    }

    final response = await request(call: endpoint, queryParameters: params);
    return response;
  }
}
