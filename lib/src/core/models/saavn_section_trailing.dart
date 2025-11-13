import 'package:gyawun_shared/gyawun_shared.dart';

class SaavnSectionTrailing extends SectionTrailing {
  final String? pageParam;
  final String? sizeParam;
  final String? api;
  SaavnSectionTrailing({
    required super.text,
    super.endpoint,
    required this.api,
    required super.isPlayable,
    required this.pageParam,
    required this.sizeParam,
  });
}
