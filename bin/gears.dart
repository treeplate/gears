import 'dart:io';

import 'package:gears/gears.dart';
import 'package:gears/stl.dart';

void main(List<String> arguments) {
  File('gear.stl').writeAsStringSync(convertToSTL('gear', gear(60, 1, .1, 0.2)));
}
