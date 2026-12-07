/** code by Manohar Vanga, edited by Amy Ochonogor
 https://sighack.com/post/circle-packing-using-stochastic-search **/
int margin = 10; // -- margin

class MapEgg {
  PImage mapEgg, paintEgg;
  float x, y, r;
  float paint;

  MapEgg(float x, float y, float r, float paint) {
    mapEgg = loadImage("goldenEgg.png");
    paintEgg = loadImage("powerEgg.png");

    this.x = x;
    this.y = y;
    this.r = r;
    this.paint = paint;
  }

  void display() {
    // -- displaying egg
    noTint();
    image(mapEgg, x, y, 2*r, 2*r);
    
    // -- paintedWalls - 0-3 powerEggs based on given value
    noStroke();
    tint(255, 200);
    if (paint == 0) {
      // -- no eggs if paint val is 0
    } else if (paint >= 1) {
      // -- draws first egg if paint is 1
      image(paintEgg, x+(r), y+5+(r), r/1.25, r/1.25);
      if (paint >= 2) {
        // -- first & second powerEgg if paint is 2
        image(paintEgg,x+5+(r), y+(r), r/1.25, r/1.25);
        if (paint == 3) {
          // -- all 3 powerEggs if paint is 3
          image(paintEgg, x+6+(r), y+5+(r), r/1.25, r/1.25);
        }
      }
    }
  }

  // -- drawing circle
  void draw() {
  }

  // -- eggs touching any valid eggs
  boolean collides(MapEgg m) {
    // -- returns result of if colliding w other egg
    if (dist(x, y, m.x, m.y) < (r + m.r + margin)) {
      return true; // -- distance between centres is less than sum of radii
    }
    return false;
  }

  // -- testing incoming egg against existing eggs
  boolean isValidEgg(MapEgg nm) {
    if (dist(nm.x, nm.y, width/2, height/2) > 310) {
      return false; // -- not in shape area
    }

    for (MapEgg m : mapEggs) {
      if (nm.collides(m)) {
        return false; // -- false if incoming m touches existing egg
      }
    }

    return true;
  }
}
