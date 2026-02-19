import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DrawerView extends StatelessWidget {
  Function Onclick;

  DrawerView({super.key, required this.Onclick});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: MediaQuery.of(context).size.width * 7,
      child: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.white,
            child: Text("News App"),
          ),
          SizedBox(height: 12),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(top: 18, left: 4),
              height: double.infinity,
              width: double.infinity,
              color: Colors.black,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap:(){
                      Onclick();
                    } ,
                    child: Text(
                      "Go To Home ",
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Divider(color: Colors.grey, thickness: 1),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
