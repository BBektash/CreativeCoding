// represent the song listening observation as a class
class Vinyl {
  // position and rotation fields
  float x, y; // position x, y of vinyl
  float angle;
  float rotationSpeed;
  
  // data from the listening observation
  int instantId;
  String song;
  String artist;
  String date;
  String time;
  int rating;
  String emotionalResponse;
  String activity;
  
    //Constructor, initialising the graphical and observation fields
    Vinyl(float sx, float sy, int sinstantId, String ssong, String sartist,
    String sdate, String stime,
    int srating, String semotionalResponse, String sactivity) {
      
      x = sx;
      y = sy;
      angle = 0;
      rotationSpeed = 0.02;
      instantId = sinstantId;
      song = ssong;
      artist = sartist;
      date = sdate;
      time = stime;
      rating = srating;
      emotionalResponse = semotionalResponse;
      activity = sactivity;   
    }  

    
    void draw() {
      // saves the co-ordinate system and rotates around the centre of that vinyl
      pushMatrix();
      translate(x,y);
      rotate(angle);
      
      // draws the vinyl and its grooves
      fill(80);
      strokeWeight(1);
      
      ellipse(0, 0, 50, 50);
      ellipse(0, 0, 40, 40);
      ellipse(0,0, 30, 30);
      ellipse(0, 0, 20, 20);
      ellipse(0, 0, 10, 10);
      // temporary bold grooves to show rotation and will be replaced by morse code
      noFill();
      strokeWeight(3);
      arc(0,0,40,40,0,radians(60));
      // resets the co-ordinate system
      popMatrix();
      // increases the rotation angle for the next frame
      angle += rotationSpeed;
    }
}
