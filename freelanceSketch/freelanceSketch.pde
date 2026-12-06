// -- freelanceData map sketch //<>//
PImage smallFry, cohozuna, goldenEgg, powerEgg;

ArrayList<PowerEgg> powerEggs; // -- stores data points as powerEggs to be drawn

// -- margin between each powerEgg/ dataPoint
float eggMargin = 10;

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

  // -- golden egg to hold powerEgg/dataPoints
  goldenEgg = loadImage("goldenEgg2.png");
  imageMode(CENTER);
  noTint();
  image(goldenEgg, width/2, height/2, 600, 600);


  // -- loading in and iterating through freelanceData
  shifts = loadStrings("freelanceData.csv");

  int shiftRow = 0;
  for (String shift : shifts) {
    if (shiftRow > 0) { // -- skips first row
      String[] stats = split(shift, ",");
      float map = float(stats[1]);
      float evp = float(stats[3]);
      float hazard = float(stats[4]);
      
      PowerEgg newEgg = new PowerEgg(random(width), random(height), 10, map, evp, hazard);
      
      while (newEgg.isValidPowerEgg(newEgg) == false) { // -- retries until egg position is valid
        newEgg = new PowerEgg(random(width), random(height), 10, map, evp, hazard);
      }
      
      newEgg.draw();
      powerEggs.add(newEgg);
    }
      shiftRow++;
  }
}

void draw() {
  println(frameCount);
}
