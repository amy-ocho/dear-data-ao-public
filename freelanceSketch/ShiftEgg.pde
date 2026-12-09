class ShiftEgg {
  PImage shiftEgg, paintEgg;
  float x, y, r;
  float paint, block;
  boolean won;
  color eggColour, blockColour;

  ShiftEgg(float x, float y, float r, float paint, boolean won, float block) {
    shiftEgg = requestImage("goldenEgg.png");
    paintEgg = requestImage("powerEgg.png");

    this.x = x;
    this.y = y;
    this.r = r;
    this.paint = paint;
    this.won = won;
    this.block = block;

    // -- initialising visualisation variables
    if (won == true && block == 0) {
      eggColour =  color(255, 164, 26);
      // -- egg coloured normally for won games
    } else if (won == false) {
      eggColour = color(61, 108, 93);
    } else if (block > 0) {
      eggColour = color(30, 33, 39);
    }

    // -- determining how to draw power eggs based on paint
  }

  void display() {
    noStroke();
    ellipseMode(CENTER);
    fill(eggColour, 90);
    ellipse(x+r, y+r, 2*r+5, 2*r+5);

    image(shiftEgg, x, y, 2*r, 2*r);
    paintEggs(paint);

    noStroke();
    ellipseMode(CENTER);
    fill(eggColour, 10);
    ellipse(x+r, y+r, 2*r+5, 2*r+5);
  }

  void paintEggs(float paint) {
    if (paint == 0) {
      // -- no eggs if paint val is 0
    } else if (paint >= 1) {
      // -- draws first egg if paint is 1
      tint(255, 170);
      image(paintEgg, x+(r*1.25), y+5+(r*1.25), r/1.25, r/1.25);

      if (paint >= 2) {
        // -- first & second powerEgg if paint is 2
        image(paintEgg, x+5+(r*1.25), y+(r*1.25), r/1.25, r/1.25);

        if (paint == 3) {
          // -- all 3 powerEggs if paint is 3
          image(paintEgg, x+6+(r*1.25), y+6+(r*1.25), r/1.25, r/1.25);
        }
      }
    }
  }

  /** code by Manohar Vanga, edited by Amy Ochonogor
   https://sighack.com/post/circle-packing-using-stochastic-search **/
  // -- eggs touching any valid eggs
  boolean collides(ShiftEgg s) {
    // -- returns result of if colliding w other egg
    if (dist(x, y, s.x, s.y) < (r + s.r + shiftMargin)) {
      return true; // -- distance between centres is less than sum of radii
    }
    return false;
  }

  // -- testing incoming egg against existing eggs
  boolean isValidShift(ShiftEgg newShift) {

    for (ShiftEgg s : shiftEggs) {
      if (newShift.collides(s)) {
        return false; // -- false if incoming m touches existing egg
      }
    }
    return true;
  }
}
