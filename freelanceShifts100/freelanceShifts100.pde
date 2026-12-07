// -- displaying and interactig with 100 freelance shifts
PImage mapEgg, paintEgg; // -- map difficulty
ArrayList<MapEgg> mapEggs; // -- for valid map shapes

void setup() {
  size(1000, 720);
  background(0);
  
  mapEgg = requestImage("goldenEgg.png");
  paintEgg = requestImage("powerEgg.png");
  
  mapEggs = new ArrayList<MapEgg>();
}

int success = 0; // -- 100 dataPoints
// -- varying based on map
float mapMin = 1;
float mapMax = 7; // -- random max doesnt include 

float paintMax = 4;

void draw() {
  // -- displaying egg one at a time
  float currentMap = 1 + (random(mapMin, mapMax)/10);
  int currentPaint = int(random(paintMax)); //<>//
  
  MapEgg nm = new MapEgg(random(width), random(height), 13*currentMap, currentPaint); //<>//
  
  // -- TODO: make imageLoaded/ isDrawable method
  // -- checking mapEgg loaded properly
  if (mapEgg.width == 0) {
    // -- image not loaded, doesn't start drawing
  } else if (mapEgg.width == -1) {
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

  if (nm.isValidEgg(nm)) {
    nm.display(); // -- draws if valid
    mapEggs.add(nm);
    success +=1;

    if (success == 100) {
      println("Done!");
      noLoop();
    }
  }
  
}
