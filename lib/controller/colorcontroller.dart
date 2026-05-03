
import 'package:flutter/material.dart';
import 'package:provider2/model/colormodel.dart';

class ColorController extends ChangeNotifier{
  final ColorModel _model = ColorModel();

  Color get firstColor => _model.firstColor;
  Color get secondColor => _model.secondColor;
  Color get thirdColor => _model.thirdColor;

  void clickFirstContainer(){
    _model.thirdColor = _model.firstColor;
    notifyListeners();
  } 

   void clickSecondContainer(){
    _model.thirdColor = _model.secondColor;
    notifyListeners();
  } 
}