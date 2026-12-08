// -- holds values for shifts with 0, 1,2, and 3 paintedWalls
class PaintedWall {
  PowerEgg egg; // -- gets mapsize

  PImage paintedWalls;
  float x, y; // -- from shiftEgg
  float x1, y1, x2, y2, x3, y3;

  int paint;

  float paintSize;
  float[] paintCoords = new float[6];

  PaintedWall(int paint, float eggSize) { // -- paintedWalls > 0

    paintedWalls = loadImage("powerEgg.png");
    this.paint = paint;
    this.paintSize = 15;
  }

  void display(float x, float y) {
    tint(255, 200);
    if (paint == 1) {
      // -- i = 0, paint = 1
      x1 = x*1.04; // -- paintCoords[0]
      y1= y*1.06; // -- paintCoords[1], x1, y1
      image(paintedWalls, x1, y1, paintSize, paintSize);
      
    } else if (paint == 2) {
      // -- i = 0, paint = 1
      x1 = x+10; // -- paintCoords[0]
      y1= y+15; // -- paintCoords[1], x1, y1
      image(paintedWalls, x1, y1, paintSize, paintSize);
      x2 = x+15;
      y2 = y+10;
      image(paintedWalls, x2, y2, paintSize, paintSize);
      
    } else if (paint == 3) {
      // -- i = 0, paint = 1
      x1 = x+10; // -- paintCoords[0]
      y1= y+15; // -- paintCoords[1], x1, y1
      image(paintedWalls, x1, y1, paintSize, paintSize);
      x2 = x+15;
      y2 = y+10;
      image(paintedWalls, x2, y2, paintSize, paintSize);
      x3 = x+15;
      y3 = y+15;
      image(paintedWalls, x3, y3, paintSize, paintSize);
    }
  }
}
