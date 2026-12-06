/** code by Manohar Vanga, edited by Amy Ochonogor
 https://sighack.com/post/circle-packing-using-stochastic-search **/
class PowerEgg {
  float x, y, r; // -- x&y coord of powerEgg and its radius
  float map, evp, hazard; // -- egg radius scales with map difficulty

  // -- holding upper and lower bounds of expected hazard level for evp
  float[] IDV1 = {367, 465, 233.0, 253.0}; // [0]&[1] evp, [2]&[3] hazardLevel
  float[] IDV2 = {466, 532, 253.2, 266.4};
  float[] IDV3 = {533, 598, 266.6, 279.6};
  float[] IDV4 = {599, 698, 279.8, 299.6};

  // -- coordinates for animating powerEgg
  float xPos = x-r*map;
  float yPos = y-r*map;
  float sSize = 2*r*map;

  float shakeCorners[] = {xPos, yPos,
    xPos+sSize, yPos,
    xPos+sSize, yPos+sSize,
    xPos, yPos+sSize};

  PowerEgg(float x, float y, float r, float map, float evp, float hazard) {
    this.x = x;
    this.y = y;
    this.r = r;
    this.map = 1 + map/10;
    this.evp = evp;
    this.hazard = hazard;
  }

  void draw() {
    // -- speed at which the egg shakes in four corners

    // -- quad for egg shaking based on LCD/ (evp / HL)
    fill(0, 0, 200, 100);
    float xPos = x-r*map;
    float yPos = y-r*map;
    float sSize = 2*r*map; // -- EVP/HL relative to EVP's expected HL

    quad(xPos, yPos,
      xPos + sSize, yPos,
      xPos + sSize, yPos + sSize,
      xPos, yPos+ sSize);



    noTint();
    image(powerEgg, x, y, 2*r*map, 2*r*map);
  }

  // -- checking if egg is coliding with others
  boolean collides(PowerEgg egg) {
    if (dist(x, y, egg.x, egg.y) < (r + egg.r + eggMargin)) {
      return true;
    }
    return false;
  }

  // -- checking if egg can be drawn
  boolean isValidPowerEgg(PowerEgg newEgg) {
    if (dist(newEgg.x, newEgg.y, width/2, height/2) > 230) {
      return false;
    } // -- checks if egg is outside of goldenEgg

    for (PowerEgg egg : powerEggs) {
      if (newEgg.collides(egg)) {
        return false;
      }
    }
    return true; // -- egg is valid if inside goldenEgg and not coliding with other eggs
  }
}
