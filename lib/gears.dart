import 'dart:math';

import 'package:vector_math/vector_math.dart';

List<Triangle> gear(
  int teeth,
  double innerRadius,
  double outerRadius,
  double thickness,
) {
  List<Triangle> result = [];
  List<Vector3> points = [];
  Vector3 radiusVector = Vector3(0, innerRadius, 0);
  Vector3 thicknessVector = Vector3(0, 0, -thickness);
  int tooth = 0;
  while (tooth < teeth) {
    points.add(radiusVector.clone());
    radiusVector.applyAxisAngle(thicknessVector, 2 * pi / teeth);
    tooth++;
  }
  int index = 0;
  Vector3 origin = Vector3.zero();
  while (index < teeth) {
    Vector3 point2 = points[(index + 1) % teeth];
    assert(points[index] != point2);
    result.add(Triangle.points(origin, points[index], point2)); // inner bottom
    Vector3 originTop = Vector3(origin.x, origin.y, thickness);
    Vector3 point1Top = Vector3(points[index].x, points[index].y, thickness);
    Vector3 point2Top = Vector3(point2.x, point2.y, thickness);
    result.add(Triangle.points(originTop, point2Top, point1Top)); // inner top
    Vector3 midpoint = Vector3(
      (points[index].x + point2.x) / 2,
      (points[index].y + point2.y) / 2,
      0,
    );
    double angle = radiusVector.angleToSigned(midpoint, thicknessVector);
    Vector3 toothPoint = Vector3(0, outerRadius, 0);
    toothPoint.applyAxisAngle(thicknessVector, angle);
    toothPoint.add(midpoint);
    result.add(
      Triangle.points(toothPoint, point2, points[index]),
    ); // outer bottom
    Vector3 toothPointTop = Vector3(toothPoint.x, toothPoint.y, thickness);
    result.add(
      Triangle.points(toothPointTop, point1Top, point2Top),
    ); // outer top
    result.add(
      Triangle.points(toothPointTop, toothPoint, point1Top),
    ); // side 1 triangle 1
    result.add(
      Triangle.points(toothPoint, points[index], point1Top),
    ); // side 1 triangle 2
    result.add(
      Triangle.points(toothPointTop, point2Top, toothPoint),
    ); // side 2 triangle 1
    result.add(
      Triangle.points(toothPoint, point2Top, point2),
    ); // side 2 triangle 2
    index++;
  }

  return result;
}
