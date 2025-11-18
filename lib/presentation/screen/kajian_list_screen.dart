import 'package:bitaqwa/data/data_list_kajian.dart';
import 'package:bitaqwa/presentation/screen/detail_kajian_screen.dart';
import 'package:bitaqwa/presentation/widget/kajian_card.dart';
import 'package:bitaqwa/utils/color_constant.dart';
import 'package:flutter/material.dart';

class KajianListScreen extends StatelessWidget {

  final String title;

  const KajianListScreen({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFFE4F2FD),
        appBar: AppBar(
          backgroundColor: ColorConstant.colorPrimary,
          title: Text(
            title,
            style: TextStyle(
              fontFamily: "PoppinsMedium",
              color: Colors.white,
            ),
          ),
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: 30,
              )
          ),
        ),
        body: ListView.builder(
          itemCount: getKajianList.length,
          itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => DetailKajianScreen(
                                    account: getKajianList[index]['account'] ?? "account is not available",
                                    ustadz: getKajianList[index]['ustadz'] ?? "ustaz is not available",
                                    title: getKajianList[index]['title'] ?? "title is not available",
                                    description: getKajianList[index]['description'] ?? "description is not available",
                                    youtubeurl: getKajianList[index]['url']!,
                                )
                            ),
                          );
                        },
                        child: KajianCard(
                            thumbnail: getKajianList[index]['thumbnail']!,
                            title:getKajianList[index]['title']!,
                            account: getKajianList[index]['account']!,
                            ustadz: getKajianList[index]['ustadz']!,
                        ),
                      );
                    },
                )
        );
  }
}

