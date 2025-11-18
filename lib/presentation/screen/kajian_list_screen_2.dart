import 'package:bitaqwa/data/data_list_kajian.dart';
import 'package:bitaqwa/presentation/screen/detail_kajian_screen.dart';
import 'package:bitaqwa/utils/color_constant.dart';
import 'package:flutter/material.dart';

class KajianListScreen2 extends StatelessWidget {

  final String title;

  const KajianListScreen2({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFFE4F2FD),
        appBar: AppBar(
          backgroundColor: ColorConstant.colorPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(30)
            )
          ),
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
          itemBuilder: (context, index){
            return GestureDetector(
              onTap: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailKajianScreen(
                        account: getKajianList[index]['account']!,
                        ustadz: getKajianList[index]['ustadz']!,
                        title: getKajianList[index]['title']!,
                        description: getKajianList[index]['description']!,
                        youtubeurl: getKajianList[index]['url']!
                    )
                    )
                );
              },
              child: Card(
                margin: EdgeInsets.all(12),
                elevation: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12)
                      ),
                      child: Image.asset(
                        getKajianList[index]['thumbnail']!,
                        fit: BoxFit.cover,
                        height: 200,
                        width: MediaQuery.sizeOf(context).width,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            getKajianList[index]['account']!,
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            getKajianList[index]['ustadz']!,
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            getKajianList[index]['title']!,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        )
    );
  }
}

