void Player() {
  //--------------------------| 
  if (pause == false && activateDeath == false) {
    //Controlling The Character
    if (keys[0] && PlayerY == GROUND_LEVEL && keys[3] == false || keys[1] && PlayerY == GROUND_LEVEL && keys[3] == false) { //Footstep Sound Effect
      if (!Footsteps.isPlaying()) {
        Footsteps.rewind();
        Footsteps.play();
      }
    } else {
      Footsteps.pause();
      Footsteps.rewind();
    }
    //--------------------------| 
    if (keys[0]) { //Moving Right
      if (PlayerDir == "left") walkFrameTimer = 0;
      PlayerDir = "right";
      PlayerXvelocity = RUN_SPEED;
      if (PlayerY == GROUND_LEVEL && walkFrameTimer == 0) currentFrame = nextRightPic [currentFrame];
      Standing = false;
    } 
    //--------------------------| 
    else if (keys[1]) { //Moving Left
      if (PlayerDir == "right") walkFrameTimer = 0;
      PlayerDir = "left";
      PlayerXvelocity = -RUN_SPEED;
      if (PlayerY == GROUND_LEVEL && walkFrameTimer == 0) currentFrame = nextLeftPic [currentFrame];
      Standing = false;
    } 
    //--------------------------| 
    else { //If You Don't Move
      PlayerXvelocity = 0;
      Standing = true;
      if (PlayerDir == "left") currentFrame = 3;
      else if (PlayerDir == "right") currentFrame = 1;
    }
    //--------------------------| 
    //Hold each walking pose for three frames
    if (Standing || PlayerY != GROUND_LEVEL || keys[2] || keys[3]) walkFrameTimer = 0;
    else walkFrameTimer = (walkFrameTimer + 1) % 3;
    if (keys[2] && PlayerY == GROUND_LEVEL) { //Jumping
      Jump.trigger(); //Jump Sound Effect
      PlayerYvelocity = JUMP_SPEED;
      if (PlayerDir == "left") currentFrame = 4;
      else if (PlayerDir == "right") currentFrame = 2;
      Standing = false;
    } 
    //--------------------------| 
    else if (keys[3] && PlayerY == GROUND_LEVEL) { //Crouching
      PlayerH = PlayerH/3;
      PlayerXvelocity = 0;
      if (PlayerDir == "left") currentFrame = 6;
      else if (PlayerDir == "right") currentFrame = 5;
    }
    //--------------------------| 
    if (PlayerY != GROUND_LEVEL) { //Correcting Jump Frame
      if (PlayerDir == "left") currentFrame = 4;
      else if (PlayerDir == "right") currentFrame = 2;
    }
  }
  movePlayer();
}

void movePlayer() {
  if (pause == false) {
    //Side Barrier Control
    if (SideBarrier == 1 && PlayerX - PlayerW/2 < 0) PlayerX = PlayerW/2;
    else if (SideBarrier == 2 && PlayerX + PlayerW/2 > width) PlayerX = width-PlayerW/2;

    PlayerX += PlayerXvelocity;
    PlayerYvelocity -= GRAVITY;
    if (activateDeath == false) PlayerY -= PlayerYvelocity;
    else PlayerY+=0;

    if (state == 1 || state == 2 || state >= 5) {
      if (PlayerY > GROUND_LEVEL) {
        PlayerY = GROUND_LEVEL;
        PlayerYvelocity = 0;
      }
    }
  }
  //Debugging - Showing Hitbox
  rectMode(RADIUS);
  strokeWeight(1);
  stroke(255);
  noFill();
  //rect(PlayerX, PlayerY, PlayerW/2, PlayerH/2);
  imageMode(CENTER);

  //This Method Of Resizing Prevents The Image From Becoming Blurry Everytime It Gets Scaled Down and Back Up Again
  if (activateDeath == false) {
    if (BigSize == true) image(images[currentFrame], PlayerX, PlayerY, 72, 108);
    else if (BigSize == false) {
      image(images[currentFrame], PlayerX, PlayerY, 32, 48);
    }
    imageMode(CORNER);
  }
  //Death Animation
  if (activateDeath == true && DeathTime != 60) {
    PlayerXvelocity = 0; //Stops The Actual Character Hitbox From Moving (Preventing Unwanted Level Skips)
    if (Standing == false) {
      if (PlayerDir == "right") DeathRun+=5;
      else if (PlayerDir == "left") DeathRun-=5;
    } else DeathRun = 0;
    GRAVITY = 0;
    DeathTime++; //Timer
    DeathRotation+=5; //Controlling The Angle At Which THe Character Rotates
    if (DeathTime < 10) DeathRotationY-=10; //Little Bump When You Die
    else DeathRotationY+=20; //For Rotating Down And Out Of The Screen
    pushMatrix(); //"Saves The Current Coordinate System To The Stack"
    translate(PlayerX+DeathRun, PlayerY+DeathRotationY);   //Move Coordinate System To Center Of Player
    rotate(DeathRotation);
    image(images[currentFrame], 0, 0, 32, 48);
    popMatrix(); //Makes Sure Everything Else Doesn't Rotate --> "Restores The Prior Coordinate System"
    if (DeathTime == 2 && TrollDeath == false && SmackDeath == false) {
      Lives-=1; //Takes Off A Live
      Death1.trigger(); //Plays Death Sound
    } else if (DeathTime == 2 && TrollDeath == true && SmackDeath == false) {
      Lives-=1; //Takes Off A Live
      Death2.trigger(); //Plays Death Sound
    } else if (DeathTime == 2 && SmackDeath == true) {
      Lives-=1; //Takes Off A Live
      Smack2.trigger(); //Plays Death Sound
    }
  }
  if (DeathTime == 4) SparksAnimation = true;
  if (DeathTime == 60) { //Once Death Animation Is Over
    //Resetting Things
    DefaultDeath.rewind();
    PlayerX = LastSpawnX;
    PlayerY = LastSpawnY;
    DeathTime = 0;
    DeathRotationY = 0;
    GRAVITY = 2;
    DeathRun = 0;
    activateDeath = false;
    Level1Spike = false;
    Level1Spike2 = false;
    ActivateTroll1 = false;
    ConfirmTroll1 = false;
    SpikeRotation1Time = 0;
    SpikeRotation1 = 0;
    SpikeTroll1X = 1100;
    SpikeTroll1Y = 300;
    SpikeTroll2Y = 0;
    BSpikeTroll1Y = 450;
    BSpikeTroll2Y = 550;
    ConfirmTroll1b = false;
    ConfirmTroll1c = false;
    miniJump = false;
    TrollDeath = false;
    SmackDeath = false;
    RotateTroll = false;
    Level2BLockX = 800;
    Level2BLockY = 450;
    ActivateTroll2 = false;
    Level2BlockRotation = 100;
    Level2TrollRotation = 0;
    Level2TrollX = 1600;
    Level2TrollY = 100;
    miniLevel2timer = 0;
    Level2FinalTrollAnimationY = 400;
    Smack.pause();
    Smack.rewind();
    Level2MiniTroll = false;
    Level2MiniTrollY = 500;
    Level2MiniTrollb = false;
    Level2MiniTrollc = false;
    BallX = 1775;
    BallY = 295;
    BallXSpeed = -10;
    BallYSpeed = 0;
    BallTime = 0;
    BallGo = false;
    BallComeBack = false;
    moveDrop = false;
    DropX = width/2;
    DropY = 450;
    Level3Spike = false;
    Level3SpikeX = 1600;
    WHAM = false;
    WHAMtime = 0;
    DropTime = 0;
    BallJump = false;
  }
}
