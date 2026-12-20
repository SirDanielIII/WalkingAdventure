void pause() {
  if (keys[4]) pause = true; //Activates Pause Menu
  //----------------------------------------------------------------------------------------------------------------------
  if (pause == true) {
    rectMode(CORNERS);
    colorMode(RGB);
    noStroke();
    textAlign(CENTER, CENTER);
    //Outer Rectangle
    fill(0, 150);
    rect(0, 0, width, height);
    //Inner Rectangle
    stroke(255);
    strokeWeight(2);
    fill(0, 90);
    rect(550, 250, 1050, 675);
    fill(255);
    textSize(70);
    text("Paused", width/2, 310);
    //----------------------------------------------------------------------------------------------------------------------
    //Pause Menu Options  
    ////Return To Game
    fill(0, 110);  
    stroke(255);
    if (mouseX >= 625 && mouseX <= 975 && mouseY >= 370 && mouseY <=430) {
      fill(50, 110);
      if (mousePressed == true) {
        state = lastState;
        pause = false;
        Click.trigger();
      }
    }
    rect(625, 370, 975, 430);
    textSize(30);
    fill(255);
    text("Return To Game", width/2, 400);
    //----------------------------------------------------------------------------------------------------------------------
    //Settings
    fill(0, 110);
    stroke(255);
    if (mouseX >= 625 && mouseX <= 975 && mouseY >= 470 && mouseY <=530) {
      fill(50, 110);
      if (mousePressed == true) {
        state = 3;
        Click.trigger();
      }
    }
    rect(625, 470, 975, 530);
    textSize(30);
    fill(255);
    text("Settings", width/2, 500);
    //----------------------------------------------------------------------------------------------------------------------
    //Quit Game
    fill(0, 110);
    stroke(255);
    if (mouseX >= 625 && mouseX <= 975 && mouseY >= 570 && mouseY <=630) {
      fill(50, 110);
      if (mousePressed == true) {
        Click.trigger();
        clear();
        reset();
        state = 1;
      }
    }
    rect(625, 570, 975, 630);
    textSize(30);
    fill(255);
    text("Quit Game", width/2, 600);
  }
}
//----------------------------------------------------------------------------------------------------------------------
void reset() { //Function Used To Reset Everything
  //Reset Timers
  timerRunning = false;
  accumTime = accumTime + millis() - startTime;
  accumTime= 0;
  displayTime = 0;
  //Resetting Things
  lastState = 1;
  pause = false;
  BigSize = true;
  Lives = 20;
  Stone1.pause();
  Stone1.rewind();
  ChooseMode = true;
  NormalMode = false;
  LastChanceMode = false;
  SideBarrier = 0;
  yLevel1 = -250;
  yLevel2 = -250;
  yLevel3 = -250;
  xLevel0 = -1600;
  xLevel1 = 1250;
  activateGame = false;
  ExplosionFrame = 1;
  BreakStart = false;
  BreakStart2 = false;
  SparksAnimation = false;
  GlassBreak.pause();
  GlassBreak.rewind();
  Smack.pause();
  Smack.rewind();
  Level1Spike = false;
  Level1SpikeY = 350;
  Level1Spike2 = false;
  Level1SpikeY2 = 450;
  Level1SpikeX2 = 1300;
  Level1Spike2 = false;
  activateDeath = false;
  DeathTime = 0;
  GRAVITY = 2;
  ActivateTroll1 = false;
  ConfirmTroll1 = false;
  SpikeTroll1X = 1100;
  SpikeTroll1Y = 300;
  SpikeTroll2Y = 0;
  BSpikeTroll1Y = 450;
  BSpikeTroll2Y = 550;
  SpikeRotation1Time = 0;
  ConfirmTroll1b = false;
  ConfirmTroll1c = false;
  miniJump = false;
  SmackDeath = false;
  TrollDeath = false;
  RotateTroll = false;
  Level2BLockX = 800;
  Level2BLockY = 450;
  ActivateTroll2 = false;
  Level2TrollRotation = 0;
  Level2TrollX = 1600;
  Level2TrollY = 100;
  miniLevel2timer = 0;
  Level2FinalTrollAnimationY = 400;
  Level2MiniTroll = false;
  Level2MiniTrollY = 500;
  Level2MiniTrollb = false;
  Level2MiniTrollc = false;
  BallX = 1775;
  BallY = 295;
  BallXSpeed = -10;
  BallYSpeed = 0;
  BallGo = false;
  BallComeBack = false;
  BallTime = 0;
  moveDrop = false;
  DropX = width/2;
  DropY = 450;
  Level3Spike = false;
  Level3SpikeX = 1600;
  WHAM = false;
  WHAMtime = 0;
  DropTime = 0;
  BallJump = false;
  //Reset Character
  PlayerX = 1120;
  PlayerY = 300;
  PlayerW = 72;
  PlayerH = 108;
  BigSize = true;
  DeathRotation = 0;
  DeathRun = 0;
  PlayerDir = "right";
}
