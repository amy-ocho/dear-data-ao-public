// rota class for alluvial plot
class Rota {
  float rota; // -- will be used for mapping data
  int difficulty;
  float rating, frequency;
  
  // constructor for each object
  Rota(float rota, int difficulty, float rating, float frequency)
  {
    this.rota = rota;
    this.difficulty = difficulty;
    this.rating = rating;
    this.frequency = frequency;
  }
}
