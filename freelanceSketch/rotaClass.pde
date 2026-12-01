// rota class for alluvial plot
class Rota {
  float rota; // -- will be used for mapping data
  float frequency;


  // -- drawing rotas
  float rotaX;
  float rotaWidth = rotaX + (frequency*10);



  // constructor for each object
  Rota(float rota,float frequency,float rotaX)
  {
    this.rota = rota;
    this.frequency = frequency;
    this.rotaX = rotaX;
  }

  void draw() {
    // rota strata
    fill(255,0,0);
    rect(rotaX, height-10, frequency*6.5, 15);
    
    // drawing shiftpoint for each rota
    float rotaXPos;
    for(int i = 1; i <= frequency; i++) {
      rotaWidth = rotaX + (frequency*6.5);
      rotaXPos = map(i, 1, frequency, rotaX+4, rotaWidth-4);
      
      fill(0,255, 0);
      circle(rotaXPos, height-5, 5); //<>//
    }
  }
}
