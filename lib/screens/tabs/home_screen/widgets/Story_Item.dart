import 'package:facebook/core/app_colors.dart';
import 'package:flutter/cupertino.dart';

class StoryItem extends StatelessWidget{
  const StoryItem({super.key});

  @override
  Widget build(BuildContext context) {
   return Container(
     width: 112,
     height: 178,
     decoration: BoxDecoration(
         borderRadius: .circular(15),
         image: DecorationImage(image: AssetImage("assets/images/story1.png"),fit: .cover)
     ),
     child: Padding(
       padding: .symmetric(vertical: 10,horizontal: 7),
       child: Column(
         crossAxisAlignment: .start,
         mainAxisAlignment: .end,
         children: [
           Container(
             width: 40,
             height: 40,
             decoration: BoxDecoration(
                 shape: .circle,
                 border: .all(color: AppColors.primary,width: 1.5),
                 image: DecorationImage(image: AssetImage("assets/images/user1.jpg"), fit: .cover)
             ),
           )

         ],
       ),
     ),
   );
  }


}