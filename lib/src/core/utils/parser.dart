import 'package:gyawun_shared/gyawun_shared.dart';
import 'package:jio_saavn/src/core/utils/download_utils.dart';
import 'package:jio_saavn/src/core/utils/thumbnail_utils.dart';

class Parser {
  static List<SectionItem> parseItems(List items) {
    final parsedItems = <SectionItem>[];
    for (final item in items) {
      if (item['type'] == 'song') {
        parsedItems.add(parseSong(item));
      } else if (item['type'] == 'playlist') {
        parsedItems.add(parsePlaylist(item));
      } else if (item['type'] == 'album') {
        parsedItems.add(parseAlbum(item));
      } else if (item['type'] == 'radio_station') {
        parsedItems.add(parseRadioStation(item));
      } else {
        // print(item);
      }
    }
    return parsedItems;
  }

  static PlayableItem parseSong(Map item) {
    // pprint(item);

    final downloadUrl =
        item['encrypted_media_url'] ??
        item['more_info']?['encrypted_media_url'];
    final album = item['album'] ?? item['more_info']?['album'];
    final albumid = item['albumid'] ?? item['more_info']?['album_id'];
    final subtitle = (item['subtitle'] ?? item['year'] ?? '').toString();

    return PlayableItem(
      id: item['id'],
      title: item['title'] ?? item['song'],
      subtitle: subtitle.isEmpty ? null : subtitle,
      endpoint: null,
      thumbnails: thumbnailsFromString(item['image']),
      type: SectionItemType.song,
      isExplicit: item['explicit_content'] == "1",
      album: album != null && albumid != null
          ? Album(id: albumid, name: album, endpoint: null)
          : null,
      artists: _parseArtists(item),
      downloadItems: downloadUrl == null
          ? null
          : DownloadUtils.listFromEncrypted(downloadUrl),
      provider: DataProvider.jiosavan,
      radioEndpoint: null,
      shuffleEndpoint: null,
    );
  }

  static SectionItem parsePlaylist(Map item) {
    return SectionItem(
      id: item['id'],
      title: item['title'],
      subtitle: item['subtitle'].toString().isEmpty
          ? null
          : item['subtitle'].toString(),
      thumbnails: thumbnailsFromString(item['image']),
      endpoint: null,
      type: SectionItemType.playlist,
      isExplicit: item["explicit_content"] == "1",
      provider: DataProvider.jiosavan,
      radioEndpoint: null,
      shuffleEndpoint: null,
    );
  }

  static SectionItem parseAlbum(Map item) {
    return SectionItem(
      id: item['id'],
      title: item['title'],
      subtitle: item['subtitle'].toString().isEmpty
          ? null
          : item['subtitle'].toString(),
      thumbnails: thumbnailsFromString(item['image']),
      artists: _parseArtists(item),
      endpoint: null,
      type: SectionItemType.album,
      isExplicit: item["explicit_content"] == "1",
      provider: DataProvider.jiosavan,
      radioEndpoint: null,
      shuffleEndpoint: null,
    );
  }

  static SectionItem parseRadioStation(Map item) {
    return SectionItem(
      id: item['id'],
      title: item['title'],
      subtitle: item['subtitle'],
      thumbnails: thumbnailsFromString(item['image']),
      endpoint: null,
      type: item['more_info']?['featured_station_type'] == "artist"
          ? SectionItemType.artist
          : SectionItemType.radioStation,
      isExplicit: item["explicit_content"] == "1",
      provider: DataProvider.jiosavan,
      radioEndpoint: null,
      shuffleEndpoint: null,
    );
  }

  static List<Artist> _parseArtists(Map? item) {
    if (item == null) return [];
    final Map artistMap =
        item['artistMap'] ?? item['more_info']?['artistMap'] as Map;
    if (artistMap['artists'] != null) {
      return (artistMap['artists'] as List)
          .map(
            (artist) =>
                Artist(id: artist['id'], name: artist['name'], endpoint: null),
          )
          .toList();
    }
    List<Artist> artists = [];
    artistMap.forEach(
      (key, val) => artists.add(Artist(id: val, name: key, endpoint: null)),
    );
    return artists;
  }
}
