import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:e_commerce/feature/on_bording/presentation/widgets/page_view_item.dart';
import 'package:flutter/material.dart';

class OnboardingPageView extends StatefulWidget {


  const OnboardingPageView({super.key});

  @override
  State<OnboardingPageView> createState() => _OnboardingPageViewState();
}

class _OnboardingPageViewState extends State<OnboardingPageView> {
  late PageController pageController;
  var currentpage=0;
  @override
  void initState(){
    pageController=PageController();
    pageController.addListener((){
   currentpage=pageController.page!.round();
   setState(() {
     
   });
    });
    super.initState();
  }
  void dispose(){
    pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return
      PageView(
        controller:pageController,
        children: [
          PageViewItem( 
          isvisible:true,
            image:"assets/images/pageview_image.svg" ,
          backgroundImage: "assets/images/Vectorbackground.svg",
           subtitle: "اكتشف تجربة تسوق فريدة مع FruitHUB. استكشف مجموعتنا الواسعة من الفواكه الطازجة الممتازة واحصل على أفضل العروض والجودة العالية.",
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Text("مرحبًا بك في ",style:TextStyle(
                   fontWeight: FontWeight.bold,
    fontSize: 23,
              )),
                  const Text(" HUB",style: TextStyle(        fontWeight: FontWeight.bold,
    fontSize: 23,
    color: AppColor.secondaryColor),),
              const Text("Fruit",style: TextStyle(color: AppColor.primaryColor,
                 fontWeight: FontWeight.bold,
                fontSize: 23,),),
          
            ],)),
          //    PageViewItem(image: "assets/images/pineapple-cuate 1.svg", 
          // backgroundImage: "assets/images/pineapple-cuate 1.svg", subtitle: "subtitle", title: Text("ttle")),
            PageViewItem(
               isvisible:false,
               image:"assets/images/pineapple-cuate 1.svg" ,
          backgroundImage: "assets/images/Vector.svg",
           subtitle: "نقدم لك أفضل الفواكه المختارة بعناية. اطلع على التفاصيل والصور والتقييمات لتتأكد من اختيار الفاكهة المثالية",
            title:Text("ابحث وتسوق ",textAlign: TextAlign.center,
            style:TextStyle(
              color:Colors.black,
              fontSize: 23,
              fontFamily: "cairo",
              fontWeight: FontWeight.w700,
              height: 0
            ),)
            ),
        ],
      );
  
  }
}