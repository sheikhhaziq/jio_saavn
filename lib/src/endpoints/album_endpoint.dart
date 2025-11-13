import 'package:gyawun_shared/gyawun_shared.dart';
import 'package:jio_saavn/src/client.dart';
import 'package:jio_saavn/src/core/endpoints.dart';
import 'package:jio_saavn/src/core/utils/parser.dart';
import 'package:jio_saavn/src/core/utils/thumbnail_utils.dart';

class AlbumEndpoint extends BaseClient {
  AlbumEndpoint(super.options);
  Future<Page> detailsById(String id) async {
    final response = await request(
      call: endpoints.albums.id,
      queryParameters: {'albumid': id},
    );
    final List songs = response['songs'];
    final items = songs.map((song) => Parser.parseSong(song)).toList();
    final Map modulesMap = response['modules'];
    final modules = modulesMap.values
        .map(
          (module) => Module(
            title: module['title'],
            source: module['source'],
            params: module['params'],
          ),
        )
        .toList();
    return Page(
      provider: DataProvider.jiosavan,

      header: PageHeader(
        id: response['albumid'],
        title: response['name'],
        subtitle: response['year'],
        description: null,
        thumbnails: thumbnailsFromString(response['image']),
        playEndpoint: null,
        radioEndpoint: null,
        shuffleEndpoint: null,
        modules: modules,
      ),
      sections: [
        Section(
          title: null,
          items: items,
          trailing: null,
          type: SectionType.singleColumn,
          provider: DataProvider.jiosavan,
        ),
      ],
    );
  }
}
