int vinylAmount = 100;
int rows = 10;
int columns = 10;
Vinyl[] vinyls = new Vinyl[vinylAmount];
Table listeningObservations;
void setup(){
  size(800,800);
  
  listeningObservations = loadTable("Listening_Observations.csv", "header");
  println(listeningObservations.getRowCount());
  println(listeningObservations.getColumnCount());
  
  for (TableRow row : listeningObservations.rows()){
    println(row.getInt("instantId"));
    println(row.getString("song"));
    println(row.getString("artist"));
    println(row.getInt("rating"));
    println("-----------------");
  }  
  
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
