// -- freelanceData map sketch //<>//
// -- holds freelanceData file
String[] shiftRows; // -- array to hold

// -- holds ShiftClass objects
ArrayList<Curve> curves = new ArrayList<Curve>();

// -- rota Objects ()for 11 rotas
RotaField[] rotas;
// -- map objects for 6 maps
MapField[] maps;

float[] lowerBound, upperBound, startX, endX;

PImage smallFry, cohozuna, goldenEgg;


void setup()
{
  size (1120, 600);
  smooth();

  // smallFry as background
  smallFry = loadImage("smallFry.png");
  image(smallFry, 0, 0, 256, 256);

  // -- displaying smallFry across canvas
  for (int x = 0; x <= width; x+= 256) {
    for (int y = 0; y <= height; y+= 256) { // smallFry is 256x256 pixels
      tint(100);
      image(smallFry, x, y);
    }
  }

  // -- cohozuna for plotting
  cohozuna = loadImage("cohozuna.png");

  //copy(width/4, 25, 644, 600, width/4, 25, 644, 600);

  // -- styling cohozuna with blend


  // -- golden egg for reference
  goldenEgg = loadImage("goldenEgg.png");
  image(goldenEgg, 100, height/2, 10, 10);

  //fill(255);
  //circle(280, height-175, 10);
  //circle(800, height-175, 10);

  //// creating rota object variable values
  //lowerBound = new float[11];
  //upperBound = new float[11];
  //startX = new float[11];
  //endX = new float[11];

  //createRotaValues(lowerBound, 1, 11, 31, 38, 51, 54, 56, 71, 81, 91, 98);
  //createRotaValues(upperBound, 10, 30, 37, 50, 53, 55, 70, 80, 90, 97, 100);
  //createRotaValues(startX, 330, 396, 526, 571, 616, 675, 688, 786, 851, 916, 961);
  //createRotaValues(endX, 395, 525, 570, 655, 674, 687, 785, 850, 915, 960, 980);

  //// -- creating rota objects
  //rotas = new RotaField[11];
  //for (int i = 0; i < rotas.length; i++) {
  //  rotas[i] = new RotaField(lowerBound[i], upperBound[i], startX[i], endX[i]);
  //}

  //// creating map object variable values
  //lowerBound = new float[6];
  //upperBound = new float[6];
  //startX = new float[6];
  //endX = new float[6];

  //createMapValues(lowerBound, 1, 1, 1, 1, 1, 1);
  //createMapValues(upperBound, 23, 17, 13, 3, 21, 23);
  //createMapValues(startX, 320, 455, 558, 637, 650, 777);
  //createMapValues(endX, 454, 557, 636, 648, 776, 915);

  //// -- creating map objects
  //maps = new MapField[6];
  //for (int i = 0; i < maps.length; i++) {
  //  maps[i] = new MapField(lowerBound[i], upperBound[i], startX[i], endX[i]);
  //}

  //// -- read freelanceData row to create onject
  //int dataRow = 0;
  //int mapCount1 = 0;
  //int mapCount2 = 0;
  //int mapCount3 = 0;
  //int mapCount4 = 0;
  //int mapCount5 = 0;
  //int mapCount6 = 0; // -- counting each map's shift

  //shiftRows = loadStrings("freelanceData.csv"); // -- loads freelanceData from file

  //// -- creating objects for Shift class from each data row
  //for (String shiftRow : shiftRows) {
  //  if (dataRow > 0) { // -- ignores header
  //    // -- store shift method
  //    // -- split row at comma and store output in stats
  //    String[] stats = split(shiftRow, ",");
  //    float shift = float(stats[0]);

  //    // -- rota1
  //    if (shift >= 1 && shift <= 10) {
  //      float x1 = rotas[0].getXCoord(shift);
  //      float y1 = rotas[0].y;

  //      mapCount2++;
  //      float x2 = maps[1].getXCoord(float(mapCount2));
  //      float y2 = maps[1].y;

  //      // -- adding to curve
  //      Curve c = new Curve(x1, y1, x2, y2);
  //      curves.add(c);
  //    }

  //    // -- rota2
  //    else if (shift >= 11 && shift <= 30) {
  //      float x1 = rotas[1].getXCoord(shift);
  //      float y1 = rotas[1].y;

  //      mapCount6++;
  //      float x2 = maps[5].getXCoord(float(mapCount6));
  //      float y2 = maps[5].y;

  //      // -- adding to curve
  //      Curve c = new Curve(x1, y1, x2, y2);
  //      curves.add(c);
  //    }

  //    // -- rota3
  //    else if (shift >= 31 && shift <= 37) {
  //      float x1 = rotas[2].getXCoord(shift);
  //      float y1 = rotas[2].y;

  //      mapCount5++;
  //      float x2 = maps[4].getXCoord(float(mapCount5));
  //      float y2 = maps[4].y;

  //      // -- adding to curve
  //      Curve c = new Curve(x1, y1, x2, y2);
  //      curves.add(c);
  //    }

  //    // -- rota4
  //    else if (shift >= 38 && shift <= 50) {
  //      float x1 = rotas[3].getXCoord(shift);
  //      float y1 = rotas[3].y;

  //      mapCount1++;
  //      float x2 = maps[0].getXCoord(float(mapCount1));
  //      float y2 = maps[0].y;

  //      // -- adding to curve
  //      Curve c = new Curve(x1, y1, x2, y2);
  //      curves.add(c);
  //    }

  //    // -- rota5
  //    else if (shift >= 51 && shift <= 53) {
  //      float x1 = rotas[4].getXCoord(shift);
  //      float y1 = rotas[4].y;

  //      mapCount3++;
  //      float x2 = maps[2].getXCoord(float(mapCount3));
  //      float y2 = maps[2].y;

  //      // -- adding to curve
  //      Curve c = new Curve(x1, y1, x2, y2);
  //      curves.add(c);
  //    }
  //    // -- rota6
  //    else if (shift >= 54 && shift <= 55) {
  //      float x1 = rotas[5].getXCoord(shift);
  //      float y1 = rotas[5].y;

  //      mapCount4++;
  //      float x2 = maps[3].getXCoord(float(mapCount4));
  //      float y2 = maps[3].y;

  //      // -- adding to curve
  //      Curve c = new Curve(x1, y1, x2, y2);
  //      curves.add(c);
  //    }
  //    // -- rota7
  //    else if (shift >= 56 && shift <= 70) {
  //      float x1 = rotas[6].getXCoord(shift);
  //      float y1 = rotas[6].y;

  //      mapCount5++;
  //      float x2 = maps[4].getXCoord(float(mapCount5));
  //      float y2 = maps[4].y;

  //      // -- adding to curve
  //      Curve c = new Curve(x1, y1, x2, y2);
  //      curves.add(c);
  //    }
  //    // -- rota8
  //    else if (shift >= 71 && shift <= 80) {
  //      float x1 = rotas[7].getXCoord(shift);
  //      float y1 = rotas[7].y;

  //      mapCount1++;
  //      float x2 = maps[0].getXCoord(float(mapCount1));
  //      float y2 = maps[0].y;

  //      // -- adding to curve
  //      Curve c = new Curve(x1, y1, x2, y2);
  //      curves.add(c);
  //    }
  //    // -- rota9
  //    else if (shift >= 81 && shift <= 90) {
  //      float x1 = rotas[8].getXCoord(shift);
  //      float y1 = rotas[8].y;

  //      mapCount3++;
  //      float x2 = maps[2].getXCoord(float(mapCount3));
  //      float y2 = maps[2].y;

  //      // -- adding to curve
  //      Curve c = new Curve(x1, y1, x2, y2);
  //      curves.add(c);
  //    }
  //    // -- rota10
  //    else if (shift >= 91 && shift <= 97) {
  //      float x1 = rotas[9].getXCoord(shift);
  //      float y1 = rotas[9].y;

  //      mapCount2++;
  //      float x2 = maps[1].getXCoord(float(mapCount2));
  //      float y2 = maps[1].y;

  //      // -- adding to curve
  //      Curve c = new Curve(x1, y1, x2, y2);
  //      curves.add(c);
  //    }
  //    // -- rota11
  //    else if (shift >= 98 && shift <= 100) {
  //      float x1 = rotas[10].getXCoord(shift);
  //      float y1 = rotas[10].y;

  //      mapCount6++;
  //      float x2 = maps[5].getXCoord(float(mapCount6));
  //      float y2 = maps[5].y;

  //      // -- adding to curve
  //      Curve c = new Curve(x1, y1, x2, y2);
  //      curves.add(c);
  //    }
  //  }
  //  dataRow++;
  //}
  //noFill();
  //for (Curve c : curves) {
  //  c.draw();
  //}
}

void draw()
{
  noTint();
  image(cohozuna, width/4, 25, 644, 600);
  filter(POSTERIZE, 8);


  // first ctrl point
  //fill(0, 255, 0);
  //circle(200, height-40, 10);

  //// second ctrl point
  //fill(0, 255, 0);
  //circle(1030, height-40, 10);
}
