/** code by Manohar Vanga, edited by Amy Ochonogor
 https://sighack.com/post/circle-packing-using-stochastic-search **/
class PowerEgg {
  float x,y;
  float r, map; // -- egg radius scales with map difficulty
  float mapScalar, eggSize; // -- calculations for sizing egg

  // -- new constructor for when having valid xCoords
  PowerEgg(float r, float map) {
    
    this.r = r;
    this.map = map;
    mapScalar = 1 + (map/10);
    eggSize = 2*r*mapScalar;
  }

  void display(float x, float y) {
    noTint();
    imageMode(CENTER);
    image(powerEgg, x, y, eggSize, eggSize);
  }
  
  float getEggSize() {
    return eggSize;
  }
}
