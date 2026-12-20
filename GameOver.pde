void gameOver() {
  //--------------------------|
  String minutes = nf(dMins, 2);
  String seconds = nf(dSecs, 2);
  //--------------------------|
  //Results
  clear();
  imageMode(CORNER);
  image(GameOver, 0, 0);
  textAlign(CENTER, CENTER);
  fill(255);
  if (Lives == 0) { //If You Died
    textSize(200);
    text("You Died HA", width/2, 300);
    textSize(120);
    fill(255, 150);
    text("You Lasted:" + " " + minutes + ":" + seconds, width/2, 550);
  } 
  //--------------------------|
  else if (Lives > 0) { //If You Survived
    textSize(180);
    text("GGs You Won!", width/2, 200);
    fill(255, 150);
    textSize(90);
    text("Lives Remaining =" + " " + Lives, width/2, 400);
    textSize(120);
    text("Time Wasted:" + " " + minutes + ":" + seconds, width/2, 550);
  }//--------------------------|
  //To Main Menu
  rectMode(CORNERS);
  stroke(255, 144);
  strokeWeight(5);
  noFill();
  rect(550, 675, 1050, 775);
  if (mouseX >= 550 && mouseX <= 1050 && mouseY >= 675 && mouseY <= 775) {
    fill(150, 144);
    rect(550, 675, 1050, 775);
    if (mousePressed == true) {
      clear();
      reset();
      state = 1;
    }
  }
  fill(255, 150);
  textSize(50);
  text("To Main Menu", width/2, 725);
}
