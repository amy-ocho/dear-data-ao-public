// -- displaying and interactig with 100 freelance shifts
PImage mapEgg; // -- map difficulty
ArrayList<MapEgg> mapEggs; // -- for valid map shapes

void setup() {
  size(1000, 720);
  background(0);
  
  mapEgg = requestImage("goldenEgg.png");
  mapEggs = new ArrayList<MapEgg>();
}

int success = 0; // -- 100 dataPoints
// -- varying based on map
float mapMin = 1;
float mapMax = 6;

void draw() {
  // -- displaying egg one at a time
  float currentMap = 1 + (random(mapMin, mapMax)/10);
  MapEgg nm = new MapEgg(random(width), random(height), 13*currentMap);
  
  // -- checking mapEgg loaded properly
  if (mapEgg.width == -1) {
    // -- image not loaded, doesn't start drawing
  } else if (mapEgg.width == -1) {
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
