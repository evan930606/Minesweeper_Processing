void Custom(){
  TextMiddle("Custom Game",60,900,100);
  TextMiddle("Width:____",50,300,300);
  TextMiddle("Height:____",50,900,300);
  TextMiddle("Mines:____",50,1500,300);
  ButtonRect("Return",50,600,600,200,80);
  ButtonRect("Confirm",50,1200,600,200,80);
  ButtonRect("BEG",50,450,450,200,70);
  ButtonRect("INT",50,900,450,200,70);
  ButtonRect("ADV",50,1350,450,200,70);
  if(KEY[0]) Rectstroke(370,300,100,60);
  if(KEY[1]) Rectstroke(975,300,100,60);
  if(KEY[2]) Rectstroke(1565,300,100,60);
  TextMiddle(str(LNI[3][0]),50,370,300);
  TextMiddle(str(LNI[3][1]),50,975,300);
  TextMiddle(str(LNI[3][2]),50,1565,300);
}

void CustomMouse(){
  if (mouseButton == LEFT){
    for(int i=0;i<3;i++) KEY[i] = false;
    if(ButtonRect_M(385,300,100,60))        KEY[0] = true;
    else if(ButtonRect_M(972,300,100,60))   KEY[1] = true;
    else if(ButtonRect_M(1585,300,100,60))  KEY[2] = true;
    else if(ButtonRect_M(450,450,200,70))   LNI[3][2] = (int)((float)LNI[3][0]*(float)LNI[3][1]*0.12345);
    else if(ButtonRect_M(900,450,200,70))   LNI[3][2] = (int)((float)LNI[3][0]*(float)LNI[3][1]*0.15625);
    else if(ButtonRect_M(1350,450,200,70))  LNI[3][2] = (int)((float)LNI[3][0]*(float)LNI[3][1]*0.20625);
    else if(ButtonRect_M(600,600,200,80))   GameStage = 0;
    else if(ButtonRect_M(1200,600,200,80))
      if(LNI[3][0] > 0 && LNI[3][1] > 0 && LNI[3][2] < LNI[3][0]*LNI[3][1]) NewGameSetting(3);
  }
}

void KeyInput(int i,int num){
  int j = 10;
  if(i == 2) j = 1000;
  if (num == 10) {if(LNI[3][i] > 0) LNI[3][i] /= 10;}
  else if(LNI[3][i] < j) LNI[3][i] = LNI[3][i] *10 + num;
}

void keyPressed (){
  for(int i=0;i<3;i++){
    if(KEY[i]) {
      if(key >= '0' && key <= '9')  KeyInput(i,int(key-'0'));
      if(key == BACKSPACE)          KeyInput(i,10);
      if(key == ENTER)              KEY[i] = false;
      break;
    }
  }
}
