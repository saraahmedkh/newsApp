import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app1/models/categories_models.dart';

class CategoriesView extends StatelessWidget {
Function Onclick;
CategoriesView({super.key,required this.Onclick});

var Categories = CategoryModels.getCategoies();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Text(
            "Good Morning Here is Some News For You",
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w500,
              fontSize: 24,
              color: Color(0xFF171717),
            ),
          ),
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            separatorBuilder: (context, index) => SizedBox(height: 12),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: (){
                  Onclick(Categories[index]);
                } ,
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Stack(
                    alignment: index.isOdd
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
                    children: [
                      Stack(
                        alignment: index.isOdd
                            ? Alignment.bottomLeft
                            : Alignment.bottomRight,
                        children: [
                          ClipRect(child: Image.asset(Categories[index].image)),
                          Container(
                            padding: EdgeInsets.only(
                              left: index.isOdd ? 0 : 12,
                              right: index.isEven ? 0 : 12,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.black.withOpacity(0.5),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Visibility(
                                  visible: index.isOdd,
                                  child: Image.asset(
                                    "assets/images/arrow_back.png",
                                  ),
                                ),
                                Text(
                                  "View All",
                                  style: GoogleFonts.inter(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Visibility(
                                  visible: index.isEven,
                                  child: Image.asset("assets/images/arrow.png"),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 40, right: 60),
                        child: Text(
                          Categories[index].label,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 35,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            itemCount: Categories.length,
          ),
        ],
      ),
    );
  }
}
