// -- freelanceData map sketch  //<>//
// -- holds freelanceData file
String[] shiftRows; // -- array to hold

// -- holds ShiftClass objects
ArrayList<Rota> rotasTest = new ArrayList<Rota>(); //<>//
PImage cohoImg;

void setup()
{
  size (1120, 625);
  background(0);
  smooth();


  cohoImg = loadImage("cohozuna.jpg");

  image(cohoImg, 0, 0);

  fill(255);
  circle(280, height-175, 10);
  circle(800, height-175, 10);

  // -- read freelanceData row to create onject
  int dataRow = 0;

  shiftRows = loadStrings("freelanceData.csv"); // -- loads freelanceData from file

  // -- creating objects for Shift class from each data row
  for (String shiftRow : shiftRows) {
    if (dataRow > 0) { // -- ignores header
      // -- store shift method
      // -- split row at comma and store output in stats
      String[] stats = split(shiftRow, ",");
      float shift = float(stats[0]);
      
      // -- rota1
      if (shift >= 1 && shift <= 10) {
        Rota1 r = new Rota1(shift);
        rotasTest.add(r);
      }
        
      // -- rota2
      else if (shift >= 11 && shift <= 30) {   
        Rota2 r = new Rota2(shift);
        rotasTest.add(r);
      }
      
      // -- rota3
      else if (shift >= 31 && shift <= 37) {   
        Rota2 r = new Rota2(shift);
        rotasTest.add(r);
      }
      
      // -- rota4
      else if (shift >= 38 && shift <= 50) {   
        Rota2 r = new Rota2(shift);
        rotasTest.add(r);
      }
      
      // -- rota5
      else if (shift >= 51 && shift <= 53) {   
        Rota2 r = new Rota2(shift);
        rotasTest.add(r);
      }
      // -- rota6
      else if (shift >= 54 && shift <= 55) {   
        Rota2 r = new Rota2(shift);
        rotasTest.add(r);
      }
      // -- rota7
      else if (shift >= 56 && shift <= 70) {   
        Rota2 r = new Rota2(shift);
        rotasTest.add(r);
      }
      // -- rota8
      else if (shift >= 71 && shift <= 80) {   
        Rota2 r = new Rota2(shift);
        rotasTest.add(r);
      }
      // -- rota9
      else if (shift >= 81 && shift <= 90) {   
        Rota2 r = new Rota2(shift);
        rotasTest.add(r);
      }
      // -- rota10
      else if (shift >= 91 && shift <= 97) {   
        Rota2 r = new Rota2(shift);
        rotasTest.add(r);
      }
      // -- rota11
      else if (shift >= 98 && shift <= 100) {   
        Rota2 r = new Rota2(shift);
        rotasTest.add(r);
      }
    }
      dataRow++;
  }
}

void draw()
{
  for (Rota r : rotasTest) {
    r.drawCircle(); //<>//
  }

  // first ctrl point
  fill(0, 255, 0);
  circle(200, height-40, 10);

  // second ctrl point
  fill(0, 255, 0);
  circle(1030, height-40, 10);
}
