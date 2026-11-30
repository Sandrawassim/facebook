import 'package:facebook/core/app_colors.dart';
import 'package:facebook/screens/tabs/home_screen/widgets/Story_Item.dart';
import 'package:facebook/screens/tabs/home_screen/widgets/create_story_widget.dart';
import 'package:facebook/screens/tabs/home_screen/widgets/post_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size=MediaQuery.sizeOf(context);
 return CustomScrollView(
   slivers: [SliverToBoxAdapter(
       child:Padding(
         padding: .only(top: 25,left:11,right: 11 ),
         child:Column(
           children: [
             Padding(
               padding: .only(top:25,left: 11,right: 11),
               child: Row(
                 children: [
                   CircleAvatar(
                     backgroundImage: AssetImage("assets/images/messi.png"),
                     radius: 25,
                   ),
                   SizedBox(width: 13),
                   Text("What's in your mind",
                       style:TextStyle(
                           color: AppColors.gray,
                           fontSize: 16,
                           fontWeight: .w500)),
                   Spacer(),
                   IconButton(onPressed: (){}, icon: SvgPicture.asset("assets/icons/photos.svg"))
                 ],
               ),
             ),
             SizedBox(height: 15,),
             Divider(color:AppColors.gray, thickness: 2,),
             SizedBox(height: 16)
           ],
         )

   )),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 178,
                    child: ListView.separated(
                      padding: .symmetric(horizontal: 11),
                      itemCount: 20,
                      scrollDirection: .horizontal,
                        itemBuilder:(context,index){
                      if(index ==0){
                        return CreateStoryWidget();
                      }
                      else{
                        return StoryItem();
                      }
                    }, separatorBuilder: (BuildContext context, int index) => const Divider()),
                  )
                ,),
                SliverToBoxAdapter(child:
                  Column(children: [
                    SizedBox(height: 15),
                    Divider(color: AppColors.gray,thickness: 2),
                    SizedBox(height:16),
                  ],),),

                SliverList.separated(
                    itemCount:10,
                    itemBuilder: (context,index)=>PostItem(),
                    separatorBuilder: (context ,index )=>Column(
                  children: [
                    SizedBox(height: 10),
                    Divider(color:Colors.black ,thickness:1.5)
                  ],
                ))

   ],

 );
  }
}