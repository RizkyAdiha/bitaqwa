import 'dart:convert';

import 'package:bitaqwa/presentation/widget/jadwal_sholat.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:bitaqwa/utils/color_Constant.dart';

class JadwalSholatScreen extends StatefulWidget {
  const JadwalSholatScreen({super.key});

  @override
  State<JadwalSholatScreen> createState() => _JadwalScreenState();
}

class _JadwalScreenState extends State<JadwalSholatScreen> {

  String?_locationName;

  String? _dateTime;

  Map<String, dynamic>?_jadwalShalat;

  bool isLoading = true;

  Future<List<dynamic>> fetchJadwalShalat(
      String location,
      String year,
      String month,
      ) async {
    final url =
        "https://raw.githubusercontent.com/lakuapik/jadwalsholatorg/master/adzan/$location/$year/$month.json";

    print(url);

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200 ){
      return jsonDecode(response.body);
    }else{
      throw Exception("Gagal mendapatkan data jadwal Sholat");
    }
  }

  Future<void> fetchLocation() async {
    // Ubah Future menjadi Future<void> karena tidak mengembalikan nilai, hanya state
    setState(() => isLoading = true);

    try {
      final position = await Geolocator.getCurrentPosition();

      final double longitude = position.longitude;
      final double latitude = position.latitude;

      final placemarks = await placemarkFromCoordinates(latitude, longitude);

      final place = placemarks.isNotEmpty ? placemarks.first : null;

      final subLocality = place?.locality;
      final locality = place?.subAdministrativeArea;

      if (locality == null || locality.isEmpty) {
        throw Exception(
          "Gagal mendapatkan nama lokasi $locality dari koordinat.",
        );
      }
      final formattedLocality = locality.toLowerCase().replaceAll(" regency", "").replaceAll(" kabupaten", "").replaceAll(" city", "").replaceAll(" kota", "");

      print(locality);
      print(subLocality);

      final month = DateFormat("MM").format(DateTime.now());
      final year = DateFormat("yyyy").format(DateTime.now());

      print(month);
      print(year);

      // 6. Ambil Jadwal Shalat
      List<dynamic> jadwalShalat = await fetchJadwalShalat(
        formattedLocality,
        year,
        month,
      );
      print(jadwalShalat);

      final today = DateFormat("dd").format(DateTime.now());
      final String dateTime = DateFormat(
        "EEEE, dd MMMM yyyy",
      ).format(DateTime.now());

      final todaySchedule = jadwalShalat.firstWhere(
            (item) => item["tanggal"].toString().split('-').last == today,
        orElse: () {
          throw Exception("Jadwal shalat hari ini tidak dapat ditemukan!");
          return {};
        },
      );

      print(todaySchedule);

      // 7. Update State
      setState(() {
        _jadwalShalat = todaySchedule;
        _locationName = "$subLocality, $locality";
        _dateTime = dateTime;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false); // Matikan loading state meski error
      throw Exception("Jadwal Shalat gagal didapatkan: ${e.toString()}");
    }
  }

  @override

  void initState() {
    fetchLocation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE4F2FD),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: ColorConstant.colorPrimary,
        leading: IconButton(
          onPressed: (){
            Navigator.pop(context);
          },

          icon: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
            size: 30,
          ),
        ),
        title: Text(
          "Jadwal Sholat",
          style: TextStyle(
              fontSize: 24,
              fontFamily: "PoppinsMedium",
              color: Colors.white
          ),
        ),
      ),

      body: isLoading
        ? Center(child: CircularProgressIndicator(),)
          : _jadwalShalat == null
        ? Center(child: Text("Data jadwal tidak dapat ditemukan!"),)
          : Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(
                    "assets/bitaqwa/images/bg_header_jadwal_sholat.png"
                ),
                fit: BoxFit.none,
                scale: 0.9,
                alignment: Alignment.topCenter
            )
        ),

        child: Column(
          children: [
            SizedBox(
              height: 50,
            ),

            Padding(
              padding: EdgeInsets.only(
                right: 30,
              ),
              child: Text(
                _dateTime ?? "",
                style: TextStyle(
                    fontSize: 32,
                    fontFamily: "PoppinsBold",
                    color: Colors.white
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(
                left: 30,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.location_on_rounded,
                    color: Colors.red,
                  ),

                  Text(
                    _locationName ?? "Mencari lokasi",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: "PoppinsBold",
                        color: Colors.white
                    ),
                  ),
                ],
              ),
            ),

            Container(
              margin: EdgeInsets.only(
                top: 80,
                right: 30,
                left: 30,
              ),

              padding: EdgeInsets.all(40),

              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20)
              ),

              child: Column(
                children: [
                  JadwalSholat(
                    prayer: "Shubuh",
                    prayerTime: _jadwalShalat?['shubuh'] ?? '-',
                  ),
                  Divider(
                    color: Colors.greenAccent,
                    height: 40,
                    thickness: 2,
                    radius: BorderRadius.circular(10),
                  ),
                  JadwalSholat(
                    prayer: "Dzuhur",
                    prayerTime: _jadwalShalat?['dzuhur'] ?? '-',
                  ),
                  Divider(
                    color: Colors.greenAccent,
                    height: 40,
                    thickness: 2,
                    radius: BorderRadius.circular(10),
                  ),JadwalSholat(
                    prayer: "Ashar",
                    prayerTime: _jadwalShalat?['ashar'] ?? '-',
                  ),
                  Divider(
                    color: Colors.greenAccent,
                    height: 40,
                    thickness: 2,
                    radius: BorderRadius.circular(10),
                  ),JadwalSholat(
                    prayer: "Maghrib",
                    prayerTime: _jadwalShalat?['maghrib'] ?? '-',
                  ),
                  Divider(
                    color: Colors.greenAccent,
                    height: 40,
                    thickness: 2,
                    radius: BorderRadius.circular(10),
                  ),
                  JadwalSholat(
                    prayer: "Isya",
                    prayerTime: _jadwalShalat?['isya'] ?? '-',
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}