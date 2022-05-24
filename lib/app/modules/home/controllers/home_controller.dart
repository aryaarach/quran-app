import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quran_app/app/data/model/surah.dart';

class HomeController extends GetxController {
  Future<List<Surah>> getAllSurah() async {
    String url = "https://api.quran.sutanlab.id/surah";

    var dataSurah = await http.get(Uri.parse(url));

    List data = (json.decode(dataSurah.body) as Map<String, dynamic>)["data"];

    return data.map((e) => Surah.fromJson(e)).toList();
  }
}
