import 'package:flutter/material.dart';
import 'package:islami_c16/core/app_const/app_const.dart';
import 'package:islami_c16/core/theme/app_colors.dart';
import 'package:islami_c16/models/sura.dart';
import 'package:islami_c16/modules/layout/tabs/quran_tab/widgets/sura_card.dart';
import 'package:islami_c16/modules/layout/tabs/quran_tab/widgets/sura_seatch_text_field.dart';
import 'package:islami_c16/modules/sura_detailes/sura_detailes.dart';

class QuranTab extends StatefulWidget {
  QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  TextEditingController search = TextEditingController();
  List<Sura> quran = [];
  List<Sura> searched = [];
  @override
  void initState() {
    super.initState();
    readQuran();
    search.addListener(() {
      if (search.text.isEmpty) {
        searched = quran;
      } else {
        searched = [];
        searched = quran
            .where(
              (sura) =>
                  sura.suraNameAr.trim().contains(search.text.trim()) ||
                  sura.suraNameEn.trim().toLowerCase().contains(
                    search.text.trim().toLowerCase(),
                  ),
            )
            .toList();
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/quran_image.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.asset('assets/images/app_logo.png')),
            SizedBox(height: 20),
            SuraSeatchTextField(controller: search),
            SizedBox(height: 20),
            Text(
              'Suras List',
              style: TextStyle(
                color: AppColor.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: 'jana',
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.separated(
                itemCount: searched.length,
                itemBuilder: (_, index) => InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      SuraDetailes.route,
                      arguments: searched[index],
                    );
                  },
                  child: SuraCard(
                    sura: Sura(
                      id: searched[index].id,
                      ayaNumbers: searched[index].ayaNumbers,
                      suraNameAr: searched[index].suraNameAr,
                      suraNameEn: searched[index].suraNameEn,
                    ),
                  ),
                ),
                separatorBuilder: (_, index) =>
                    Divider(indent: 20, endIndent: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void readQuran() {
    for (int i = 0; i < arabicAuranSuras.length; i++) {
      quran.add(
        Sura(
          id: i + 1,
          ayaNumbers: AyaNumber[i],
          suraNameAr: arabicAuranSuras[i],
          suraNameEn: englishQuranSurahs[i],
        ),
      );
    }
    searched = quran;
  }
}
