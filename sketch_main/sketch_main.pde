// grid dimensions and the array of vinyl objects
int vinylAmount = 100;
int rows = 10;
int columns = 10;
Vinyl[] vinyls = new Vinyl[vinylAmount];

// stores the listening observations imported from the csv file
Table listeningObservations;

// stores the currently selected vinyl, default as null
Vinyl selectedVinyl = null;

void setup(){
  size(800,800);
  
  // load listening observations from csv file, the first row is set as the column headings
  listeningObservations = loadTable("Listening_Observations.csv", "header");
  
  // checking the dimensions of the imported dataset
  println(listeningObservations.getRowCount());
  println(listeningObservations.getColumnCount());
  
  // printing each observed data
  for (TableRow row : listeningObservations.rows()){
    println(row.getInt("instantId"));
    println(row.getString("song"));
    println(row.getString("artist"));
    println(row.getInt("rating"));
    println("-----------------");
  }  
  
  // creating a 10x10 grid of vinyls
  for (int row = 0; row < rows; row++){
    for (int col = 0; col<columns; col++){
      // calculating cell dimensions according to canvas
      float cellWidth = (float) width/columns;
      float cellHeight = (float) height/rows;
      // getting the index of the grid
      int index = row * columns + col;
      // x,y positions of each vinyl
      float x = cellWidth/2 + col * cellWidth;
      float y = cellHeight/2 + row * cellHeight;
      
      // if the observation with the index exists
      if (index<listeningObservations.getRowCount()) {
        // retrieves and extracts the observation data
        TableRow observation = listeningObservations.getRow(index);
        int instantId = observation.getInt("instantId");
        String song = observation.getString("song");
        String artist = observation.getString("artist");
        String date = observation.getString("date");
        String time = observation.getString("time");
        int rating = observation.getInt("rating");
        String emotionalResponse = observation.getString("emotionalResponse");
        String activity = observation.getString("activity");
        // creates the vinyl object with the observation attributes
        vinyls[index] = new Vinyl(x,y,instantId, song, artist,date,time,rating,
        emotionalResponse, activity);
      }
    }
  }
}

void draw(){
  background(250);
  
  // draws the vinyl objects, if it's not null
  for (int i = 0; i < vinylAmount; i++){
    if (vinyls[i] != null){
      vinyls[i].draw();
    }
  }
  // displays the selected vinyls details
  if(selectedVinyl!=null){
    selectedVinyl.displayDetails();
  }
}
// for the selection and deselection of vinyls
void mousePressed() {
  // closes the info popup if vinyl is already selected
  if (selectedVinyl!=null){
    selectedVinyl = null;
    return;
  }
  // searches for the vinyl clicked by user
  for(int i = 0; i<vinyls.length;i++) {
    if(vinyls[i] != null){
      if(vinyls[i].isMouseIn()){
        // stores a reference to the selected vinyl
        selectedVinyl = vinyls[i];
        return;
      }
    }
  }
}
