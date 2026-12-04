class Vinyl {
  float x, y; // position x, y of vinyl
  float angle;
  float rotationSpeed;
    Vinyl(float sx, float sy) {
      x = sx;
      y = sy;
      angle = 0;
      rotationSpeed = 0.02;
    }
    
    void draw() {
      pushMatrix();
      translate(x,y);
      rotate(angle);
      fill(80);
      strokeWeight(1);
      
      ellipse(0, 0, 50, 50);
      ellipse(0, 0, 40, 40);
      ellipse(0,0, 30, 30);
      ellipse(0, 0, 20, 20);
      ellipse(0, 0, 10, 10);
      noFill();
      strokeWeight(3);
      arc(0,0,40,40,0,radians(60));
      popMatrix();
      angle += rotationSpeed;
    }
}
