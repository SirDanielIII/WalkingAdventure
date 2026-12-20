void Soundtrack() { //Controls The Background Music
  ////----------------------------------------------------------------------------------------------------------------------
  ////Actually Playing The Music
  if (state == 1 || state == 3 && pause == false) { //Plays Main Menu Music Only
    DefaultDeath.pause();
    AllStar.pause();
    BitchLasanga.pause();
    MineAllDay.pause();
    if (activateGame == false) { //Stops Music When You Get Pushed
      if (!Avengers.isPlaying()) {
        Avengers.rewind();
        Avengers.play();
      }
    } else Avengers.pause();
  }


  ////----------------------------------------------------------------------------------------------------------------------

  if (state == 2 || state >= 5 || state == 3 && pause == true) {
    if (CurrentSong == 1) { //The Best Music
      Avengers.pause();
      AllStar.pause();
      BitchLasanga.pause();
      MineAllDay.pause();

      if (!DefaultDeath.isPlaying()) {
        DefaultDeath.rewind();
        DefaultDeath.play();
      }
    }
    if (CurrentSong == 2) { //All Star
      Avengers.pause();
      DefaultDeath.pause();
      BitchLasanga.pause();
      MineAllDay.pause();

      if (!AllStar.isPlaying()) {
        AllStar.rewind();
        AllStar.play();
      }
    }
    if (CurrentSong == 3) { //Bitch Lasanga
      Avengers.pause();
      DefaultDeath.pause();
      AllStar.pause();
      MineAllDay.pause();

      if (!BitchLasanga.isPlaying()) {
        BitchLasanga.rewind();
        BitchLasanga.play();
      }
    }
    if (CurrentSong == 4) { //Mine All Day
      Avengers.pause();
      DefaultDeath.pause();
      AllStar.pause();
      BitchLasanga.pause();

      if (!MineAllDay.isPlaying()) {
        MineAllDay.rewind();
        MineAllDay.play();
      }
    }
  }

  ////----------------------------------------------------------------------------------------------------------------------

  if (state == 4) {
    DefaultDeath.pause();
    AllStar.pause();
    BitchLasanga.pause();
    MineAllDay.pause();
  }

  if (ConfirmTroll1b == true) {
    DefaultDeath.pause();
    AllStar.pause();
    BitchLasanga.pause();
    MineAllDay.pause();
  }
}
