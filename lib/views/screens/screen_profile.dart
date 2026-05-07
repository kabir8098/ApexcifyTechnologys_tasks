import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScreenProfile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [

            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/WhatsApp Image 2026-03-24 at 11.04.19 PM.jpeg'),
            ).marginOnly(top: 30),
            SizedBox(height: 10),
            Text("Muhammad Kabir",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("kabir5419@email.com"),
            SizedBox(height: 10),
            Text("Flutter Developer"),
            customTile("Change Password",Icons.lock_reset_rounded,Colors.black,Colors.black,(){
              Get.snackbar("Success", "Change Password");
            }),
            customTile("Logout ",Icons.logout_rounded,Colors.red,Colors.black, (){
              Get.snackbar("Success", "Logout");
            }),
            customTile("Delete Account",Icons.delete_rounded,Colors.red,Colors.black,(){
              Get.snackbar("Success", "Delete Account");
            }),
          ],
        ).marginSymmetric(horizontal: 18),
      ),
      floatingActionButton: FloatingActionButton(

        onPressed: () {},
        child: Icon(Icons.edit),
      ),
    );
  }
  Widget customTile(String title,IconData icon,Color iconColor, Color textColor, var onTap,){
    return Container(
      margin: EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),
            spreadRadius: 5,
            blurRadius: 10
          )
        ]
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon,color: iconColor,),
        trailing: Icon(Icons.arrow_forward_ios_rounded),
        title: Text(title,style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.black
        ),),
      ),
    );
  }
}