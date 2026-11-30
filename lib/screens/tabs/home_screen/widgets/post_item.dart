import 'package:facebook/core/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PostItem extends StatelessWidget{
  const PostItem({super.key});

  @override
  Widget build(BuildContext context) {
 return Column(
   children: [
     Padding(
       padding: .symmetric(horizontal: 14),
       child: Row(
         children: [
           CircleAvatar(
               backgroundImage:AssetImage("assets/images/Route.png") ),
           SizedBox(width: 10,),
           Column(
             crossAxisAlignment: .start,
             children: [
               Text("Route",style:TextStyle(color:Colors.black,fontSize: 16,fontWeight: .w500)),
               SizedBox(height: 10),
               Row(
                 children: [
                   Text("8h",style: TextStyle(color: AppColors.gray,fontSize: 12)),
                   SizedBox(width: 5,),
                   Icon(Icons.public,color: AppColors.gray,size: 12,)
                 ],
               )

             ],

           ),
           Spacer(),
           IconButton(onPressed: (){}, icon: Icon(Icons.more_horiz,color: AppColors.gray,))

         ],
       ),
     ),
     SizedBox(height: 10,),
     Image.asset("assets/images/RoutePost.png"),
     SizedBox(height: 10),
     Padding(
       padding: .symmetric(horizontal: 16),
       child: Row(
         children: [
           IconButton(
               onPressed: (){},
               icon: SvgPicture.asset("assets/icons/love.svg")),
           IconButton(
               onPressed: (){},
               icon: SvgPicture.asset("assets/icons/comment.svg")),
           IconButton(
               onPressed: (){},
               icon: SvgPicture.asset("assets/icons/share.svg")),
           Spacer(),
           IconButton(
               onPressed: (){},
               icon: SvgPicture.asset("assets/icons/bookmark.svg")),

         ],
       ),)

   ],

 );
  }

}