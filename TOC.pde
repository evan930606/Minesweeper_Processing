void TOC(){ 
  TextMiddle("Minesweeper",60,900,100);
  ButtonRect("Beginner 9X9-10",50,300,300,500,100);
  ButtonRect("Intermediate 16X16-40",50,900,300,500,100);
  ButtonRect("Advanced 30X16-99",50,1500,300,500,100);
  ButtonRect("Custom Game",50,300,500,500,100);
  ButtonRect("Record",50,900,500,500,100);
  ButtonRect("Setting",50,1500,500,500,100);
}

void TOCMouse(){
  if (mouseButton == LEFT){
    if(ButtonRect_M(300,300,500,100))        NewGameSetting(0);
    else if(ButtonRect_M(900,300,500,100))   NewGameSetting(1);
    else if(ButtonRect_M(1500,300,500,100))  NewGameSetting(2);
    else if(ButtonRect_M(300,500,500,100))   GameStage = 2;
    else if(ButtonRect_M(900,500,500,100))   GameStage = 3;
    else if(ButtonRect_M(1500,500,500,100))  GameStage = 5;
  }
}
