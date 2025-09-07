import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_c16/core/theme/app_colors.dart';
import 'package:islami_c16/models/sura.dart';

class SuraDetailes extends StatefulWidget {
  static const String route = 'sura';
  SuraDetailes({super.key});

  @override
  State<SuraDetailes> createState() => _SuraDetailesState();
}

class _SuraDetailesState extends State<SuraDetailes> {
  Sura? sura;

  String suraDetails = '';
  List ayat = [];

  @override
  Widget build(BuildContext context) {
    sura ??= ModalRoute.of(context)!.settings.arguments as Sura;
    if (suraDetails.isEmpty) {
      readSura(sura!.id);
    }
    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: AppColor.secondaryColor),
        ),
        title: Text(
          sura?.suraNameEn ?? "",
          style: TextStyle(
            color: AppColor.secondaryColor,
            fontWeight: FontWeight.w700,
            fontSize: 20,
            fontFamily: 'jana',
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset('assets/images/left_corner.png'),
                  Text(
                    sura?.suraNameAr ?? "",
                    style: TextStyle(
                      fontFamily: 'jana',
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColor.secondaryColor,
                    ),
                  ),
                  Image.asset('assets/images/right_corner.png'),
                ],
              ),
              if (suraDetails.isEmpty)
                Center(
                  child: CircularProgressIndicator(
                    color: AppColor.secondaryColor,
                  ),
                ),
              if (suraDetails.isNotEmpty)
                Text.rich(
                  textDirection: TextDirection.rtl,
                  TextSpan(
                    children: ayat.map((aya) {
                      int ayaNumber = ayat.indexOf(aya);
                      return TextSpan(
                        text: aya,
                        children: [
                          TextSpan(
                            text: ' [${ayaNumber + 1}] ',
                            style: TextStyle(
                              color: AppColor.white,
                              fontSize: 20,
                              fontFamily: 'jana',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                    style: TextStyle(
                      color: AppColor.secondaryColor,
                      fontSize: 20,
                      fontFamily: 'jana',
                      height: 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void readSura(int id) async {
    suraDetails = await rootBundle.loadString('assets/suras/$id.txt');
    suraDetails = suraDetails.trim();
    ayat = suraDetails.split('\n');
    setState(() {});
  }
}
