// -- freelanceData map sketch //<>//
PImage smallFry, cohozuna, goldenEgg, powerEgg, paintedWalls;

ArrayList<PowerEgg> powerEggs; // -- stores data points as powerEggs to be drawn
ArrayList<PaintedWall> walls;
ArrayList<ShiftEgg> shiftEggs;

// -- margin between each powerEgg/ dataPoint
float eggMargin = 10;
float r = 15; // -- radius for each data point

String[] shifts; // -- stores freelanceData rows

void setup()
{
  size (900, 700);
  frameRate(8); // -- for making powerEgg move
  smooth();


  // smallFry as background
  smallFry = loadImage("smallFry.png");
  // -- displaying smallFry across canvas
  for (int x = 0; x <= width; x+= 256) {
    for (int y = 0; y <= height; y+= 256) { // -- 256x256 pixels
      tint(100);
      image(smallFry, x, y);
    }
  }

  // -- power eggs for data points
  powerEgg = loadImage("goldenEgg.png");
  powerEggs = new ArrayList<PowerEgg>();

  shiftEggs = new ArrayList<ShiftEgg>();

  // -- loading in and iterating through freelanceData
  shifts = loadStrings("freelanceData.csv");

  int shiftRow = 0;
  float validX, validY;
  
  for (String shift : shifts) {
    if (shiftRow > 0) { // -- skips first row
      String[] stats = split(shift, ",");
      float map = float(stats[1]);
      int paint = int(stats[5]);

      
      ShiftEgg newEgg = new ShiftEgg(random(width), random(height), r);
      
      while (newEgg.isValidPowerEgg(newEgg) == false) { // -- retries until egg position is valid
        newEgg = new ShiftEgg(random(width), random(height), r);
      }
      
      // -- valid x & y found
      validX = newEgg.x;
      validY = newEgg.y;
      
      // -- get powerEgg values for paintedWall
      PowerEgg newPE = new PowerEgg(r, map);
      // -- make painted wall from values
      PaintedWall newWall = new PaintedWall(paint, newPE.getEggSize());
      
       // - adding valid x & y to list
      newEgg = new ShiftEgg(validX, validY, r, map, paint, newWall.paintSize);
      shiftEggs.add(newEgg);
    }

    shiftRow++;
  }
}

void draw() {
  for (ShiftEgg s : shiftEggs) {
    s.draw();
  }
}
