void Settings() {
  clear();
  imageMode(CORNER);
  if (WASD == true) image(SettingsA, 0, 0);
  else image(SettingsB, 0, 0);
  //Setup
  textSize(125);
  textAlign(CENTER, CENTER);

  //----------------------------------------------------------------------------------------------------------------------

  //Subtext Setup-Up
  textSize(50);
  noStroke();
  rectMode(CORNERS);

  //----------------------------------------------------------------------------------------------------------------------

  //Back Button
  noFill();
  stroke(255);
  rect(20, 20, 75, 75);
  fill(255);
  textSize(45);
  text("<-", 50, 50);
  noFill();
  if (mouseX >= 20 && mouseX <= 95 && mouseY <= 75 && mouseY >= 20) {
    stroke(100, 255, 255);
    if (mousePressed == true) {
      Click.trigger();
      if (pause == false) {
        state = 1;
      } else if (pause == true) state = lastState;
    }
    text("<-", 50, 50);
    rect(20, 20, 75, 75);
    noStroke();
  }

  //----------------------------------------------------------------------------------------------------------------------
  selection(); //For Music Options
  //----------------------------------------------------------------------------------------------------------------------

  fill(255);
  textSize(60);
  text("Extra Options", 730, 267);
  textSize(55);
  text("_____________", 730, 280);

  //----------------------------------------------------------------------------------------------------------------------

  //Option For Keyboard Movement (On By Default)
  textSize(35);
  text("WASD Controls", 830, 357);
  stroke(255);
  noFill();
  rect(750, 320, 800, 370);
  if (mouseX >= 750 && mouseX <= 800 && mouseY >= 320 && mouseY <= 370) {
    stroke(0, 255, 100);
    rect(750, 320, 800, 370);
    noStroke();
    if (mousePressed == true) {
      WASD = true;
      ArrowKeys = false;
    }
  }
  if (WASD == true) {
    fill(255, 100);
    stroke(0, 255, 100);
    rect(750, 320, 800, 370);
  }
  //----------------------------------------------------------------------------------------------------------------------

  //Option For Arrow Key Movement
  fill(255);
  textSize(35);
  text("Arrow Key Controls", 830, 457);
  stroke(255);
  noFill();
  rect(750, 420, 800, 470);
  if (mouseX >= 750 && mouseX <= 800 && mouseY >= 420 && mouseY <= 470) {
    stroke(0, 255, 100);
    rect(750, 420, 800, 470);
    noStroke();
    if (mousePressed == true) {
      WASD = false;
      ArrowKeys = true;
    }
  }
  if (ArrowKeys == true) {
    fill(255, 100);
    stroke(0, 255, 100);
    rect(750, 420, 800, 470);
    noStroke();
  }
  //----------------------------------------------------------------------------------------------------------------------

  //Credits
  textAlign(RIGHT);
  textSize(20);
  fill(255, 50);
  text("ICS2O1-01", 1580, 820);
  text("Programmed By Daniel Zhuo", 1580, 850);
  text("VERSION 1.01 FULL RELEASE", 1580, 880);
}
