////////////////////////////////////////////////////////////////////////////////////////////////
////Programmer: Daniel Zhuo (A.K.A. Sir Daniel III)                                          ////
/////Game Title: Walking Adventure                                                            ////
//////Description: This is a game heavily based on the original game, Trap Adventure 2.        ////
///////It is a simple looking 2D platformer with the world's best music. The sole purpose of    ////
////////the game is to kill the player's brain cells and make them rage because of all the       ////
/////////bullsh*t that happens in the game. It also features rotating collisions. :D               ////
///////////////////////////////////////////////////////////////////////////////////////////////////////

//-----------------------------------------------------------------------------------------------------------------------------
//Audio Setup
import ddf.minim.*;
import ddf.minim.analysis.*;
import ddf.minim.effects.*;
import ddf.minim.signals.*;
import ddf.minim.spi.*;
import ddf.minim.ugens.*;
Minim minim;
//--------------------------|
//Music
////Sound Effects
AudioSample Jump;
AudioPlayer Footsteps;
AudioSample Click;
AudioPlayer Stone1;
AudioPlayer Smack;
AudioPlayer GlassBreak;
AudioSample Death1;
AudioSample Death2;
AudioSample Launch;
AudioSample HitBlock;
AudioSample Smack2;
AudioSample Bowling;
AudioPlayer BallMoving;
////Songs
AudioPlayer Avengers;
AudioPlayer DefaultDeath;
AudioPlayer AllStar;
AudioPlayer BitchLasanga;
AudioPlayer MineAllDay;

////Soundtrack Choices
int CurrentSong = 1;
//--------------------------|
//Screen States
int state = 1;
int lastState;
//--------------------------|
////Game Timer;
int accumTime; //Total Time Accumulated In Previous Intervals
int startTime; //Time When This Interval Started
boolean timerRunning = false;
int displayTime; //Value To Display On The Clock Face
int dMins, dSecs;
//--------------------------|
//Custom Font
PFont Minecraft;
//--------------------------|
//Images
////Menu Backgrounds
PImage MainMenu;
PImage ChooseGamemode;
PImage SettingsA;
PImage SettingsB;
PImage GameOver;
////Levels
PImage Level0;
PImage Level1;
PImage Level2;
PImage Level3;
////Other
PImage LifeImages;
PImage Arrow;
PImage Chunks;
PImage BigChunk;
PImage Spike1;
PImage Block;
PImage SpikeTroll1;
PImage SpikeTroll2;
PImage SpikeTroll3;
PImage SpikeTroll3b;
PImage SpikeTroll3c;
PImage MiniTroll;
PImage Ball;
PImage PlayerHide;
PImage Level3Troll;
//--------------------------|
////Sprites
//////Start Menu Explosion
PImage[] PressStart = new PImage [48];
int ExplosionFrame = 1;
////Sparks
PImage[] Sparks = new PImage [9];
int SparksFrame = 1;
//--------------------------|
//Player
boolean BigSize = true; //For Controlling The Size Of The Character
int GROUND_LEVEL;
int RUN_SPEED = 10;
int JUMP_SPEED = 35;
int GRAVITY = 2;
int DeathRun = 0;
boolean Standing = true;
int numFrames = 7;   // the number of frames
PImage [] images = new PImage [numFrames]; //make the array
int[] nextRightPic = {1, 2, 1, 2, 1, 2, 1};
int[] nextLeftPic = {3, 4, 3, 4, 3, 4, 3};
////Dimensions
PImage PlayerImage;
int PlayerH;
int PlayerW;
int PlayerX;
int PlayerY = 300;
int PlayerXvelocity = 0;
int PlayerYvelocity = 0;
int LastSpawnX;
int LastSpawnY;
////Direction
int currentFrame = 1;
int walkFrameTimer = 0;
String PlayerDir = "right";
//--------------------------|
//Mechanics and More
boolean[] keys; //An Array That Allows Mutiple Keys To be Registered Into Processing For Ship Movement
boolean pause = false; //Pausing
int stage = 1; //Enemy Stages
int Lives;
boolean ChooseMode = true;
boolean NormalMode = false;
boolean LastChanceMode = false;
int SideBarrier;
int yLevel1 = -250;
int yLevel2 = -250;
int yLevel3 = -250;
int xLevel0 = -1600;
int xLevel1 = 1250;
boolean activateGame;
boolean BreakStart = false;
boolean BreakStart2 = false;
boolean SparksAnimation = false;
int FlatGround;
boolean Level1Spike = false;
boolean Level1Spike2 = false;
int Level1SpikeY = 350;
int Level1SpikeY2 = 450;
int Level1SpikeX2 = 1300;
boolean activateDeath = false;
int DeathTime = 0;
int DeathRotation;
int DeathRotationY;
float SpikeRotation1;
int SpikeRotation1Time = 0;
boolean ActivateTroll1 = false;
boolean ConfirmTroll1 = false;
boolean ConfirmTroll1b = false;
boolean ConfirmTroll1c = false;
boolean miniJump = false;
boolean SmackDeath = false;
boolean TrollDeath = false;
boolean RotateTroll = false;
int SpikeTroll1X = 1100;
int SpikeTroll1Y = 300;
int SpikeTroll2Y = 0;
int BSpikeTroll1Y = 450;
int BSpikeTroll2Y = 550;
int Level2BLockX = 800;
int Level2BLockY = 450;
float Level2BlockRotation = 0;
float Level2SpikeRotation = 0;
boolean ActivateTroll2 = false;
float Level2TrollRotation = 0;
int Level2TrollX = 1600;
int Level2TrollY = 100;
int miniLevel2timer = 0;
int Level2FinalTrollAnimationY = 400;
boolean Level2MiniTroll = false;
int Level2MiniTrollY = -500;
boolean Level2MiniTrollb = false;
boolean Level2MiniTrollc = false;
int BallX = 1775; //Past The Screen
float BallY = 295;
float BallXSpeed = -10;
int BallYSpeed = 0;
boolean moveDrop = false;
int DropX = 800;
int DropY = 450;
boolean Level3Spike = false;
int Level3SpikeX = 1600;
boolean BallGo = false;
boolean BallComeBack = false;
boolean WHAM = false;
int WHAMtime = 0;
int BallTime = 0;
int DropTime = 0;
boolean WASD = true;
boolean ArrowKeys = false;
boolean BallJump = false;
int SparkX;
int SparkY;

//-----------------------------------------------------------------------------------------------------------------------------
void setup() {
  size(1600, 900, P2D); //900p Resolution + GPU Rendering
  background(0);
  smooth();
  noStroke();
  rectMode(CENTER);
  colorMode(RGB);
  //--------------------------|
  //Audio Loading
  minim = new Minim(this);
  ////Sound Effects
  Jump = minim.loadSample("Jump.mp3");
  Footsteps = minim.loadFile("Footsteps.wav");
  Click = minim.loadSample("Menu Clicks.mp3");
  Stone1 = minim.loadFile("Stone Rub 1.mp3");
  Smack = minim.loadFile("Smack.mp3");
  GlassBreak = minim.loadFile("Glass Break.mp3");
  Death1 = minim.loadSample("Death Sound 1.mp3");
  Death2 = minim.loadSample("Death Sound 2.mp3");
  Launch = minim.loadSample("Launch.mp3");
  HitBlock = minim.loadSample("Hit Block.mp3");
  Smack2 = minim.loadSample("Smack2.mp3");
  Bowling = minim.loadSample("Bowling.mp3");
  BallMoving = minim.loadFile("BallMoving.mp3");
  ////Music
  Avengers = minim.loadFile("8 Bit Universe - The Avengers.mp3");
  DefaultDeath = minim.loadFile("Trap Adventure 2.wav");
  AllStar = minim.loadFile("8 Bit Universe - All Star.mp3");
  BitchLasanga = minim.loadFile("8 Bit Universe - Bitch Lasagna.mp3");
  MineAllDay = minim.loadFile("8 Bit Universe - Mine All Day.mp3");
  ////--------------------------|
  //Custom Font
  Minecraft = loadFont("Minecraftia-100.vlw");
  //--------------------------|
  //Images Setup
  LifeImages = loadImage("Life.png");
  LifeImages.resize(37, 37);
  Arrow = loadImage("Arrow.png");
  BigChunk = loadImage("Big Chunk.png");
  Spike1 = loadImage("Spike.png");
  SpikeTroll1 = loadImage("SpikeTroll1.png");
  SpikeTroll2 = loadImage("SpikeTroll2.png");
  SpikeTroll3 = loadImage("SpikeTroll3.png");
  Block = loadImage("Block.png");
  SpikeTroll3b = loadImage("SpikeTroll3b.png");
  SpikeTroll3c = loadImage("SpikeTroll3c.png");
  MiniTroll = loadImage("Mini Troll.png");
  Ball = loadImage("Ball.png");
  PlayerHide = loadImage("Player Hide.png");
  Level3Troll = loadImage("Level3Troll.png");
  //--------------------------|
  ////Sprites
  /////Start Menu Explosion
  for (int e = 1; e < PressStart.length; e++) {
    PressStart[e] = loadImage("ShipExplosion"+ str(e+1)+".png");
    PressStart[e].resize(400, 400);
  }
  /////Sparks
  for (int e = 1; e < Sparks.length; e++) {
    Sparks[e] = loadImage("Sparks"+ str(e+1)+".png");
  }
  //--------------------------|
  ////Menu Backgrounds
  MainMenu = loadImage("Main Menu.png");
  ////Levels
  Chunks = loadImage("Chunk.png");
  SettingsA = loadImage("SettingsA.png");
  SettingsB = loadImage("SettingsB.png");
  GameOver = loadImage("GameOver.png");
  Level0 = loadImage("Level 0.png");
  Level1 = loadImage("Level 1.png");
  Level2 = loadImage("Level 2.png");
  Level3 = loadImage("Level 3.png");
  //--------------------------|
  ////Player
  PlayerImage = loadImage("Player1.png");
  PlayerH = PlayerImage.height;
  PlayerW = PlayerImage.width;
  PlayerX = 1120;
  for (int i = 1; i < images.length; i++) {
    String imageName = "Player" + nf (i, 1) + ".png";
    images [i] = loadImage (imageName); // load each image
  }
  //--------------------------|
  keys=new boolean[5]; //Allows For Mutiple Buttons To Be Registered At A Time In Processing 3
  keys[0]=false; //All Are False Since They're Not Pressed Yet
  keys[1]=false;
  keys[2]=false;
  keys[3]=false;
  keys[4]=false;
}
//-----------------------------------------------------------------------------------------------------------------------------
void draw() {
  textFont(Minecraft);
  PlayerH = PlayerImage.height;
  //--------------------------|
  if (state == 1) { //Main Menu
    clear();
    MainMenu();
    Player();
    redrawGameField();
    Soundtrack();
  }
  //--------------------------|
  if (state == 2) { //Choose Gamemode
    clear();
    redrawGameField();
    Player();
    pause();
    Soundtrack();
  }
  //--------------------------|
  if (state == 3) { //Settings
    Settings();
    Soundtrack();
  }
  //--------------------------|
  if (state == 4) { //Game Over Screen
    gameOver();
    Soundtrack();
  }
  //--------------------------|
  if (state == 5) { //Level 1
    clear();
    redrawGameField();
    Player();
    pause();
    Soundtrack();
  }
  //--------------------------|
  if (state == 6) { //Level 2
    clear();
    redrawGameField();
    Player();
    pause();
    Soundtrack();
  }
  //--------------------------|
  if (state == 7) { //Level 3
    clear();
    redrawGameField();
    Player();
    pause();
    Soundtrack();
  }
  //--------------------------|
  if (state == 8) { //Level 4 - Final Level (INCOMPLETE - NO TIME)
    clear();
    redrawGameField();
    Player();
    pause();
    Soundtrack();
  }
  //Debugging
  println(mouseX, mouseY);
  println("Player Coords:", PlayerX, PlayerY);
  println("State:", state);
  println("Ground Level:", GROUND_LEVEL);
}
//-----------------------------------------------------------------------------------------------------------------------------
void keyPressed() {
  if (key == 'd' && WASD == true || key == 'D' && WASD == true || keyCode == RIGHT && ArrowKeys == true) keys[0]=true; //Move Right
  else if (key == 'a' && WASD == true || key == 'A' && WASD == true || keyCode == LEFT && ArrowKeys == true)  keys[1]=true; //Move Left
  else if (key == 'w' && WASD == true || key == 'W' && WASD == true || keyCode == UP && ArrowKeys == true)  keys[2]=true; //Move Up
  else if (key == 's' && WASD == true || key == 'S' && WASD == true || keyCode == DOWN && ArrowKeys == true)  keys[3]=true; //Crouch
  else if (key == 'p' || key == 'P') keys[4]=true; //Pause Menu
}
//-----------------------------------------------------------------------------------------------------------------------------
void keyReleased() {
  if (key == 'd' && WASD == true || key == 'D' && WASD == true || keyCode == RIGHT && ArrowKeys == true) keys[0]=false;
  else if (key == 'a' && WASD == true || key == 'A' && WASD == true || keyCode == LEFT && ArrowKeys == true) keys[1]=false;
  else if (key == 'w' && WASD == true || key == 'W' && WASD == true || keyCode == UP && ArrowKeys == true)  keys[2]=false;
  else if (key == 's' && WASD == true || key == 'S' && WASD == true || keyCode == DOWN && ArrowKeys == true)  keys[3]=false;
  else if (key == 'p' || key == 'P')  keys[4]=false;
}
//-----------------------------------------------------------------------------------------------------------------------------
