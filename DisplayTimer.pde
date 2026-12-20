void displayTimer() { 
  //Initializes Timer
  if (state >= 5 && pause == false) {
    if (timerRunning == false) {
      startTime = millis();
      timerRunning = true;
    }
  }

  //--------------------------| 
  //Stop Timing, But Do Not Clear The Values
  if (pause == true || state == 4) {
    if (timerRunning == true) {
      timerRunning = false;
      accumTime = accumTime + millis() - startTime;
    }
  }
  //--------------------------|
  //Timer Starts Counting
  if (timerRunning == true) {
    displayTime = accumTime + millis() - startTime;
  }
  //--------------------------|
  //Time Calculations
  dSecs = (displayTime / 1000) % 60;
  dMins = (displayTime / 1000 / 60) % 60;
  //--------------------------|
  //Showing Time
  if (state == 2 || state >= 5) {
    textAlign(RIGHT);
    fill(255);
    textSize(25);
    stroke(0);
    strokeWeight(3);
    text(nf(dMins, 2) + ":" + nf(dSecs, 2), 1590, yLevel1+35);
  }
}
