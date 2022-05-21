// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:http/http.dart' as http;

void main() {
  test("Get Data Surah", () async {
    String url = "https://api.quran.sutanlab.id/surah";

    var dataSurah = await http.get(Uri.parse(url));

    var data = jsonDecode(dataSurah.body);
    print(data);
  });

  test("Get Detail Surah", () async {
    String url = "https://api.quran.sutanlab.id/surah/1";

    var detailSurah = await http.get(Uri.parse(url));

    var data = (json.decode(detailSurah.body))["data"];

    print(data);
  });
}
