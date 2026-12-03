import 'package:api_class/constants/colors.dart';
import 'package:flutter/material.dart';

class PrayerContainer extends StatelessWidget {
PrayerContainer({super.key, required this.PrayerName,required this.PrayerTime});
  String PrayerName;
  String PrayerTime;



  @override
  Widget build(BuildContext context) {
    return Container(
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: AppColors.bottomSheetBgColor.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.fabIconColor,width: 2),
                
              ),
               child: Row(
                children: [
                  Icon(Icons.timer,color: AppColors.fabIconColor,),
                  Text("${PrayerName}",style: TextStyle(color: AppColors.fabIconColor,fontSize: 23,fontWeight: FontWeight.bold),),
                  Spacer(),
                  Text("${PrayerTime}",style: TextStyle(color: AppColors.fabIconColor,fontSize: 20),)
                ],
               ),
             ) ;
  }
}