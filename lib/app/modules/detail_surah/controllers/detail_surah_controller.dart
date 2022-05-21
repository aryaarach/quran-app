import 'dart:convert';

import 'package:get/get.dart';
import 'package:quran_app/app/model/detail_surah.dart';

import 'package:http/http.dart' as http;

class DetailSurahController extends GetxController {
  Future<DetailSurah> detailSurah(String id) async {
    String url = "https://api.quran.sutanlab.id/surah/$id";

    var detailSurah = await http.get(Uri.parse(url));

    var data = (json.decode(detailSurah.body))["data"];

    return DetailSurah.fromJson(data);
  }
}
