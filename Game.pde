void Minesweeper(){
  MapDisplay();
  Workspace();
  if(Pass != 3) {AI_Buttom = false;}
  if(AI_Buttom) AI();
  if(Execute_once == 2){
    if(Pass == 1) ButtonRect("YOU WIN",100,850,400,800,600);
    if(Pass == 2) ButtonRect("GAMEOVER",100,850,400,800,600);
    if(millis() - startTime - Time > 1500) Execute_once = 0 ;
  }
}

void MapDisplay(){
  translate(Center_X,Center_Y);
  rectMode(CORNER);
  Flag = 0;
  for(int j=0;j<Y;j++){
    for(int i=0;i<X;i++){
      NumDisplay(i,j);
      fill(200,255*MAP[2][j][i]);
      square(i*W,j*W,W);
      FlagDisplay(i,j);
      if(Pass != 3 && Display_Buttom == true) MineDisplay(i,j);
      if(AI_Buttom && MAP[3][j][i] == 0 && MAP[2][j][i] == 1 && running == false) {if(AI2_Arrary[j][i] > 0) TextMiddle(str((int)(AI2_Arrary[j][i]*100))+"%",(int)(W/2.5),(int)(i*W+W/2),(int)(j*W+W/2));}
    }
  }
  int x = BV.get("x");
  int y = BV.get("y");
  if(K == 1) if(SET[1] == 1 && MAP[2][y][x] == 1) TextMiddle("X",(int)W,(int)(x*W+W/2),(int)(y*W+W/2));
  translate(-Center_X,-Center_Y);
}


void FlagDisplay(int i,int j){
  if(MAP[3][j][i] == 1 && MAP[2][j][i] == 1){
    int x = SET[2];
    fill(255*(x%2),255*((x%4)/2),255*(x/4));
    circle(i*W + W/2,j*W + W/2,W/2);
    Flag ++ ;
  }
}

void MineDisplay(int i,int j){
  int x = SET[3];
  fill(255*(x%2),255*((x%4)/2),255*(x/4));
  if(MAP[0][j][i] == 1) circle(i*W + W/2,j*W + W/2,W/2);
}

void NumDisplay(int i,int j){
  int [] R = {1,0,0,0};
  if(MAP[0][j][i] == 1 || MAP[1][j][i] == 0) R[0] = 0;
  for(int k=3;k>0;k--){
    if(MAP[1][j][i] % k == 0){
      R[k] = 225-(MAP[1][j][i]/k)*50;
      break;
    }
  }
  fill(R[3],R[2],R[1],R[0]*255);
  textAlign(CENTER, BOTTOM);
  textSize(W);
  text(str(MAP[1][j][i]),i*W + W/2,j*W + W/2+textAscent()/1.5);
}

void  Workspace(){
  rectMode(CORNER);
  fill(255);
  rect(1700,0,100,1700);
  if(AI_Buttom == true) R();
  if(AI_Buttom) fill(255,255,0);
  else          fill(255);
  ButtonCircle_2(1750,625,50);
  TextMiddle("AI",28,1750,625);
  ButtonRect("Return",28,1750,725,80,50);
  if(Pass == 3)Time = millis() - startTime;
  if(SET[0] == 0)TextMiddle(nf((float)Time/1000,0,1)+"S",32,1750,50);
  TextMiddle("F:"+str(Mine-Flag),32,1750,100);
}

void R(){
  translate(1750,625);
  rectMode(CENTER);
  float x = millis();
  rotate(x/1000);
  rect(0,0,70,20);
  rect(0,0,20,70);
  rotate(-x/1000);
  translate(-1750,-625);
}

void mouseWheel(MouseEvent event) {
  if(keyPressed && key == CODED){
    float x = (mouseX - Center_X)/W;
    float y = (mouseY - Center_Y)/W;
    if(event.getCount() > 0) W *= 0.9;
    else W *= 1.1;
    W = min(800 , W);
    W = max(W , Width);
    Center_X = mouseX - x*W;
    Center_Y = mouseY - y*W;
  }
}

void MinesweeperMouse(){
  if(keyPressed && key == CODED) Drag();
  else{
   if(Pass == 3 && !ButtonRect_M(1750,400,100,1700)) InMap();
   InWorkspace();
  }
}

float lastX,lastY;
void Drag(){
  if(mouseButton == LEFT){
    lastX = mouseX;
    lastY = mouseY;
  }
}

void mouseDragged() {
  if(keyPressed && key == CODED && mouseButton == LEFT){
    Center_X += mouseX - lastX;
    Center_Y += mouseY - lastY;
    translate(Center_X,Center_Y);
    lastX = mouseX;
    lastY = mouseY;
  }
}

void mouseReleased() {
  if(keyPressed && key == CODED && mouseButton == LEFT){
    lastX = 0;
    lastY = 0;
  }
}

void InMap(){
  int x = (int)((mouseX - Center_X)/W);
  int y = (int)((mouseY - Center_Y)/W);
  if(0 <= x && x < X &&  0 <= y && y < Y){
    if(mouseButton == LEFT)  {if(MAP[2][y][x] == 1 && MAP[3][y][x] == 0) Touch(x,y);}
    else if(mouseButton == RIGHT)  MAP[3][y][x] = Boolean_conversion(MAP[3][y][x]);
  }
}

void Touch(int x,int y){
  ClickRecord.get(I).add(new ArrayList <Integer>());
  ClickRecord.get(I).get(Click).add(x);
  ClickRecord.get(I).get(Click).add(y);
  Click ++ ;
  if(MAP[0][y][x] == 1) {Pass = 2; Execute_once = 2;}
  opencell(x,y,2);
  if(Area <= Mine) {Pass = 1; Execute_once = 2;}
}

void InWorkspace(){
  if(mouseButton == LEFT){
    if(ButtonRect_M(1750,725,80,50)){
      int [] values ={Mode,Time,Pass,MinCli,X,Y,Mine,Click,startTime};
      for(int i = 0; i < values.length; i++) REC.get(I).put(REC_Hash[i],values[i]);
      Execute_once = 1;
      AI_Buttom = false;
      running = false;
      int F=0;
      FlagRecord.get(I).clear();
      for(int j=0;j<Y;j++){
        for(int i=0;i<X;i++){
          if(MAP[3][j][i] == 1){
            FlagRecord.get(I).add(new ArrayList <Integer>());
            FlagRecord.get(I).get(F).add(i);
            FlagRecord.get(I).get(F).add(j);
            F++;
          }
        }
      }
      if(K == 1) GameStage = 0;
      else if(K == 2) GameStage = 3;
    }
    else if(ButtonCircle_M(1750,625,50)){
      AI_Buttom = !AI_Buttom;
      running = true;
      AI2_Buttom = true;
    }
  }
}
