import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:quran_app/app/data/model/surah.dart';
import 'package:quran_app/app/data/model/detail_surah.dart' as detail_surah;

import '../controllers/detail_surah_controller.dart';

class DetailSurahView extends GetView<DetailSurahController> {
  DetailSurahView({Key? key}) : super(key: key);

  final Surah surah = Get.arguments;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${surah.name!.transliteration!.id}'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<detail_surah.DetailSurah>(
              future: controller.detailSurah('${surah.number}'),
              builder: (context, snapshot) {
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: snapshot.data?.verses?.length ?? 0,
                  itemBuilder: ((context, index) {
                    detail_surah.Verse ayah = snapshot.data!.verses![index];
                    return Card(
                      color: Theme.of(context).primaryColor,
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(
                          ayah.text!.arab!,
                          textAlign: TextAlign.end,
                          style: const TextStyle(fontSize: 20),
                        ),
                      ),
                    );
                  }),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
