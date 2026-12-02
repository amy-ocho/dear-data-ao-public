// stores each shift in its respective rota (11 in total)
class Rota {
  float shift;    // shift number in rota
  float firstShift, lastShift;    // number of first and last shift in each rota
  float rotaStart, rotaEnd;    // start and end of each rota space on sketch 
  float x; 
  float y;  // x and y Coord on sketch
  
  Rota(float shift) {
    this.shift = shift;
    y = height-5;
  }
  
  void drawCircle() {
    fill(0,0,255);
    circle(x,y,5);
  }
}

// -- rota1 subclass
class Rota1 extends Rota {
  Rota1(float shift) {
    super(shift);
    this.firstShift = 1;
    this.lastShift = 10;
    this.rotaStart = 330;
    this.rotaEnd = 395;
    this.x = map(shift, firstShift, lastShift, rotaStart, rotaEnd);
  }
  
}

// -- rota 2 subclass
class Rota2 extends Rota {
  Rota2(float shift) {
    super(shift);
    this.firstShift = 11;
    this.lastShift = 30;
    this.rotaStart = 396;
    this.rotaEnd = 525;
    this.x = map(shift, firstShift, lastShift, rotaStart, rotaEnd);
  }
}

// -- rota 3 subclass
class Rota3 extends Rota {
  Rota3(float shift) {
    super(shift);
    this.firstShift = 31;
    this.lastShift = 37;
    this.rotaStart = 526;
    this.rotaEnd = 570;
    this.x = map(shift, firstShift, lastShift, rotaStart, rotaEnd);
  }
}

// -- rota4 subclass
class Rota4 extends Rota {
  Rota4(float shift) {
    super(shift);
    this.firstShift = 38;
    this.lastShift = 50;
    this.rotaStart = 571;
    this.rotaEnd = 655;
    this.x = map(shift, firstShift, lastShift, rotaStart, rotaEnd);
  }
}

// -- rota5
class Rota5 extends Rota {
  Rota5(float shift) {
    super(shift);
    this.firstShift = 51;
    this.lastShift = 53;
    this.rotaStart = 656;
    this.rotaEnd = 674;
    this.x = map(shift, firstShift, lastShift, rotaStart, rotaEnd);
  }
}

// -- rota6
class Rota6 extends Rota {
  Rota6(float shift) {
    super(shift);
    this.firstShift = 54;
    this.lastShift = 55;
    this.rotaStart = 675;
    this.rotaEnd = 687;
    this.x = map(shift, firstShift, lastShift, rotaStart, rotaEnd);
  }
}

// -- rota 7
class Rota7 extends Rota {
  Rota7(float shift) {
    super(shift);
    this.firstShift = 56;
    this.lastShift = 70;
    this.rotaStart = 686;
    this.rotaEnd = 785;
    this.x = map(shift, firstShift, lastShift, rotaStart, rotaEnd);
  }
}

// -- rota8
class Rota8 extends Rota {
  Rota8(float shift) {
    super(shift);
    this.firstShift = 71;
    this.lastShift = 80;
    this.rotaStart = 786;
    this.rotaEnd = 850;
    this.x = map(shift, firstShift, lastShift, rotaStart, rotaEnd);
  }
}

// -- rota9
class Rota9 extends Rota {
  Rota9(float shift) {
    super(shift);
    this.firstShift = 81;
    this.lastShift = 90;
    this.rotaStart = 851;
    this.rotaEnd = 915;
    this.x = map(shift, firstShift, lastShift, rotaStart, rotaEnd);
  }
}

// -- rota10
class Rota10 extends Rota {
  Rota10(float shift) {
    super(shift);
    this.firstShift = 91;
    this.lastShift = 97;
    this.rotaStart = 916;
    this.rotaEnd = 960;
    this.x = map(shift, firstShift, lastShift, rotaStart, rotaEnd);
  }
}

// -- rota11
class Rota11 extends Rota {
  Rota11(float shift) {
    super(shift);
    this.firstShift = 98;
    this.lastShift = 100;
    this.rotaStart = 961;
    this.rotaEnd = 980;
    this.x = map(shift, firstShift, lastShift, rotaStart, rotaEnd);
  }
}
