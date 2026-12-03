// -- stores all dataset Field's variables
class Field {
  float shift;
  float x, y; // -- coords for plotting each curve
  float smallest, biggest;
  float startX, endX; // -- start and end of x for category space
  
  // -- getting Xcoord for every field
  float getXCoord(float shift) {
    x = map(shift, smallest, biggest, startX, endX);
    return x;
  }
}

// -- rota field
class RotaField extends Field {
  RotaField(float smallest, float biggest, float startX, float endX) {
    this.smallest = smallest;
    this.biggest = biggest;
    this.startX = startX;
    this.endX = endX;
    this.y = height - 5;
  }
}
// -- map field
class MapField extends Field {
  MapField(float smallest, float biggest, float startX, float endX) {
    this.smallest = smallest;
    this.biggest = biggest;
    this.startX = startX;
    this.endX = endX;
    this.y = height-90;
  }
}
