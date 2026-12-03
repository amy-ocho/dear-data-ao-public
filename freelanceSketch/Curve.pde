// -- draws curves between each shift's categorical coord values
class Curve {
  // -- between Rota and Map Coords
  float x1 = 320;
  float y1 = height-40;
  
  float x2, y2; // rotaXCoord  // rotayCoord
  
  float x3, y3; // mapXCoord mapYCoord
  
  float x4 = 925;
  float y4 = height-40;
  
  PVector endControlPoint = new PVector(1030, height-40);// ending control point 
  
  // constructor to get shift's rota and map
  Curve(float x2, float y2, float x3, float y3) {
    this.x2 = x2;
    this.y2 = y2;
    this.x3 = x3;
    this.y3 = y3;
  }
  
  // drawing curve
  void draw() {
    stroke(255, 0,0);
    curve(x1, y1, x2, y2, x3, y3, x4, y4);
  }
}
