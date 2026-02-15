import 'package:vector_math/vector_math.dart';

String convertToSTL(String name, List<Triangle> triangles) {
  Vector3 normalVector = Vector3(0, 0, 0);
  return 'solid $name\n${triangles.map((e) {
    e.copyNormalInto(normalVector);
    return 'facet normal ${normalVector.x} ${normalVector.y} ${normalVector.z}\nouter loop\nvertex ${e.point0.x} ${e.point0.y} ${e.point0.z}\nvertex ${e.point1.x} ${e.point1.y} ${e.point1.z}\nvertex ${e.point2.x} ${e.point2.y} ${e.point2.z}\nendloop\nendfacet';
  }).join('\n')}\nendsolid $name';
}
