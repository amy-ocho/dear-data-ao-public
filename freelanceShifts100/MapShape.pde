/** code by Manohar Vanga, edited by Amy Ochonogor
 https://sighack.com/post/circle-packing-using-stochastic-search **/
int margin = 10; // -- margin

class MapEgg {
  PImage mapEgg; 
  float x, y, r;

  MapEgg(float x, float y, float r) {
    this.x = x;
    this.y = y;
    this.r = r;

    mapEgg = loadImage("goldenEgg.png");
  }

  // -- displaying circle
  void display() {
    image(mapEgg, x, y, 2*r, 2*r);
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
