import 'package:avatar/components/ImgNetwork.dart';
import 'package:avatar/components/btn_cus.dart';
import 'package:avatar/components/chip_cus.dart';
import 'package:avatar/components/header_label.dart';
import 'package:avatar/const/app_color.dart';
import 'package:avatar/const/app_const.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatelessWidget {
  Homescreen({super.key});
  final List<String> recentlyImages = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRIWarJosE_xO2tnx4z9kIINNfIgNSnTto4NI9VAvmAgw&s=10',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnTqRuO5Kfq7QTOdAmWuAIeEl4VZBAKitTbabX0p111g&s=10',
    'https://img.magnific.com/premium-photo/smiling-young-man-with-beard-wearing-denim-shirt_475575-33115.jpg?semt=ais_hybrid&w=740&q=80',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRr4eWFIw4Yq5S40U-LpYWHvkf__mWxvM9iND472MpyDQ&s=10',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYsZE26370cAHlzgIRtl4FnEahbfF8gYPn8DNsfdbozw&s=10',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYsZE26370cAHlzgIRtl4FnEahbfF8gYPn8DNsfdbozw&s=10',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYsZE26370cAHlzgIRtl4FnEahbfF8gYPn8DNsfdbozw&s=10',
  ];
  final List<String> ChipInfo = ['To pay', 'To Review', 'To Receive'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppbar(),
      body: _buildbody(),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  AppBar _buildAppbar() {
    return AppBar(
      backgroundColor: backgroundColor,
      title: _buildtitle(),
      actions: [
        BtnCus(icon: Icons.qr_code, isShowbadge: false),
        BtnCus(icon: Icons.list_rounded, isShowbadge: true),
        BtnCus(icon: Icons.settings, isShowbadge: false),
      ],
    );
  }

  Widget _buildtitle() {
    return Row(
      spacing: paddingScreen,
      children: [
        Container(
          decoration: BoxDecoration(shape: BoxShape.circle, color: whiteColor),
          padding: EdgeInsets.all(paddingWidget),
          child: ClipOval(
            clipBehavior: Clip.antiAlias,
            child: imgNetwork(
              imageUrl: 'https://img.magnific.com/free-photo/young-handsome-man-wearing-casual-tshirt-blue-background-happy-face-smiling-with-crossed-arms-looking-camera-positive-person_839833-12963.jpg?semt=ais_hybrid&w=740&q=80',
              width: 36,
              height: 36,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: mainColor,
            borderRadius: BorderRadius.circular(raduisBtn),
          ),
          padding: EdgeInsets.symmetric(horizontal: paddingScreen, vertical: 6),
          child: Text(
            'MyActivity',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: whiteColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildbody() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: paddingScreen),
      child: Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hello,Romian',
            style: TextStyle(
              fontSize: 30,
              color: primaryColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          _buildAnnountments(),
          _buildRecentlyView(),
          _buildOrder(),
          _buildStories(),
        ],
      ),
    );
  }

  Widget _buildStories() {
    return HeaderLabel(
      label: 'Stories',
      child: SizedBox(
        height: 180,
        child: ListView.builder(
          padding: EdgeInsets.only(left: paddingWidget),
          scrollDirection: Axis.horizontal,
          itemCount: recentlyImages.length,
          itemBuilder: (context, index) {
            return Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  margin: EdgeInsets.only(right: paddingWidget),
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(paddingScreen),
                  ),
                  padding: EdgeInsets.all(paddingWidget),
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(paddingScreen),
                    child: imgNetwork(
                      imageUrl: recentlyImages[index],
                      width: 104,
                      height: 180,
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: greenColor,
                      borderRadius: BorderRadius.circular(paddingScreen),
                    ),
                    child: Text(
                      'Live',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: whiteColor,
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  right: paddingWidget,
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: greyColor.withValues(alpha: 0.7),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.play_arrow, color: whiteColor),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Category'),
        BottomNavigationBarItem(icon: Icon(Icons.card_giftcard), label: 'Card'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        BottomNavigationBarItem(icon: Icon(Icons.money), label: 'Money'),
      ],
    );
  }

  Widget _buildAnnountments() {
    return Container(
      decoration: BoxDecoration(
        color: greyColor,
        borderRadius: BorderRadius.circular(paddingScreen),
      ),
      padding: EdgeInsets.all(paddingWidget),
      child: Row(
        children: [
          Expanded(
            child: Column(
              spacing: 6,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Announcement',
                  style: TextStyle(
                    fontSize: 16,
                    color: primaryColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'when designers at Letraset and James Mosley,\nthe librarian at St Bride  in London,\n took a 1914 Cicero translation ',
                ),
              ],
            ),
          ),
          BtnCus(
            icon: Icons.arrow_forward,
            isShowbadge: false,
            iconColor: whiteColor,
            btnbgColor: mainColor,
          ),
        ],
      ),
    );
  }

  Widget _buildRecentlyView() {
    return HeaderLabel(
      label: 'Recently View',
      child: SizedBox(
        height: 60,
        child: ListView.builder(
          padding: EdgeInsets.only(left: paddingWidget),
          scrollDirection: Axis.horizontal,
          itemCount: recentlyImages.length,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.only(right: paddingWidget),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: whiteColor,
              ),
              padding: EdgeInsets.all(paddingWidget),
              child: ClipOval(
                clipBehavior: Clip.antiAlias,
                child: imgNetwork(
                  imageUrl: recentlyImages[index],
                  width: 45,
                  height: 45,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildOrder() {
    return HeaderLabel(
      label: 'Order',
      child: SizedBox(
        height: 60,
        child: ListView.builder(
          padding: EdgeInsets.only(left: paddingWidget),
          scrollDirection: Axis.horizontal,
          itemCount: ChipInfo.length,
          itemBuilder: (context, index) {
            return ChipCus(
              label: ChipInfo[index],
              isShowBage: ChipInfo[index] == ChipInfo[1] ? true : false,
            );
          },
        ),
      ),
    );
  }
}
