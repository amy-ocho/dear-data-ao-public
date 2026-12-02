class Map {
  float count;    // shift number in rota
  float frequency;    // number of shifts played at current map difficulty
  float mapStart, mapEnd;    // start and end of each rota space on sketch 
  float x, y;  // x and y Coord on sketch
  
  Map(float count) {
    this.count = count;
    y = height-90;
  }
  
  void drawCircle() {
    fill(0,255,0);
    circle(x,y,5);
  }
}

// map1 subclass
class Map1 extends Map {
  Map1(float count) {
    super(count);
    this.frequency = 23;
    this.mapStart = 320;
    this.mapEnd = 454;
    this.x = map(count, 1, frequency, mapStart, mapEnd);
  }
}
// map2 subclass
class Map2 extends Map {
  Map2(float count) {
    super(count);
    this.frequency = 17;
    this.mapStart = 455;
    this.mapEnd = 557;
    this.x = map(count, 1, frequency, mapStart, mapEnd);
  }
}
// map3 subclass
class Map3 extends Map {
  Map3(float count) {
    super(count);
    this.frequency = 13;
    this.mapStart = 558;
    this.mapEnd = 636;
    this.x = map(count, 1, frequency, mapStart, mapEnd);
  }
}
// map4 subclass
class Map4 extends Map {
  Map4(float count) {
    super(count);
    this.frequency = 3; // -- 3 instead of 2 so that second shift shows
    this.mapStart = 637;
    this.mapEnd = 648;
    this.x = map(count, 1, frequency, mapStart, mapEnd);
  }
}
// map5 subclass
class Map5 extends Map {
  Map5(float count) {
    super(count);
    this.frequency = 21;
    this.mapStart = 650;
    this.mapEnd = 776;
    this.x = map(count, 1, frequency, mapStart, mapEnd);
  }
}
// map6 subclass
class Map6 extends Map {
  Map6(float count) {
    super(count);
    this.frequency = 23;
    this.mapStart = 777;
    this.mapEnd = 915;
    this.x = map(count, 1, frequency, mapStart, mapEnd);
  }
}
