// -- displaying and interactig with 100 freelance shifts  //<>// //<>//
PImage shiftEgg, paintEgg; // -- map difficulty

// -- stores freelanceData
String[] shifts;
ArrayList<ShiftEgg> shiftEggs; // -- for objects
int shiftMargin = 10; // -- margin for data points

PImage[] banners = new PImage[6];

void setup() {
  size(1300, 600);
  background(0);
  smooth();

  // -- loading bgbanners images
  for (int i = 0; i < banners.length; i++) {
    banners[i] = loadImage("banner" + i + ".png");
  }
  float x = 0;
  float y = 0;
  for (int i = 0; i < banners.length; i++) {
  filter(GRAY);
  tint(75);
    image(banners[i], x, y, 650, 200);
    if (x == 650) {
      x = 0;
      y+= 200;
      filter(GRAY);
      image(banners[i], x, y, 650, 200);
    } else {
      x+= 650;
    }
  }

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
      boolean won = boolean(stats[6]);
      float block = float(stats[14]);

      ShiftEgg newShift = new ShiftEgg(random(60, width-60), random(60, height-60), 13 * (1 +(map/10)), paint, won, block);
      while (newShift.isValidShift(newShift) == false) {
        // -- new coords until valid
        newShift = new ShiftEgg(random(60, width-60), random(60, height-60), 13 * (1 + (map/10)), paint, won, block);
      }
      shiftEggs.add(newShift);
      // -- adds to shiftEggs object array when valid
    }
    shiftRow++;
  }
}

void draw() {
  // -- checking mapEgg loaded properly
  checkLoad(shiftEgg);
  // -- checking powerEgg loaded properly
  checkLoad(paintEgg);

  for (ShiftEgg s : shiftEggs) {
    s.display();
  }
}

boolean checkLoad(PImage image) {
  if (image.width == 0) {
    // -- image not loaded, doesn't start drawing
  } else if (image.width == -1) {
    // -- error occured during loading
    return false;
  } else {
    // -- image ready and can be drawn
  }
  return true;
}
