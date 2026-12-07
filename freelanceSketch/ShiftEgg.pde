class ShiftEgg {
  // -- stores all data elements as one object and checks where is valid to place them
  float x, y, r, map, paintSize;
  int paint;
  PowerEgg egg; // -- gets egg size
  PaintedWall wall; // -- gets powerEgg coords

  // -- constructor for valid x & y
  ShiftEgg(float x, float y, float r, float map, int paint, float eggSize) {
    this.x = x;
    this.y = y;
    this.r = r;
    this.map = map;
    this.paint = paint;
    this.paintSize = eggSize;

    egg = new PowerEgg(r, map); // -- gets egg size
    wall = new PaintedWall(paint, eggSize); // -- gets powerEgg coords
  }
  
  // -- constructor for finding valid x & y
  ShiftEgg(float x, float y, float r) {
    this.x = x;
    this.y = y;
    this.r = r;
  }

  void draw() {
    egg.display(x, y);
    wall.display(x, y);
  }

  // -- checking if egg is coliding with others
  boolean collides(ShiftEgg e) {
    if (dist(x, y, e.x, e.y) < (r + e.r + eggMargin)) {
      return true;
    }
    return false;
  }

  // -- checking if egg can be drawn
  boolean isValidPowerEgg(ShiftEgg newEgg) {
    if (dist(newEgg.x, newEgg.y, width/2, height/2) > 300) {
      return false;
    } // -- checks if egg is outside of goldenEgg

    for (ShiftEgg e : shiftEggs) {
      if (newEgg.collides(e)) {
        return false;
      }
    }
    return true; // -- egg is valid if inside goldenEgg and not coliding with other eggs
  }
}

// -- future methods for plotting and validating
/**
 // -- holding upper and lower bounds of expected hazard level for evp
 float[] IDV1 = {367, 465, 233.0, 253.0}; // [0]&[1] evp, [2]&[3] hazardLevel
 float[] IDV2 = {466, 532, 253.2, 266.4};
 float[] IDV3 = {533, 598, 266.6, 279.6};
 float[] IDV4 = {599, 698, 279.8, 299.6};
 
 // -- coordinates for animating powerEgg
 float xPos = x-r*map;
 float yPos = y-r*map;
 float sSize = 2*r*map;
 
 float shakeCorners[] = {xPos, yPos,
 xPos+sSize, yPos,
 xPos+sSize, yPos+sSize,
 xPos, yPos+sSize};
 
 PowerEgg(float x, float y, float r, float map, float evp, float hazard, float paint) {
 this.x = x;
 this.y = y;
 this.r = r;
 this.map = 1 + map/10;
 this.evp = evp;
 this.hazard = hazard;
 this.paint = paint;
 }
 
 **/
