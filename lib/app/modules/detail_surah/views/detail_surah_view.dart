import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
        title: Text('${surah.name!.transliteration!.en}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              child: FutureBuilder<detail_surah.DetailSurah>(
                  future: controller.detailSurah("${surah.number}"),
                  builder: (context, snapshot) {
                    return ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: snapshot.data?.verses?.length ?? 0,
                        itemBuilder: (context, index) {
                          detail_surah.Verse? ayah = snapshot.data?.verses?[index];

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          "assets/stars.svg",
                                          height: 40,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                        Text(
                                          '${index + 1}',
                                          style: Theme.of(context).textTheme.bodyText2,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  IconButton(onPressed: () {}, icon: const Icon(Icons.share)),
                                  IconButton(onPressed: () {}, icon: const Icon(Icons.bookmark)),
                                  IconButton(onPressed: () {}, icon: const Icon(Icons.play_arrow)),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          margin: const EdgeInsets.symmetric(horizontal: 12),
                                          child: Text(
                                            '${ayah?.text?.arab}',
                                            style: Theme.of(context).textTheme.headline3,
                                            textAlign: TextAlign.end,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    margin: const EdgeInsets.symmetric(horizontal: 12),
                                    child: Text(
                                      '${ayah?.text?.transliteration?.en}',
                                      textAlign: TextAlign.end,
                                      style: const TextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                              ),
                              Container(
                                margin: const EdgeInsets.symmetric(horizontal: 12),
                                child: Text(
                                  '${ayah?.translation?.en}',
                                  textAlign: TextAlign.start,
                                  style: const TextStyle(
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              const Divider(
                                height: 24,
                                thickness: 1.5,
                              ),
                              const SizedBox(height: 16),
                            ],
                          );
                        });
                  }),
            )
          ],
        ),
      ),
    );
  }
}
