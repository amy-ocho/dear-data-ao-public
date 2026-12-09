// -- displaying and interactig with 100 freelance shifts  //<>// //<>// //<>//
PImage shiftEgg, paintEgg; // -- map difficulty
ArrayList<MapEgg> mapEggs; // -- for valid map shapes

// -- stores freelanceData
String[] shifts;
ArrayList<ShiftEgg> shiftEggs; // -- for objects
int shiftmargin = 10; // -- margin for data points

void setup() {
  size(1000, 720);
  background(0);
  smooth();

  shiftEgg = requestImage("goldenEgg.png");
  shift = loadStrings("freelanceData.csv");
  shiftEggs = new ArrayList<ShiftEgg>();
  
  // -- loading data in and collecting variable values
  for (String shift : shifts) {
    if (shiftRow > 0) { // -- skips first row
      String[] stats = split(shift, ",");
      float map = float(stats[1]);
      float evp = float(stats[3]);
      boolean won = boolean(stats[6]);
      float block = float(stats[15]); 
      
      ShiftEgg newShift = new shiftEgg(random(width), random(height), shiftMargin, map, evp, won, block);
      while (shiftEgg.isValidEgg(newShift) == false) {
        // -- new coords until valid 
        newShift = new shiftEgg(random(width), random(height), shiftMargin, map, evp, won, block);
      }
  
  
  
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
