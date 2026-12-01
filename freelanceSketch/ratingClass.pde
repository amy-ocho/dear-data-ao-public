class Rating {
  float rating;
  float frequency;
  
  float ratingX;
  float ratingWidth;
  
  Rating(float rating, float frequency, float ratingX) {
    this.rating = rating;
    this.frequency = frequency;
    this.ratingX = ratingX;
  }
  
  void draw() {
    // map strata
    fill(0,0,255);
    rect(ratingX, height-180, frequency*5.25, 15);
    
    // drawing shiftpoint for each rota
    // drawing shiftpoint for each rota
    float shiftXPos;
    for(int i = 1; i <= frequency; i++) {
      ratingWidth = ratingX + (frequency*5.25);
      shiftXPos = map(i, 1, frequency, ratingX+4, ratingWidth-4);
      fill(255,255, 0);
      circle(shiftXPos, height-175, 5);
    }
  }
  
    
  
}
