import 'package:gyawun_shared/gyawun_shared.dart';
import 'package:jio_saavn/src/client.dart';
import 'package:jio_saavn/src/core/endpoints.dart';
import 'package:jio_saavn/src/core/models/saavn_section_trailing.dart';
import 'package:jio_saavn/src/core/utils/parser.dart';

class HomeEndpoint extends BaseClient {
  HomeEndpoint(super.options);
  Future<Page> getLaunchData() async {
    final response = await request(
      call: endpoints.launchData.call,
      isAPIv4: endpoints.launchData.v4,
    );
    final modules = response['modules'] as Map;
    final List<Section> sections = [];
    for (final module in modules.values) {
      final items = Parser.parseItems(response[module['source']]);
      sections.add(
        Section(
          title: module['title'],
          items: items,
          trailing:
              module["view_more"] is Map && module["view_more"]['api'] != null
              ? SaavnSectionTrailing(
                  text: 'More',
                  api: module["view_more"]['api'],
                  isPlayable: false,
                  pageParam: module["view_more"]['page_param'],
                  sizeParam: module["view_more"]['size_param'],
                )
              : null,
          // trailing: module["view_more"] is Map ? module["view_more"] : null,
          provider: DataProvider.jiosavan,
        ),
      );
    }
    return Page(
      header: null,
      sections: sections,
      provider: DataProvider.jiosavan,
    );
  }
}
