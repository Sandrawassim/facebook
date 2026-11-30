import 'package:facebook/core/app_colors.dart';
import 'package:flutter/material.dart';

class CreateStoryWidget extends StatelessWidget {
  const CreateStoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Size size=MediaQuery.sizeOf(context);
    return SizedBox(
      height: 117,
      child: Stack(
        alignment: .bottomCenter,
        children: [
          Column(
            children: [
                 ClipRRect(
                    borderRadius:.only(topRight: .circular(15),topLeft: .circular(15)),
                    child:
                    Image.asset("assets/images/messi.png",
                      fit: .cover,
                      width: 112,
                      height: 124,)

                ),

              SizedBox(height: size.height *0.05,)
            ],
          ),

          Column(
            mainAxisAlignment: .end,
            children: [
              Container(
                padding: .all(2),
                decoration: BoxDecoration(
                    shape: .circle,
                    color: AppColors.primary,
                    border: .all(color: Colors.white,width: 1.5)

                ),
                child: Icon(Icons.add,color: Colors.white),

              ),
              Text("Create a",style: TextStyle(color: Colors.black,fontSize: 12),),
              Text("Story",style: TextStyle(color: Colors.black,fontSize: 12),)
            ],
          )
        ],


      ),
    );
  }

}