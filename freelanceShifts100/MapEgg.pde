class MapEgg { //<>//
  PImage mapEgg, paintEgg;
  float x, y, r;
  float paint;
  boolean won;
  color lostColour;
  int margin = 10; // -- margin

  MapEgg(float x, float y, float r, float paint, boolean won) {
    mapEgg = loadImage("goldenEgg.png");
    paintEgg = loadImage("powerEgg.png");
    lostColour = color(255, 231, 206);

    this.x = x;
    this.y = y;
    this.r = r;
    this.paint = paint;
    this.won = won;
  }

  void display() {
    // -- displaying egg
    if (won == true) {
      // -- egg coloured normally for won games
      noTint();
      image(mapEgg, x, y, 2*r, 2*r);
    } else if (won == false) {
      // -- egg is white for games lost
      fill(lostColour);
      ellipse(x+r, y+r, 2*r, 2*r); // -- makes mapEgg appear brighter

      tint(255, 175);
      image(mapEgg, x, y, 2*r, 2*r);
    }

    // -- paintedWalls - 0-3 powerEggs based on given value
    noStroke();
    if (paint == 0) {
      // -- no eggs if paint val is 0
    } else if (paint >= 1) {
      // -- draws first egg if paint is 1
      tint(255, 200);
      image(paintEgg, x+(r), y+5+(r), r/1.25, r/1.25);

      if (paint >= 2) {
        // -- first & second powerEgg if paint is 2
        image(paintEgg, x+5+(r), y+(r), r/1.25, r/1.25);

        if (paint == 3) {
          // -- all 3 powerEggs if paint is 3
          image(paintEgg, x+6+(r), y+6+(r), r/1.25, r/1.25);
        }
      }
    }
  }

  /** code by Manohar Vanga, edited by Amy Ochonogor
   https://sighack.com/post/circle-packing-using-stochastic-search **/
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
