import 'package:e_commerce/feature/home/presentation/views/widgets/featured_item_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart' as svg;

class FeaturedItem extends StatefulWidget {
  const FeaturedItem({super.key});

  @override
  State<FeaturedItem> createState() => _FeaturedItemState();
}

class _FeaturedItemState extends State<FeaturedItem> {
 
  @override
  Widget build(BuildContext context) {
     var itemwidth=MediaQuery.sizeOf(context).width -32;
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(4),
      child: SizedBox(
        width:itemwidth ,
        child: AspectRatio(
          aspectRatio: 342/158,
          child: Stack(
       
            children: [
              Positioned(
                left: 0,
                bottom: 0,
                top:0,
                right: itemwidth*0.4,
                child: SvgPicture.asset('assets/images/pineapple-cuate 1.svg',fit: BoxFit.fill,)),
              Container(
                width: itemwidth* 0.5,
                decoration: BoxDecoration(
                  image: DecorationImage(image: svg.Svg("assets/images/background.svg"))
                ),
                child: Padding(
                  padding: const EdgeInsets.only(right: 33),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  SizedBox(height: 25,),
                  Text('عروض العيد ',style: TextStyle(
                        fontWeight: FontWeight.normal,
                              fontSize: 13,
                              color: Colors.white
                  ),),
                  Spacer(),
                         Text(' خصم 25% ',style: TextStyle(
                      fontWeight: FontWeight.bold,
                              fontSize: 19,
                              color: Colors.white
                  ),),
                  SizedBox(height: 11,),        
                  FeaturedItemButtom(),
                  SizedBox(height: 29,)
                              ],),
                ),)
            ],
          ),
        ),
          ),
    );
  }
}