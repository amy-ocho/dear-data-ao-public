// -- displaying and interactig with 100 freelance shifts  //<>//
PImage mapEgg, paintEgg; // -- map difficulty
ArrayList<MapEgg> mapEggs; // -- for valid map shapes

int success = 0; // -- 100 dataPoints
// -- varying based on map
float mapMin = 1;
float mapMax = 7; // -- random max doesnt include

float paintMax = 4;
boolean isWon = true;
boolean isBlocked = false;

void setup() {
  size(1000, 720);
  background(0);
  smooth();

  mapEgg = requestImage("goldenEgg.png");
  paintEgg = requestImage("powerEgg.png");

  mapEggs = new ArrayList<MapEgg>();
}
void draw() {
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

  float currentMap = 1 + (random(mapMin, mapMax)/10);
  int currentPaint = int(random(paintMax));
  int currentWon = int(random(3)); 
  if (currentWon == 1) {
    // -- shift won so isWon value remains true
    isBlocked = false;
  } else if (currentWon == 0){
    // -- shift loss so isWon is false
    // -- adding blocked to keep them separate, with data this can be removed
    isWon = false;
    isBlocked = false;
  } else if (currentWon == 2) {
    isBlocked = true;  
  }
  
  MapEgg nm = new MapEgg(random(width), random(height), 13*currentMap, currentPaint, boolean(currentWon), isBlocked);


  if (nm.isValidEgg(nm)) {
    // -- displaying egg one at a time
    nm.display(); // -- draws if valid
    mapEggs.add(nm);  //<>//
    success +=1;

    if (success == 100) {
      println("Done!");
      noLoop();
    }
    for (MapEgg egg : mapEggs) {
      egg.display(); // -- draws one at a time
    }
  }
}
