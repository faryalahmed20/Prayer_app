import 'package:api_class/constants/colors.dart';
import 'package:api_class/constants/images.dart';
import 'package:api_class/models/prayerApiModels.dart';
import 'package:api_class/widgets/prayer_container.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Prayer extends StatefulWidget {
  const Prayer({super.key});

  @override
  State<Prayer> createState() => _PrayerState();
}

class _PrayerState extends State<Prayer> {

  Day? todayPrayer;
  // bool isLoading = false;
  
   Future<void>  getPrayer() async {
    showDialog(context: context, builder: (context){
      return Center(child: CircularProgressIndicator(color: Colors.white,));
    });
    // isLoading = true;
    // setState(() {
      
    // });
    //Post Api(header,body)
    String api = 'https://prayertime.info/api/pakistan/karachi.json';
    Uri url = Uri.parse(api);
    await Future.delayed(Duration(seconds: 2));
    var response = await http.get(url);
    // isLoading = false;
    final prayer = prayerFromJson(response.body);
    todayPrayer = prayer.days?[0];
    setState(() {
      
    });
    Navigator.pop(context);
    

  }
  @override
  void initState() {
    Future.delayed(Duration.zero,getPrayer);
    
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Container(
     
        padding: EdgeInsets.all(20),
        width: double.infinity,
        decoration: BoxDecoration(
          
         image:  DecorationImage(image: AssetImage(Images.prayerimage),
         fit: BoxFit.cover
         )),
         
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             Text("Prayer time", style: TextStyle(color:AppColors.fabIconColor,fontSize: 26,fontWeight: FontWeight.bold),),
             Text("+", style: TextStyle(color: AppColors.fabIconColor,fontSize: 23),),
             Text("Sun, 16 July 2023", style: TextStyle(color: AppColors.fabIconColor,fontSize: 23),),
            PrayerContainer(PrayerName: "Fajr", PrayerTime: "${todayPrayer?.fajr}"??'--'),
            SizedBox(height: 10,),
            PrayerContainer(PrayerName: "Zuhr", PrayerTime: "${todayPrayer?.dhuhr}"??'--'),
            SizedBox(height: 10,),
            PrayerContainer(PrayerName: "Asar", PrayerTime:  "${todayPrayer?.asr}"??'--'),
            SizedBox(height: 10,),
            PrayerContainer(PrayerName: "Maghrib", PrayerTime:  "${todayPrayer?.maghrib}"??'--'),
            SizedBox(height: 10,),
            PrayerContainer(PrayerName: "Isha", PrayerTime:  "${todayPrayer?.isha}"??'--'),
          ],
      ),
      
        ),
      ),
    );
  }
}
