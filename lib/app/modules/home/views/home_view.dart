import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:quran_app/app/data/model/surah.dart';
import 'package:quran_app/app/routes/app_pages.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quran App'),
      ),
      body: FutureBuilder<List<Surah>>(
        future: controller.getAllSurah(),
        builder: (context, snapshot) {
          if (snapshot.hasData && snapshot.connectionState == ConnectionState.done) {
            return ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                Surah surah = snapshot.data![index];

                return GestureDetector(
                  onTap: () {
                    Get.toNamed(Routes.DETAIL_SURAH, arguments: surah);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SvgPicture.asset(
                              "assets/stars.svg",
                              height: 40,
                              color: Colors.black,
                            ),
                            Text(
                              '${surah.number}',
                              style: Theme.of(context).textTheme.bodyText2,
                            ),
                          ],
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${surah.name!.transliteration!.id}',
                              style: Theme.of(context).textTheme.bodyText2,
                            ),
                            Row(
                              children: [
                                Text(
                                  '${surah.revelation!.arab} - ',
                                  style: Theme.of(context).textTheme.bodyText2,
                                ),
                                Text(
                                  '${surah.numberOfVerses} VERSES',
                                  style: Theme.of(context).textTheme.bodyText2,
                                ),
                              ],
                            ),
                            const Divider(
                              color: Colors.white,
                              indent: 3,
                              height: 3,
                              thickness: 3,
                            )
                          ],
                        ),
                        const Spacer(),
                        Text(
                          '${surah.name!.short}',
                          style: Theme.of(context).textTheme.headline4,
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
