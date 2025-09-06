abstract class Shape {
  List<int> get sideLengths;
  List<Angle> get angles;
}

class Angle {
  Angle(this.degrees);
  final int degrees;
}

class Quad extends Shape {
  Quad(this.oneA, this.twoA, this.threeA, this.fourA, this.oneB, this.twoB, this.threeB, this.fourB);
  final int oneA;
  final Angle oneB;
  final int threeA;
  final Angle threeB;
  final int twoA;
  final Angle twoB;
  final int fourA;
  final Angle fourB;
  List<int> get sideLengths => [oneA, twoA, threeA, fourA];
  List<Angle> get angles => [oneB, twoB, threeB, fourB];
}

class Rhombus extends Quad {
  Rhombus(int sideA, Angle oneB, Angle twoB, Angle threeB, Angle fourB) : super(sideA, sideA, sideA, sideA, oneB, twoB, threeB, fourB);
}

class Rect extends Quad {
  Rect(int sideA, int sideB) : super(sideA, sideB, sideA, sideB, Angle(90), Angle(90), Angle(90), Angle(90));
}

class Square extends Rect implements Rhombus{
  Square(int sideA) : super(sideA, sideA);
}

void main() {}