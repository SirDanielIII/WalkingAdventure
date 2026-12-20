void redrawGameField() {
  //Level 0
  if (state == 2) {
    SideBarrier = 1;
    lastState = 2;
    //--------------------------| 
    //Resize Character Hitbox
    PlayerW = 32;
    PlayerH = 48;
    //--------------------------| 
    //Barriers
    GROUND_LEVEL = 800 - PlayerH/2; //Set Ground Level
    if (PlayerX + PlayerW/2 >= 200 && PlayerY >= 0 && PlayerY <= 450) PlayerX = 200-PlayerW/2;
    else if (PlayerX + PlayerW/2 >= xLevel1) PlayerX = xLevel1-PlayerW/2; //Right Side Barrier
    if (ChooseMode == true && pause == false) {
      if (mouseX >= 750 && mouseX <= 1100 && mouseY >= 100 && mouseY <= 350) {
        rectMode(CORNERS);
        noFill();
        stroke(255);
        strokeWeight(5);
        rect(750, 100, 1100, 350);
        if (mousePressed == true) {
          Click.trigger();
          NormalMode = true;
          ChooseMode = false;
        }
      } else if (mouseX >= 1150 && mouseX <= 1500 && mouseY >= 100 && mouseY <= 350) {
        rectMode(CORNERS);
        noFill();
        stroke(255);
        strokeWeight(5);
        rect(1150, 100, 1500, 350);
        if (mousePressed == true) {
          Click.trigger();
          LastChanceMode = true;
          ChooseMode = false;
        }
      }
    }
    //--------------------------| 
    imageMode(CORNER);
    image(Level0, 0, 0);
    //Choosing Gamemode
    if (ChooseMode == false && pause == false) { //Once You Choose A Gamemode The Blocks Fall Down
      if (yLevel1 != 0 && NormalMode == true) { //Normal Mode
        yLevel1+= 2;
        yLevel3+= 2;
        xLevel1+= 3;
        Lives = 20;
      } else if (yLevel1 != 0 && LastChanceMode == true) { //Last Chance Mode
        yLevel1+= 2;
        yLevel2+= 2;
        xLevel1+= 3;
        Lives = 1;
      } 
      if (yLevel1 == 0) { //Stops Chunk Movement
        yLevel1+=0;
        yLevel2+=0;
        xLevel1+=0;
        Smack.play();
      }
    }
    image(Chunks, 350, yLevel1);
    image(Chunks, 750, yLevel2);
    image(Chunks, 1150, yLevel3);
    image(Arrow, 1350, 550); //Arrow
    image(Chunks, xLevel1, 450); //Moves Barrier So You Can Proceed TO The Next Level
    //--------------------------| 
    //Transition To Next Level
    if (PlayerX >= width) {
      PlayerX = PlayerW/2;
      state = 5;
      Smack.pause(); //Reset Sound Effect
      Smack.rewind();
      lastState = 5;
    }
  } 
  //----------------------------------------------------------------------------------------------------------------------
  //LEVEL 1
  else if (state == 5) {
    lastState = 5;
    //Resize Character Hitbox
    PlayerW = 32;
    PlayerH = 48;
    LastSpawnX = 125;
    LastSpawnY = 650;
    imageMode(CORNER);
    //--------------------------| 
    //Spike Trolls
    ////Spike 1
    if (Level1Spike == false) Level1SpikeY = 350; //Make Sure That It Resets
    if (Level1Spike == false && PlayerY < 400 && PlayerX > 1050) Level1Spike = true; //Detection For Coming Up
    if (Level1Spike == true) {
      if (Level1SpikeY != 300) Level1SpikeY-=10; //Moving Spike Up
    }
    //--------------------------| 
    ////Ultimate Troll - Level 1
    if (Level1SpikeY != 300) {
      //Show These Images Until Troll PT1 Is Triggered
      image(Spike1, 1100, Level1SpikeY); //Spike 1
      image(Block, 1100, 350); //Block Underneath Spike
    }
    if (ActivateTroll1 == true && ConfirmTroll1 == false && Level1SpikeY == 300) image(SpikeTroll1, SpikeTroll1X, SpikeTroll1Y); //Shows This Block When Troll PT1 Is Triggered (But Not Confirmed)

    if (PlayerX + PlayerW/2 >= 1050 && PlayerY - PlayerH/2 <= 450) ActivateTroll1 = true; //Area Check 1
    else if (Level1SpikeY == 300 && ActivateTroll1 == true && PlayerY + PlayerH/2 >= 450 && PlayerX - PlayerW/2 >= 925 && PlayerX + PlayerW <= 1050) ConfirmTroll1 = true; //Area Check 2
    //--------------------------| 
    //Level Image
    image(Spike1, Level1SpikeX2, Level1SpikeY2); //Spike 2
    image(Level1, 0, 0);
    SideBarrier = 1;
    ////Troll Block Elements
    image(Block, 950, BSpikeTroll1Y); //Right Block
    image(Block, 800, BSpikeTroll2Y); //Left Block
    image(SpikeTroll2, 0, SpikeTroll2Y); //Final Part Of Troll (Comes Down When Activated);
    //--------------------------| 
    //////Rolling Spike Block
    if (ActivateTroll1 == true && ConfirmTroll1 == true) { //Start Troll Process
      SpikeRotation1Time++;
      SpikeRotation1-=0.30;
      //--------------------------|
      if (activateDeath == false) {
        if (SpikeRotation1Time < 10) { //First Jump
          if (SpikeRotation1Time == 2) Launch.trigger();
          SpikeTroll1X-=8;
          SpikeTroll1Y-=10;
        } else if (SpikeRotation1Time > 10 && SpikeRotation1Time < 40) {
          SpikeTroll1X-=3;
          SpikeTroll1Y+=4;
        } 
        if (SpikeRotation1Time == 40) ConfirmTroll1b = true;
        //--------------------------| 
        if (SpikeRotation1Time > 40 && ConfirmTroll1b == true && PlayerX + PlayerW/2 < 925) {
          if (SpikeRotation1Time == 41) HitBlock.trigger();
          if (SpikeRotation1Time < 50) { //Second Jump
            SpikeTroll1X-=3;
            SpikeTroll1Y-=12;
          } else if (SpikeRotation1Time > 50 && SpikeRotation1Time < 80) {
            SpikeTroll1X-=4;
            SpikeTroll1Y+=7;
          }
          if (SpikeRotation1Time == 80) ConfirmTroll1c = true;
        }
        //--------------------------| 
        if (SpikeRotation1Time > 80 && ConfirmTroll1c == true && PlayerX + PlayerW/2 < 775) {
          if (SpikeRotation1Time == 81) HitBlock.trigger();
          if (SpikeRotation1Time < 90) { //Second Jump
            SpikeTroll1X-=3;
            SpikeTroll1Y-=8;
          } else {
            SpikeTroll1X-=4;
            SpikeTroll1Y+=10;
          }
        }
      }
      //--------------------------| 
      if (activateDeath == true) { //Spike Block When The Player Dies
        if (DeathTime < 10 && miniJump == true) {
          SpikeTroll1X+=5;
          SpikeTroll1Y-=3;
        } else if (miniJump == true) {
          SpikeTroll1X+=2;
          SpikeTroll1Y+=15;
        } else if (miniJump == false) {
          SpikeTroll1X-=1;
          SpikeTroll1Y+=15;
        }
      }
      //--------------------------| 
      if (ConfirmTroll1c == true && SpikeTroll2Y != 300) {
        if (SpikeRotation1Time > 103 && SpikeRotation1Time < 117) SpikeTroll2Y+=25; //Final Thing To Kill You
      }
      if (SpikeRotation1Time > 35 && SpikeTroll1X < 975) BSpikeTroll1Y+=20; //Moves First Block Down
      if (SpikeRotation1Time > 80 && SpikeTroll1X < 825 && SpikeTroll1Y < 475 && activateDeath == false || SpikeRotation1Time > 80 && SpikeTroll1X < 825 && SpikeTroll1Y < 475 && activateDeath == true && SpikeTroll1Y > 600) BSpikeTroll2Y+=20; //Moves Second Block Down
      //--------------------------| 
      //////Rotation + Transformation
      pushMatrix(); //"Saves The Current Coordinate System To The Stack"
      translate(SpikeTroll1X+25, SpikeTroll1Y + 75); //Move Coordinate System To Near Bottom Of Spike
      rotate(SpikeRotation1);
      image(SpikeTroll1, -25, -75);
      popMatrix(); //Makes Sure Everything Else Doesn't Rotate --> "Restores The Prior Coordinate System"
    }
    //--------------------------| 
    ////Spike 2
    if (Level1Spike2 == false) { //Reset
      Level1SpikeY2 = 450;
      Level1SpikeX2 = 1300;
    }
    //--------------------------| 
    if (Level1Spike2 == false && PlayerY <= 400 && PlayerX >= 1275 || Level1Spike2 == false && PlayerX - PlayerW/2 >= 1200 && PlayerY + PlayerH/2 == 450) Level1Spike2 = true; //Area Check For Spike 2
    //--------------------------|
    else if (Level1Spike2 == true) { //Moving The Second Spike On The Right
      if (Level1SpikeY2 != 400) Level1SpikeY2-=25;
      if (PlayerX + PlayerW/2 > Level1SpikeX2 + 65) Level1SpikeX2+=9;
      else if (Level1SpikeX2 >= 1300) {
        if (PlayerX + PlayerW/2 > 1300 && PlayerX + PlayerW/2 < Level1SpikeX2 + 65 && activateDeath == false) Level1SpikeX2-=9;
      }
    }
    //--------------------------| 
    //Spike Collisions
    if (PlayerX - PlayerW/2 >= 675 && PlayerX + PlayerW/2 <= 1275 && PlayerY + PlayerH/2 >= 800) {
      activateDeath = true; //Bottom Spikes
      TrollDeath = false;
    } else if (ConfirmTroll1 == false && PlayerX - PlayerW/2 >= 1050 && PlayerX + PlayerW/2 <= 1200 && PlayerY + PlayerH/2 >= 300 && PlayerY + PlayerH/2 <= 350) activateDeath = true; //First Top Spike
    else if (PlayerX + PlayerW/2 >= Level1SpikeX2 && PlayerX - PlayerW/2 <= Level1SpikeX2+50 && PlayerY + PlayerH/2 >= 400 && PlayerY + PlayerH/2 <= 450) activateDeath = true; //Second Top Right Spike
    else if (ConfirmTroll1 == true && PlayerX + PlayerW/2 >= SpikeTroll1X-25 && PlayerX + PlayerW/2 <= SpikeTroll1X + 75 && PlayerY + PlayerH/2 >= SpikeTroll1Y-25 && PlayerY - PlayerH/2 <= SpikeTroll1Y + 125) {
      activateDeath = true; //Moving Spike Block
      miniJump = true;
      TrollDeath = true;
    }
    //--------------------------|
    //Hitboxes
    ////Falling and Dying
    if (PlayerX - PlayerW/2 > 700 && PlayerX + PlayerW/2 < 800) FlatGround = 850;
    else if (PlayerX - PlayerW/2 > 850 && PlayerX + PlayerW/2 < 950) FlatGround = 850;
    else if (PlayerX + PlayerW/2 >= 950 && PlayerX - PlayerW/2 <= 1000 && PlayerY + PlayerH/2 >= 500) FlatGround = 850;
    else if (PlayerX - PlayerW/2 > 990 && PlayerX + PlayerW/2 < 1110) FlatGround = 850;
    else if (ActivateTroll1 == false && PlayerX - PlayerW/2 > 1140 && PlayerX + PlayerW/2 < 1260) FlatGround = 850;
    else if (ActivateTroll1 == true && PlayerX - PlayerW/2 > 1000 && PlayerX + PlayerW/2 < 1250) FlatGround = 850;
    //Ground + Boxes
    else if (PlayerX - PlayerW/2 <= 700 && PlayerY + PlayerH/2 <= 350) PlayerX = 700+PlayerW/2; //Ceiling Left Wall
    else if (PlayerX - PlayerW/2 >= -25 && PlayerX + PlayerW/2 <= 700 && PlayerY - PlayerH/2 <= SpikeTroll2Y+350) {
      if (ConfirmTroll1c == true && SpikeTroll2Y >= 250) {
        activateDeath = true; //Smacks You When It Comes Down
        SmackDeath = true;
      } else PlayerY = SpikeTroll2Y+350+PlayerH/2; //Roof
    } else if (PlayerX - PlayerW/2 >= 0 && PlayerX + PlayerW/2 <= 700) FlatGround = 650; //First Part Ground Level
    else if (PlayerX - PlayerW/2 <= 700 && PlayerY - PlayerH/2 >= 650) PlayerX = 700+PlayerW/2; //Left Trap Wall
    else if (PlayerX + PlayerW/2 >= 1250 && PlayerY - PlayerH/2 > 450) PlayerX = 1250-PlayerW/2; //Right Trap Wall
    else if (PlayerX - PlayerW/2 == 799 && PlayerY - PlayerH/2 > 550 && PlayerY + PlayerH/2 < 600) PlayerX = 800-PlayerW/2; //Left Trap Wall
    else if (PlayerX + PlayerW/2 > 800 && PlayerX - PlayerW/2 < 850 && PlayerY + PlayerH/2 > 0 && PlayerY + PlayerH/2 <= 560) FlatGround = BSpikeTroll2Y; //First Block Top
    else if (PlayerX + PlayerW/2 >= 800 && PlayerX + PlayerW/2 <= 825 && PlayerY - PlayerH/2 > 550 && PlayerY + PlayerH/2 < 650) PlayerX = 800-PlayerW/2; //First Block Left
    else if (PlayerX - PlayerW/2 >= 825 && PlayerX - PlayerW/2 <= 850 && PlayerY - PlayerH/2 > 550 && PlayerY + PlayerH/2 < 650) PlayerX = 850+PlayerW/2; //First Block Right
    else if (PlayerX + PlayerW/2 > 950 && PlayerX - PlayerW/2 < 1000 && PlayerY + PlayerH/2 > 0) FlatGround = BSpikeTroll1Y; //Second Block Top
    else if (PlayerX + PlayerW/2 >= 950 && PlayerX + PlayerW/2 <= 975 && PlayerY - PlayerH/2 > 450 && PlayerY + PlayerH/2 < 500) PlayerX = 800-PlayerW/2; //Second Block Left
    else if (PlayerX + PlayerW/2 > 1100 && PlayerX - PlayerW/2 < 1150 && PlayerY - PlayerH/2 > 0 && PlayerY + PlayerH/2 <= 450) FlatGround = 300; //Second Block Top
    else if (PlayerX + PlayerW/2 >= 1100 && PlayerX + PlayerW/2 <= 1125 && PlayerY - PlayerH/2 > 350 && PlayerY + PlayerH/2 < 400) PlayerX = 800-PlayerW/2; //Third Block Left
    else if (PlayerX + PlayerW/2 >= 1125 && PlayerX + PlayerW/2 <= 1150 && PlayerY - PlayerH/2 > 350 && PlayerY + PlayerH/2 < 400) PlayerX = 850+PlayerW/2; //Third Block Right
    else if (PlayerX + PlayerW/2 >= 1250 && PlayerY - PlayerH/2 > 0 && PlayerY - PlayerH/2 <= 450) FlatGround = 450; //Top Right Ground
    GROUND_LEVEL = FlatGround - PlayerH/2; //Constantly Changing Ground Level
    //--------------------------| 
    //Level Transition
    if (PlayerX >= width) {
      PlayerX = PlayerW/2;
      state = 6;
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  //LEVEL 2
  else if (state == 6) {
    lastState = 6;
    imageMode(CORNER);
    image(SpikeTroll1, 1200, 800); //Fill In For Level Picture (Lets Falling Animation Of Spike Later Go In Front Of This)
    //Resize Character Hitbox
    PlayerW = 32;
    PlayerH = 48;
    LastSpawnX = 125;
    LastSpawnY = 400;
    //--------------------------| 
    //Hitboxes
    if (RotateTroll == false && Level2BlockRotation == 0) {
      ////Falling and Dying
      if (PlayerX - PlayerW/2 > 350 && PlayerX + PlayerW/2 < 600) FlatGround = 850; //Before First Block
      else if (PlayerX - PlayerW/2 > 650 && PlayerX + PlayerW/2 < 800) FlatGround = 850; //After First Block
      else if (PlayerX - PlayerW/2 > 850 && PlayerX + PlayerW/2 < 1250) FlatGround = 850; //After Second Block
      //--------------------------| 
      if (PlayerX + PlayerW/2 >= 600 && PlayerX - PlayerW/2 <= 650 && PlayerY + PlayerH/2 > 0 && PlayerY + PlayerH/2 <= 450) {
        Level2MiniTrollb = true;
        FlatGround = 450; //First Block Top
      } else if (PlayerX + PlayerW/2 >= 600 && PlayerX + PlayerW/2 <= 625 && PlayerY + PlayerH/2 > 450 && PlayerY + PlayerH/2 < 525) PlayerX = 600-PlayerW/2; //First Block Left
      else if (PlayerX - PlayerW/2 >= 625 && PlayerX - PlayerW/2 <= 650 && PlayerY + PlayerH/2 > 450 && PlayerY + PlayerH/2 < 525) PlayerX = 650+PlayerW/2; //First Block Right
    }
    if (PlayerX - PlayerW/2 <= 350 && PlayerY - PlayerH/2 > 450) PlayerX = 350+PlayerW/2; //Left Trap Wall
    else if (PlayerX + PlayerW/2 >= 1250 && PlayerY - PlayerH/2 > 450) PlayerX = 1250-PlayerW/2; //Right Trap Wall
    if (PlayerY - PlayerH/2 < 100) PlayerY = 100 + PlayerH/2; //Roof Barrier
    //--------------------------| 
    //////Falling After The Thing Starts Rotating
    if (Level2BlockRotation != 0) {
      if (PlayerX - PlayerW/2 > 350 && PlayerX + PlayerW/2 < 800) FlatGround = 850; //Before Second Block
    }
    //--------------------------| 
    ////Second Block Hitbox
    if (PlayerX + PlayerW/2 >= 800 && PlayerX - PlayerW/2 <= 850 && PlayerY + PlayerH/2 > 0 && PlayerY + PlayerH/2 <= 450) FlatGround = 450; //Second Block Top
    else if (PlayerX + PlayerW/2 >= 800 && PlayerX + PlayerW/2 <= 825 && PlayerY + PlayerH/2 > 450 && PlayerY + PlayerH/2 < 525) PlayerX = 800-PlayerW/2; //Second Block Left
    else if (PlayerX - PlayerW/2 >= 825 && PlayerX - PlayerW/2 <= 850 && PlayerY + PlayerH/2 > 450 && PlayerY + PlayerH/2 < 525) PlayerX = 825+PlayerW/2; //Second Block Right
    //--------------------------| 
    //Ground + Boxes
    if (PlayerX + PlayerW/2 <= 300 && PlayerY + PlayerH/2 <= 450) FlatGround = 450; //Left Platform
    if (Level2TrollRotation > -1.57) {
      if (PlayerX + PlayerW/2 >= 1250 && PlayerY + PlayerH/2 <= 450) FlatGround = 450; //Right Platform
    }
    GROUND_LEVEL = FlatGround - PlayerH/2; //Constantly Changing Ground Level
    //--------------------------|
    //Activating Troll 1
    if (PlayerX + PlayerW/2 >= 800 && PlayerX - PlayerW/2 <= 850 && PlayerY + PlayerH/2 >= 450 && PlayerY + PlayerH/2 <= 500) RotateTroll = true;
    else RotateTroll = false;
    //--------------------------| 
    //Rotating Block
    //////Rotation + Transformation
    pushMatrix(); //"Saves The Current Coordinate System To The Stack"
    translate(825, 475); //Move Coordinate System To Near Bottom Of Spike
    //--------------------------|
    if (RotateTroll == true) {
      if (Level2BlockRotation < -3.15) Level2BlockRotation = -3.15;
      else if (Level2BlockRotation > -3.15) Level2BlockRotation-=0.1;
    }
    //--------------------------| 
    if (RotateTroll == false) {
      if (Level2BlockRotation >= 0) Level2BlockRotation = 0;
      else if (Level2BlockRotation < 0) Level2BlockRotation+=0.05;
    }
    //--------------------------| 
    rotate(Level2BlockRotation);
    imageMode(CENTER);
    image(Block, -200, 0);
    float MovingBlockX = screenX(-175, 0); //Used To Track The Actual X Coordinates Of The Block (Top Right)
    float MovingBlockY = screenY(0, -25); //Used To Track The Actual Y Coordinates Of The Block
    popMatrix(); //Makes Sure Everything Else Doesn't Rotate --> "Restores The Prior Coordinate System"
    //--------------------------|
    //Jumping On Troll Block
    if (Level2BlockRotation < -0.5) {
      if (PlayerX + PlayerW > MovingBlockX-25 && PlayerX + PlayerW < MovingBlockX + 50 && PlayerY + PlayerH >= MovingBlockY+50 && PlayerY + PlayerH <= MovingBlockY+100) {
        FlatGround = 525;
      } else FlatGround = 850;
    }
    //line(MovingBlockX-25, MovingBlockY+50, MovingBlockX + 50, MovingBlockY+50); //Reference Line For Jumping
    //--------------------------| 
    //Activating Troll 2
    imageMode(CORNER);
    if (PlayerX + PlayerW/2 >= 1350) {
      ActivateTroll2 = true;
    }
    if (ActivateTroll2 == true) {
      if (Level2TrollX > 1500) Level2TrollX-=5;
      else if (miniLevel2timer < 45) miniLevel2timer++;
      else if (miniLevel2timer == 45) miniLevel2timer+=0;
    }
    //--------------------------|
    //Rotating Block - Troll 2
    //////Rotation + Transformation
    if (Level2TrollX == 1500 && miniLevel2timer >= 45 && activateDeath == false) {
      if (Level2TrollRotation >= -1.05) Level2TrollRotation-=0.1;
      else if (Level2TrollRotation > -1.55 && Level2TrollRotation < -1.05) Level2TrollRotation-=0.25;
      else if (Level2TrollRotation <= -1.55) Level2TrollRotation = -1.57;
    }
    pushMatrix(); //"Saves The Current Coordinate System To The Stack"
    translate(Level2TrollX+50, Level2TrollY+350); //Move Coordinate System To Near Bottom Of Spike
    rotate(Level2TrollRotation);
    imageMode(CORNER);
    if (Level2TrollRotation > -1.57 || activateDeath == true && TrollDeath == true) image(SpikeTroll3, -50, -350);
    float MovingSpikeXright = screenX(0, 0); //Used To Track The Actual X Coordinates Of The Block (Bottom Right)
    float MovingSpikeYright = screenY(50, 0); //Used To Track The Actual Y Coordinates Of The Block (Top Right
    float MovingSpikeXleft = screenX(0, -350); //Used To Track The Actual X Coordinates Of The Block (Bottom Left)
    float MovingSpikeYleft = screenY(50, -350); //Used To Track The Actual Y Coordinates Of The Block (Top Left)
    popMatrix(); //Makes Sure Everything Else Doesn't Rotate --> "Restores The Prior Coordinate System"
    //--------------------------| 
    //Spike Collisions
    if (PlayerX - PlayerW/2 >= 350 && PlayerX + PlayerW/2 <= 1250 && PlayerY + PlayerH/2 >= 800) activateDeath = true; //Bottom Spikes
    ////Troll 2
    else if (Level2TrollRotation == 0 && PlayerX + PlayerW/2 >= Level2TrollX && PlayerY - PlayerH/2 > Level2TrollY) { //Part 1 (Appearing)
      TrollDeath = true;
      activateDeath = true;
    } else if (Level2TrollRotation <= 0 && PlayerX + PlayerW/2 >= MovingSpikeXleft && PlayerY - PlayerH/2 < MovingSpikeYleft && PlayerX + PlayerW/2 <= MovingSpikeXright && PlayerY - PlayerH/2 > MovingSpikeYright) { //Part 2 (Rotation)
      TrollDeath = true;
      activateDeath = true;
    }
    //Ground Level After The Second Troll Happens
    if (Level2TrollRotation == -1.57) {
      Smack.play();
      if (PlayerX + PlayerW/2 >= 1250 && PlayerX + PlayerW/2 <= 1550 && PlayerY + PlayerH/2 <= 400) FlatGround = 400;
      ////Side Barriers
      else if (PlayerX + PlayerW/2 >= 1250 && PlayerX + PlayerW/2 <= 1225 && PlayerY + PlayerH/2 > 400 && PlayerY + PlayerH/2 < 475) PlayerX = 1250-PlayerW/2;
      else if (PlayerX - PlayerW/2 >= 1525 && PlayerX - PlayerW/2 <= 1550 && PlayerY + PlayerH/2 > 400 && PlayerY + PlayerH/2 < 475) PlayerX = 1550+PlayerW/2;
      else if (PlayerX - PlayerW/2 > 1550 && PlayerY + PlayerH/2 > 0) FlatGround = 450;
      //Image Animation
      Level2FinalTrollAnimationY+=20;
      imageMode(CORNER);
      image(SpikeTroll3c, 1250, 400);
      image(SpikeTroll3b, 1200, Level2FinalTrollAnimationY);
    }
    //--------------------------|
    //Mini Troll
    if (Level2MiniTrollb == true && PlayerX - PlayerW/2 > 150 && PlayerX - PlayerW/2 < 350) Level2MiniTrollc = true;
    if (PlayerY - PlayerH/2 < 150 && PlayerX - PlayerW/2 > 150 && PlayerX + PlayerW/2 < 350 || Level2MiniTrollb == true && Level2MiniTrollc == true) Level2MiniTroll = true;
    if (Level2MiniTroll == true) {
      if (Level2MiniTrollY > 400) Level2MiniTrollY-=10;
      imageMode(CORNER);
      image(MiniTroll, 0, Level2MiniTrollY);
      if (PlayerX + PlayerW/2 < 350 && PlayerY + PlayerH/2 >= 400) {
        TrollDeath = true;
        activateDeath = true;
      }
    }
    //--------------------------|
    //Level Image
    image(Level2, 0, 0);
    SideBarrier = 1;
    //--------------------------| 
    //Level Transition
    if (PlayerX >= width) {
      state = 7;
      PlayerX = PlayerW/2;
      FlatGround = 450;
      Smack.pause();
      Smack.rewind();
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  //LEVEL 3
  else if (state == 7) {
    lastState = 7;
    //Resize Character Hitbox
    PlayerW = 32;
    PlayerH = 48;
    LastSpawnX = 125;
    LastSpawnY = 400;
    //--------------------------|
    //Ground Level
    if (moveDrop == true) {
      if (PlayerX - PlayerW/2 > 0 && PlayerX + PlayerW/2 < 1600 && PlayerY + PlayerH/2 > 0) FlatGround = 450;
    }
    GROUND_LEVEL = FlatGround - PlayerH/2; //Constantly Changing Ground Level
    //--------------------------|
    //Controlling The Ball
    boolean hazardsMoving = pause == false && activateDeath == false;
    if (BallGo == false && BallComeBack == false && WHAM == false) BallXSpeed = 0;
    if (PlayerX + PlayerW/2 > 600 && BallX > PlayerX + PlayerW/2 && pause == false && WHAM == false && BallComeBack == false) BallGo = true; //Move Ball When Player Reaches A Certain Point
    if (BallGo == true && BallX-175 > 300 && WHAM == false) BallXSpeed = -10;

    if (hazardsMoving && BallX-190 < 500 && BallGo == true && WHAM == false) { //Slowing Down The Ball
      if (BallXSpeed < 0) BallXSpeed+=0.1;
      else if (BallXSpeed == 0) BallXSpeed = 0;
    }
    if (hazardsMoving) BallX+= BallXSpeed;
    if (BallX < 0) BallX = 0; //A step can skip past the turnaround point
    //--------------------------|
    //Ball Collisions
    ////Making The Ball Jump
    if (hazardsMoving && BallX <= DropX + 50 && BallTime < 30) {
      BallTime++;
      if (BallTime == 1) {
        Smack.play();
        BallJump = true;
        SparksAnimation = true;
        SparkX = DropX;
        SparkY = 450;
      } else if (BallTime < 10) BallY-=4;
      else if (BallTime > 20 && BallTime < 29) BallY+=4; //Eight steps down to match the eight up
      else if (BallTime == 30) BallJump = false;
    }
    //Use the same center as the ball sprite on both passes
    boolean touchingBall = hazardsMoving && dist(PlayerX, PlayerY, BallX, BallY-20) < 190;
    if (touchingBall && BallGo == true && !(keys[3] && BallJump)) {
      TrollDeath = true;
      activateDeath = true;
    }
    //--------------------------|
    //Moving The Drop/Hit Area
    if (DropX != 1400) moveDrop = true;
    if (moveDrop == true) {
      if (PlayerX + PlayerW/2 >= DropX - 75) DropX += 10;
      if (PlayerX + PlayerW/2 > DropX - 75) DropX = PlayerX + PlayerW/2 + 75;
    }
    if (DropX >= 1400) {
      DropX = 1400;
      moveDrop = false;
    }
    //--------------------------|
    //Setting The Ground For The Drop Spot
    if (moveDrop == false) {
      if (DropTime < 30) {
        if (PlayerX + PlayerW/2 > 1400 && PlayerX + PlayerW/2 < 1500 && PlayerY + PlayerH/2 >= 450) FlatGround = 483; //Ground For Drop Part
      }
      if (hazardsMoving && DropTime >= 30) { //DROP IT (Literally)
        if (DropTime == 30) Launch.trigger();
        DropY+=50;
        if (PlayerX + PlayerW/2 > 1400 && PlayerX + PlayerW/2 < 1500 && PlayerY + PlayerH/2 > 0) FlatGround = DropY+33;
        if (PlayerY > height + PlayerH/2) {
          TrollDeath = true;
          activateDeath = true;
        }
      }
      if (PlayerX - PlayerW/2 <= 1400 && PlayerX - PlayerW/2 >= 1375 && PlayerY + PlayerH/2 > 450) PlayerX = 1400 + PlayerW/2; //Left Barrier
      if (PlayerX + PlayerW/2 >= 1500 && PlayerX + PlayerW/2 <= 1525 && PlayerY + PlayerH/2 > 450) PlayerX = 1495 - PlayerW/2; //Right Barrier
      if (PlayerX - PlayerW/2 > 0 && PlayerX - PlayerW/2 < 1400 && PlayerY + PlayerH/2 <= 450 || PlayerX + PlayerW/2 > 1500 && PlayerY + PlayerH/2 <= 450) FlatGround = 450;
    }
    imageMode(CORNER);
    //--------------------------|
    //Solving Troll Part
    //Keep the early turnaround, but always come back at the left edge
    if (hazardsMoving && BallGo && (BallX == 0 ||
      (BallX < 450 && PlayerX - PlayerW/2 >= BallX && PlayerX - PlayerW/2 <= BallX + 360 && PlayerDir == "right"))) {
      BallGo = false;
      BallComeBack = true;
    }
    if (BallComeBack == true && WHAM == false) {
      BallXSpeed = 10; //Get The Ball To Come Back
    }
    if (BallX + 90 > 1575 && BallComeBack == true) WHAM = true;
    if (hazardsMoving && WHAM == true) {
      BallGo = false;
      BallComeBack = false;
      WHAMtime++;
      if (WHAMtime == 1) Bowling.trigger();
      if (WHAMtime < 20) {
        BallXSpeed = -15;
        Level3SpikeX+=10;
        if (touchingBall && keys[3] == false) {
          activateDeath = true;
          TrollDeath = true;
        }
      }
      if (WHAMtime >= 20 && WHAMtime < 30) BallXSpeed = -7;
      if (WHAMtime >= 31) {
        BallXSpeed = 0;
        DropTime++;
      }
    }
    //--------------------------|
    //Troll Part 2
    if (PlayerX + PlayerW/2 > 1450) Level3Spike = true;
    if (hazardsMoving && Level3Spike == true && WHAM == false) {
      if (Level3SpikeX != 1525) Level3SpikeX -= 5;
      else if (Level3SpikeX == 1525) Level3SpikeX += 0;
    }
    if (hazardsMoving && Level3Spike && Level3SpikeX < width &&
      PlayerX + PlayerW/2 >= Level3SpikeX && PlayerX - PlayerW/2 < Level3SpikeX + SpikeTroll3.width &&
      PlayerY + PlayerH/2 > 100 && PlayerY - PlayerH/2 < 100 + SpikeTroll3.height) {
      TrollDeath = true;
      activateDeath = true;
    }
    //--------------------------|
    //Showing The Ball
    imageMode(CORNER);
    image(SpikeTroll3, Level3SpikeX, 100); //End Troll (Part Of It)
    imageMode(CENTER);
    image(Ball, BallX, BallY-20);
    imageMode(CORNER); //Just To Reset It (You Never Know)
    //--------------------------|
    //Level Image
    image(Level3Troll, 1400, DropY); //Patch For Drop
    image(Level3, 0, 0);
    image(PlayerHide, DropX, DropY); //Showing The Drop
    SideBarrier = 1;
    //--------------------------|
    ////Troll Part 2 Collisions
    if (touchingBall && (WHAM || BallComeBack) && keys[3] == false && dist(PlayerX + PlayerW/2, 450, DropX, 450) > 80) {
      TrollDeath = true;
      activateDeath = true;
    }
    if (BallXSpeed != 0) {
      if (!BallMoving.isPlaying()) {
        BallMoving.rewind();
        BallMoving.play();
      }
    }
    if (BallXSpeed == 0 || BallX-190 < 100 && BallGo == true && WHAM == false || WHAMtime >= 31) BallMoving.pause();
    if (activateDeath == true) BallXSpeed = 0; //Stops Ball From Moving When You Die
    //Level Transition
    if (PlayerX >= width) {
      state = 4;
      PlayerX = PlayerW/2;
      FlatGround = 450;
      Smack.pause();
      Smack.rewind();
    }
  }
  //----------------------------------------------------------------------------------------------------------------------
  displayLives();
  displayTimer();

  //Sparks Animation
  if (activateDeath == true) {
    SparkX = PlayerX;
    SparkY = PlayerY;
  }

  if (SparksAnimation == true) {
    imageMode(CENTER);
    image(Sparks[SparksFrame], SparkX, SparkY);
    SparksFrame++;
  }
  if (SparksFrame == 9) {
    SparksFrame = 1;
    SparksAnimation = false;
  }
}

//-----------------------------------------------------------------------------------------------------------------------------
