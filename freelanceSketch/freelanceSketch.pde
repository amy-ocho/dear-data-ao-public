// -- displaying and interactig with 100 freelance shifts  //<>// //<>//
PImage shiftEgg, paintEgg; // -- map difficulty

// -- stores freelanceData
String[] shifts;
ArrayList<ShiftEgg> shiftEggs; // -- for objects
int shiftMargin = 10; // -- margin for data points

void setup() {
  size(1200, 720);
  background(0);
  smooth();

  paintEgg = requestImage("powerEgg.png");

  shiftEgg = requestImage("goldenEgg.png");
  shifts = loadStrings("freelanceData.csv");
  shiftEggs = new ArrayList<ShiftEgg>();

  float shiftRow = 0;
  // -- loading data in and collecting variable values
  for (String shift : shifts) {
    if (shiftRow > 0) { // -- skips first row
      String[] stats = split(shift, ",");
      float map = float(stats[1]);
      float paint = float(stats[5]);
      boolean won = boolean(stats[6]); //<>//
      float block = float(stats[14]);

      ShiftEgg newShift = new ShiftEgg(random(width), random(height), 13 * (1 +(map/10)), paint, won, block);
      while (newShift.isValidShift(newShift) == false) {
        // -- new coords until valid
        newShift = new ShiftEgg(random(width), random(height), 13 * (1 + (map/10)), paint, won, block);
      }
      shiftEggs.add(newShift);
      // -- adds to shiftEggs object array when valid
    }
    shiftRow++;
  }
}

void draw() {
  // -- TODO: make imageLoaded/ isDrawable method
  // -- checking mapEgg loaded properly
  if (shiftEgg.width == 0) {
    // -- image not loaded, doesn't start drawing
  } else if (shiftEgg.width == -1) {
    // -- error occured during loading
  } else {
    // -- image ready and can be drawn
  }

  // -- checking powerEgg loaded properly
  if (paintEgg.width == 0) {
    // -- image not loaded, doesn't start drawing
  } else if (paintEgg.width == -1) {
    // -- error occured during loading
  } else {
    // -- image ready and can be drawn
  }

  for (ShiftEgg s: shiftEggs) {
    s.display();
  }
}
