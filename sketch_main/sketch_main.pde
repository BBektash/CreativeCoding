int vinylAmount = 100;
int rows = 10;
int columns = 10;
Vinyl[] vinyls = new Vinyl[vinylAmount];

void setup(){
  size(800,800);
 
  for (int row = 0; row < rows; row++){
    for (int col = 0; col<columns; col++){
      float cellWidth = (float) width/columns;
      float cellHeight = (float) height/rows;
      int index = row * 10 + col;
      float x = cellWidth/2 + col * cellWidth;
      float y = cellHeight/2 + row * cellHeight;
      
      vinyls[index] = new Vinyl(x,y);
    }
  }
}

void draw(){
  background(250);
  for (int i = 0; i < vinylAmount; i++){
    vinyls[i].draw();
  }  
}
