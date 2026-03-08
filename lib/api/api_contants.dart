import 'dart:convert';
import 'package:crypto/crypto.dart';

class ApiConstants {
  // Ganti dengan kunci API Marvel Anda
  static const String publicKey = 'YOUR_PUBLIC_KEY_HERE';
  static const String privateKey = 'YOUR_PRIVATE_KEY_HERE';
  
  static const String baseUrl = 'https://gateway.marvel.com/v1/public/';
  
  // Timestamp atau string acak, bisa dibuat dinamis
  static const String ts = '1';

  // Marvel API memerlukan hash dari: ts + privateKey + publicKey
  // Metode ini bisa digunakan untuk membuat hash tersebut.
  static String getHash() {
    return md5.convert(utf8.encode('$ts$privateKey$publicKey')).toString();
  }
}
