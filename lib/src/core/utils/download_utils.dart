import 'dart:convert';
import 'dart:typed_data';

import 'package:dart_des/dart_des.dart';
import 'package:gyawun_shared/gyawun_shared.dart';

class DownloadUtils {
  static String urlFromEncrypted(String encryptedUrl) {
    const String key = '38346591';
    final DES desECB = DES(key: key.codeUnits);

    final Uint8List encrypted = base64.decode(encryptedUrl);
    final List<int> decrypted = desECB.decrypt(encrypted);
    final String decoded = utf8
        .decode(decrypted)
        .replaceAll(RegExp(r'\.mp4.*'), '.mp4')
        .replaceAll(RegExp(r'\.m4a.*'), '.m4a')
        .replaceAll(RegExp(r'\.mp3.*'), '.mp3');
    return decoded.replaceAll('http:', 'https:');
  }

  static List<DownloadItem> listFromEncrypted(String encryptedUrl) {
    final url = urlFromEncrypted(encryptedUrl);
    return [
      DownloadItem(
        quality: 96,
        url: url.replaceAll("_160", "_96").replaceAll("_320", "_96"),
      ),
      DownloadItem(
        quality: 160,
        url: url.replaceAll("_96", "_160").replaceAll("_320", "_160"),
      ),
      DownloadItem(
        quality: 320,
        url: url.replaceAll("_96", "_320").replaceAll("_160", "_320"),
      ),
    ];
  }
}
