import 'package:bitaqwa/presentation/widget/card_result_harta.dart';
import 'package:bitaqwa/utils/color_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';
import 'package:intl/intl.dart';

class ZakatScreen extends StatefulWidget {
  const ZakatScreen({super.key});

  @override
  State<ZakatScreen> createState() => _ZakatScreenState();
}

class _ZakatScreenState extends State<ZakatScreen> {
  final MoneyMaskedTextController controller = MoneyMaskedTextController(
    thousandSeparator: '.',
    precision: 0,
    decimalSeparator: ''
  );

  double totalUang = 0;
  double zakatDikeluarkan = 0;
  final double minimumHarta = 85000000;

  String formattedTotalHarta = '';
  String formattedZakatDikeluarkan = '';

  void hitungZakat(){
    String cleanValue = controller.text.replaceAll('.', '');
    double   inputValue = double.tryParse(cleanValue) ?? 0;

    if(inputValue >= minimumHarta){
      setState(() {
        totalUang = inputValue;
        zakatDikeluarkan = (totalUang * 2.5) / 100;
      });

      formattedTotalHarta = NumberFormat.currency(locale: 'id_ID', symbol: '').format(totalUang);
      formattedZakatDikeluarkan = NumberFormat.currency(locale: "id_ID", symbol: '').format(zakatDikeluarkan);
    }else{
      showDialog(context: context, builder: (context) => AlertDialog(
          icon: Icon(
            Icons.warning_rounded,
            size: 88,
            color: Colors.amberAccent,
          ),
        title: Text(
          "Misqueen",
          style: TextStyle(
            fontFamily: "PoppinsMedium",
            fontSize: 20
          ),
        ),
        content: Text(
          textAlign: TextAlign.center,
          "Rp. $inputValue doang?",
          style: TextStyle(
            fontFamily: "PoppinsRegular",
            fontSize: 16
          ),
        ),
        )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            "Zakat",
          style: TextStyle(
            color: Colors.white,
            fontFamily: "PoppinsMedium"
          ),
        ),
        leading: IconButton(
            onPressed: (){
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back_ios_rounded,
              color: Colors.white,
            )
        ),
        backgroundColor: ColorConstant.colorPrimary,
      ),
      body: ListView(
        children: [
          Image.asset(
              "assets/bitaqwa/images/bg_header_zakat.png",
            fit: BoxFit.cover,
          ),
          cardTotalHarta(),
          cardResultHarta(),
        ],
      ),
    );
  }
  Container cardTotalHarta() {
    return Container(
      margin: EdgeInsets.all(24),
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey[200]
      ),
      child: Column(
        spacing: 16,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Total Harta",
            style: TextStyle(
              fontFamily: "PoppinsMedium",
              fontSize: 14,
              color: ColorConstant.colorPrimary
            ),
          ),
          TextFormField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: "Input Total Harta",
              labelStyle: TextStyle(
                color: ColorConstant.colorText,
                fontFamily: "PoppinsRegular",
                fontSize: 12
            ),
              fillColor: Colors.white,
              filled: true,
              prefixText: "Rp ",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12)
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: ColorConstant.colorPrimary,
                  width: 2
                ),
                borderRadius: BorderRadius.circular(12)
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: ColorConstant.colorPrimary,
                  width: 2
                ),
                borderRadius: BorderRadius.circular(12),
              )
            )
          ),
          ElevatedButton(
              onPressed: () {
                hitungZakat();
              },
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorConstant.colorPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)
              ),
              padding: EdgeInsets.all(14),
              minimumSize: Size(double.infinity, 0),
              elevation: 0
            ),
              child: Text(
                  "Hitung zakat",
                style: TextStyle(
                  fontFamily: "PoppinsMedium",
                  color: Colors.white
                ),
              ),
          )
        ],
      ),
    );
  }
  SingleChildScrollView cardResultHarta() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 12,
          children: [
            CardResultHarta(
                title: "Total Uang",
                result: "Rp. $formattedTotalHarta",
                color: ColorConstant.colorPrimary
            ),
            CardResultHarta(
                title: "Zakat Dikeluarkan",
                result: "Rp. $formattedZakatDikeluarkan",
                color: ColorConstant.colorPurple
            ),
          ],
        ),
      ),
    );
  }
}
