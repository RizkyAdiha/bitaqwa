import 'package:flutter/material.dart';

class KajianCard extends StatelessWidget {

  final String thumbnail;
  final String title;
  final String account;
  final String ustadz;

  const KajianCard({
    super.key,
    required this.thumbnail,
    required this.title,
    required this.account,
    required this.ustadz,
  });


  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(12),
      height: 320,
      width: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadiusGeometry.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 5,
            blurRadius: 7,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Expanded(
        child: SizedBox(
          height: 80,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12)
                ),
                child: Image.asset(
                  thumbnail,
                  fit: BoxFit.cover,
                  width: MediaQuery.sizeOf(context).width,
                  height: 225,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 15, left: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      account,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                        fontFamily: "PoppinsRegular",
                        color: Colors.black.withOpacity(0.5)
                      ),
                    ),
                    Text(
                      ustadz,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        fontFamily: "PoppinsRegular",
                        color: Colors.red
                      ),
                    ),
                    Text(
                      title,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          fontFamily: "PoppinsRegular",
                          color: Colors.black,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

