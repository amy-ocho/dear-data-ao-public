class Map {
  float map;
  float frequency;
  
  float mapX;
  float mapWidth;
  
  Map(float map, float frequency, float mapX) {
    this.map = map;
    this.frequency = frequency;
    this.mapX = mapX;
  }
  
  void draw() {
    // map strata
    fill(0,255,0);
    rect(mapX, height-90, frequency*6, 15);
    
    // drawing shiftpoint for each rota
    // drawing shiftpoint for each rota
    float mapXPos;
    for(int i = 1; i <= frequency; i++) {
      mapWidth = mapX + (frequency*6);
      mapXPos = map(i, 1, frequency, mapX+4, mapWidth-4);
      fill(0, 0,255);
      circle(mapXPos, height-83, 5);
    }
  }
  
  
}
