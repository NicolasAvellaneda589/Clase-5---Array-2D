int cellSize = 20;
int cols, rows;
float[][] distancias;

void setup() {
  size(800, 600);
  cols = width / cellSize;
  rows = height / cellSize;

  distancias = new float[cols][rows];
  noStroke();
}

void draw() {
  background(0);
  float maxDist = dist(0, 0, width, height);

  for (int i = 0; i < cols; i++) {
    for (int j = 0; j < rows; j++) {

      int x = i * cellSize;
      int y = j * cellSize;

      float centroX = x + cellSize / 2;
      float centroY = y + cellSize / 2;

      float d = dist(mouseX, mouseY, centroX, centroY);

    
      distancias[i][j] = d;


      float gris = map(d, 0, maxDist, 255, 0);

      fill(gris);
      rect(x, y, cellSize, cellSize);
    }
  }
}
