void MainMenu() {
  //--------------------------|
  image(MainMenu, 0, 0);
  rectMode(CORNERS);
  stroke(255);
  strokeWeight(5);
  noFill();
  rect(1300, 250, 1475, 325);
  //----------------------------------------------------------------------------------------------------------------------
  if (mouseX >= 1300 && mouseX <= 1475 && mouseY >= 250 && mouseY <= 325) { //Button For Options
    fill(150, 100);
    rect(1300, 250, 1475, 325);
    if (mousePressed == true) {
      clear();
      Click.trigger();
      state = 3;
    }
  }
  textSize(32);
  textAlign(LEFT);
  fill(255);
  text("Settings", 1310, 300);
  //----------------------------------------------------------------------------------------------------------------------
  if (BreakStart == false) {
    rectMode(CORNERS);
    stroke(255);
    strokeWeight(5);
    noFill();
    rect(1300, 350, 1475, 425);
    if (mouseX >= 1300 && mouseX <= 1475 && mouseY >= 350 && mouseY <= 425) { //Troll Play Button
      fill(150, 100);
      rect(1300, 350, 1475, 425);
      GlassBreak.pause();
      GlassBreak.rewind();
      if (mousePressed == true) BreakStart = true;
    }
    textAlign(LEFT);
    textSize(25);
    fill(255);
    text("Play Game", 1315, 400);
  }
  if (BreakStart == true) {
    GlassBreak.play();
    imageMode(CENTER);
    if (BreakStart2 == false) {
      image(PressStart[ExplosionFrame], 1400, 390);
      ExplosionFrame++;
    }
    if (ExplosionFrame == 48) {
      ExplosionFrame = 1;
      BreakStart2 = true;
    }
  }

  //----------------------------------------------------------------------------------------------------------------------

  //Setting Ground Level
  GROUND_LEVEL = 683 - PlayerH/2;

  //Left Side Start Game Troll
  imageMode(CORNER );
  image(BigChunk, xLevel0, 205);
  if (PlayerX - PlayerW/2 <= 0) activateGame = true;
  if (activateGame == true) {
    xLevel0+= 10;
    Stone1.play();
    if (PlayerX - PlayerW/2 <= xLevel0 + 1600) PlayerX = xLevel0+1600+PlayerW/2; //Left Side Barrier
  }
  //Hitbox
  if (PlayerX >= width) {
    PlayerY = 100;
    PlayerX = PlayerW/2;
    state = 2;
    Stone1.pause();
    Stone1.rewind();
    BigSize = false;
    lastState = 2;
  }
}
