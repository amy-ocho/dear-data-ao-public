// -- freelanceData map sketch  //<>//
// -- holds freelanceData file
String[] shiftRows; // -- array to hold

// -- holds ShiftClass objects
ArrayList<Rota> rotas = new ArrayList<Rota>(); //<>//
ArrayList<Map> maps = new ArrayList<Map>();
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
  int mapCount1 = 0;
  int mapCount2 = 0;
  int mapCount3 = 0;
  int mapCount4 = 0;
  int mapCount5 = 0;
  int mapCount6 = 0; // -- counting each map's shift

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
        Rota1 r = new Rota1(shift); // - adding to its rota
        rotas.add(r);
        
        // -- mapDifficulty2
        mapCount2++;
        Map2 m = new Map2(mapCount2);
        maps.add(m);
      }
        
      // -- rota2
      else if (shift >= 11 && shift <= 30) {   
        Rota2 r = new Rota2(shift);
        rotas.add(r);
        
        // -- map diff 6
        mapCount6++;
        Map6 m = new Map6(mapCount6);
        maps.add(m);
      }
      
      // -- rota3
      else if (shift >= 31 && shift <= 37) {   
        Rota2 r = new Rota2(shift);
        rotas.add(r);
        
        mapCount5++;
        Map5 m = new Map5(mapCount5);
        maps.add(m);
      }
      
      // -- rota4
      else if (shift >= 38 && shift <= 50) {   
        Rota2 r = new Rota2(shift);
        rotas.add(r);
        
        mapCount1++;
        Map1 m = new Map1(mapCount1);
        maps.add(m);
      }
      
      // -- rota5
      else if (shift >= 51 && shift <= 53) {   
        Rota2 r = new Rota2(shift);
        rotas.add(r);
        
        mapCount3++;
        Map3 m = new Map3(mapCount3);
        maps.add(m);
      }
      // -- rota6
      else if (shift >= 54 && shift <= 55) {   
        Rota2 r = new Rota2(shift);
        rotas.add(r);
        
        mapCount4++;
        Map4 m = new Map4(mapCount4);
        maps.add(m);
      }
      // -- rota7
      else if (shift >= 56 && shift <= 70) {   
        Rota2 r = new Rota2(shift);
        rotas.add(r);
        
        mapCount5++;
        Map5 m = new Map5(mapCount5);
        maps.add(m);
      }
      // -- rota8
      else if (shift >= 71 && shift <= 80) {   
        Rota2 r = new Rota2(shift);
        rotas.add(r);
        
        mapCount1++;
        Map1 m = new Map1(mapCount1);
        maps.add(m);
      }
      // -- rota9
      else if (shift >= 81 && shift <= 90) {   
        Rota2 r = new Rota2(shift);
        rotas.add(r);
        
        mapCount3++;
        Map3 m = new Map3(mapCount3);
        maps.add(m);
      }
      // -- rota10
      else if (shift >= 91 && shift <= 97) {   
        Rota2 r = new Rota2(shift);
        rotas.add(r);
        
        mapCount2++;
        Map2 m = new Map2(mapCount2);
        maps.add(m);
      }
      // -- rota11
      else if (shift >= 98 && shift <= 100) {   
        Rota2 r = new Rota2(shift);
        rotas.add(r);
        
        mapCount6++;
        Map6 m = new Map6(mapCount6);
        maps.add(m);
      }
    }
      dataRow++;
  }
}

void draw()
{
  for (Rota r : rotas) {
    r.drawCircle();
  }
  
  for (Map m : maps) {
    m.drawCircle(); //<>//
  }

  // first ctrl point
  fill(0, 255, 0);
  circle(200, height-40, 10);

  // second ctrl point
  fill(0, 255, 0);
  circle(1030, height-40, 10);
}
