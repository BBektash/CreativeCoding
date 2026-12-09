// represent the song listening observation as a class
class Vinyl {
  // position and rotation fields
  float x, y;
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
  color labelColour;

  // morse code representations of the song and artist names
  String songMorse;
  String artistMorse;
  
    //Constructor, initialising the graphical and observation fields
    Vinyl(float sx, float sy, int sinstantId, String ssong, String sartist,
    String sdate, String stime,
    int srating, String semotionalResponse, String sactivity) {
      
      x = sx;
      y = sy;
      angle = 0;
      instantId = sinstantId;
      song = ssong;
      artist = sartist;
      date = sdate;
      time = stime;
      rating = srating;
      emotionalResponse = semotionalResponse;
      activity = sactivity; 
      
      // determines the rotation speed based on the song rating
      rotationSpeed = map(srating, 1, 10, 0.005, 0.05);
      
      // converts the song and artist names into morse code
      songMorse = textToMorse(song);
      artistMorse = textToMorse(artist);
      
      // determines the label colour based on the emotional response
      labelColour = emotionToColour(emotionalResponse);
    }
    // converts a supported character into its morse code version
    String letterToMorse(char letter) {
      String alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ,";
      String[] morseCode = {".-", "-...", "-.-.", "-..", ".", "..-.", "--.",
      "....", "..", ".---", "-.-", ".-..", "--", "-.", "---", ".--.", "--.-",
      ".-.", "...", "-", "..-", "...-", ".--", "-..-", "-.--", "--..", "--..--"};
      letter = Character.toUpperCase(letter);
      int letter_index = alphabet.indexOf(letter);
      if (letter_index!=-1){
        return morseCode[letter_index];
      } else {
        return "";
      }
    }
    // converts a string into morse code
    String textToMorse(String text) {
      String textMorse = "";
      // converts each character into morse code with a space
      for(int i = 0; i<text.length(); i++){
        textMorse += letterToMorse(text.charAt(i)) + " ";
      }
      // removes leading and trailing whitespace
      return textMorse.trim();
    }
    // calculates the total units needed to display that morse code sequence
    int countMorseUnits(String morse){
      int units = 0;
      for(int i = 0; i<morse.length(); i++){
        if(morse.charAt(i) == '.'){
          // one unit for the dot and one for spacing
          units += 2;
        } else if(morse.charAt(i) == '-'){
          // three units for dash and one for spacing
          units += 4;
        } else {
          // adds spacing between encoded characters
          units += 2;
        }
      }
      return units;  
    }
    // assigns a colour to the emotional response
    color emotionToColour(String emotion){
      emotion = emotion.trim();
      IntDict emotionColours = new IntDict();
      emotionColours.set("Happy", color(255, 200, 48));
      emotionColours.set("Sad", color(38, 108, 237));
      emotionColours.set("Energetic", color(173, 16, 47));
      emotionColours.set("Anxious", color(149, 91, 235));
      emotionColours.set("Neutral", color(130, 139, 143));
      emotionColours.set("Nostalgic", color(140, 98, 140));
      emotionColours.set("Relaxed", color(95, 201, 100));
      emotionColours.set("Tired", color(32, 77, 102));
      if (emotionColours.hasKey(emotion)){
        return emotionColours.get(emotion);
      }
      return color(0,0,0);
    }
    boolean isMouseIn(){
      // checks if the mouse is within the radius of the vinyl
      return (dist(mouseX, mouseY, x, y)<=35);
    }
    // draws a morse code sequence as arcs around the circular groove
    void drawMorseGroove(String morse, float diameter) {
      int units = countMorseUnits(morse);
      if(units == 0){
        return;
      }
      // divides a full rotation into equal angular units
      float unitAngle = TWO_PI / units;
      // tracks the starting angle of next morse marking
      float currentAngle = 0;
      
      for(int i = 0; i<morse.length(); i++){
        if(morse.charAt(i) == '.'){
          arc(0, 0, diameter, diameter, currentAngle, currentAngle + unitAngle);
          currentAngle += 2 * unitAngle;
        } else if(morse.charAt(i) == '-'){
          arc(0, 0, diameter, diameter, currentAngle, currentAngle + 3 * unitAngle);
          currentAngle += 4 * unitAngle;
        } else {
          currentAngle += 2 * unitAngle;
        }
      }
    }
    // displays the observation info and enlarged vinyl
    void displayDetails(){
      fill(255);
      stroke(0);
      strokeWeight(1);
      rect(100, 150, 600, 500);
      fill(0);
      textSize(24);
      text(song, 130, 200);
      textSize(16);
      text(artist, 130, 230);
      text("Observation: "+ instantId, 130, 290);
      text("Date: " + date, 130, 330);
      text("Time: " + time, 130, 360);
      text("Rating: " + rating+ "/10", 130, 410);
      text("Emotion: " + emotionalResponse, 130, 450);
      text("Activity: " + activity, 130, 490);
      // positions, scales and rotates the enlarged vinyl
      pushMatrix();
      translate(530, 430);
      scale(4);
      rotate(angle);
      drawRecord();
      popMatrix();
      fill(100);
      textSize(14);
      text("Click anywhere to close", 130, 620);
    }
    // draws the appearance of the vinyl, independant of its position and rotation
    void drawRecord(){
      fill(80);
      stroke(0);
      strokeWeight(1);
      
      ellipse(0, 0, 70, 70);
      ellipse(0, 0, 55, 55);
      ellipse(0,0, 40, 40);
      ellipse(0, 0, 30, 30);
      fill(labelColour);
      ellipse(0, 0, 25, 25);
      fill(0, 0, 0);
      ellipse(0, 0, 4, 4);
      // draws the song and artist names as morse code on the grooves
      noFill();
      stroke(210);
      strokeWeight(2.5);
      strokeCap(SQUARE);
      drawMorseGroove(songMorse, 55);
      drawMorseGroove(artistMorse, 40);
    }
    // draws the vinyl representing a listening observation
    void draw() {
      // saves the co-ordinate system and rotates around the centre of that vinyl
      pushMatrix();
      translate(x,y);
      rotate(angle);
      
      drawRecord();
      // resets the co-ordinate system
      popMatrix();
      // increases the rotation angle for the next frame
      angle += rotationSpeed;
    }
}
