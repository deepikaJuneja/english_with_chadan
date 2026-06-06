
import 'package:flutter/material.dart';

extension SizeExtension on BuildContext {
  // screen width
  double get screenWidth => MediaQuery.of(this).size.width ;
  // screen height
  double get screenHeight => MediaQuery.of(this).size.height;
  // width percent
  double   wp (double percent) => screenWidth*percent/100;
  // height percent
  double   hp (double percent) => screenHeight*percent/100;


}


