import 'package:flutter/material.dart';

import '../../../../../Core/Style/coloursExtention.dart';

class ShareStudentDataViaWhatsAppView extends StatelessWidget {
  const ShareStudentDataViaWhatsAppView({super.key});

  @override
  Widget build(BuildContext context) {
    var themeColor = Theme.of(context).extension<TutorDeskColours>();
    return Column(
      children: [
        Text("Share Ahmed’s details", style: TextStyle(fontSize: 18 , fontWeight: FontWeight.w600),), 
        Text("send to ", style: TextStyle(fontSize: 12 , color: themeColor?.textGrey , fontWeight: FontWeight.w500),),
        MaterialButton(onPressed: () {

        },
        child: Row(
          children: [

          ],
        ),)
      ],
    );
  }
}
