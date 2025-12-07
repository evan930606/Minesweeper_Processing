
void MinRecord(){
  if(Stop_Buttom && Click > 0){
    mouse();
    if(abs(nextX - nowX) < 0.1 && abs(nextY - nowY) < 0.1){
      MAP[6][ClickRecord.get(J).get(step).get(1)][ClickRecord.get(J).get(step).get(0)] = 1;
      opencell(ClickRecord.get(J).get(step).get(0),ClickRecord.get(J).get(step).get(1),2);
      if(Click-1 > step ){ step ++;
        nowX = nextX;
        nowY = nextY;
        nextX = ClickRecord.get(J).get(step).get(0);
        nextY = ClickRecord.get(J).get(step).get(1);
        count = (int)max(abs(nextY - nowY),abs(nextX - nowX));
        speedX = (nextX - nowX) / count / 25;
        speedY = (nextY - nowY) / count / 25;
      }else{
        speedX = 0;
        speedY = 0;
      }
    }
    nowX += speedX * speed;
    nowY += speedY * speed;
  }
  MapDisplay();
  translate(Center_X,Center_Y);
  image(photo_Mouse,nowX * W + W/2,nowY * W + W/2);
  translate(-Center_X,-Center_Y);
  
  rectMode(CORNER);
  fill(255);
  rect(1700,0,100,1700);
  ButtonRect("Return",28,1750,725,80,50);
  ButtonRect("Next",28,1750,425,80,50);
  ButtonRect("Last",28,1750,525,80,50);
  if(Stop_Buttom) ButtonRect("Stop",28,1750,325,80,50);
  else     ButtonRect("Run",28,1750,325,80,50);
  ButtonRect("Mine",28,1750,225,80,50);
  TextMiddle("Speed",28,1750,75);
  fill(255);
  if(speed == 1) fill(225,225,0);
  ButtonCircle_2(1720,125,25);
  fill(255);
  if(speed == 2) fill(225,225,0);
  ButtonCircle_2(1750,125,25);
  fill(255);
  if(speed == 4) fill(225,225,0);
  ButtonCircle_2(1780,125,25);
  fill(255);
  TextMiddle("X1",20,1720,125);
  TextMiddle("X2",20,1750,125);
  TextMiddle("X4",20,1780,125); //<>//
}

void mouse(){
  if(nowX*W + W/2 + Center_X > 1710)       Center_X = 850-nowX*W + W/2;
  else if(nowX*W + W/2 + Center_X < -10)   Center_X = 850-nowX*W + W/2;
  else if(nowY*W + W/2 + Center_Y > 810)   Center_Y = 400-nowY*W + W/2;
  else if(nowY*W + W/2 + Center_Y < -10)   Center_Y = 400-nowY*W + W/2;
}

void MinRecordMouse(){
  if (mouseButton == LEFT){
    if(keyPressed && key == CODED) Drag();
    else if(ButtonRect_M(1750,725,80,50))       GameStage = 3;
    else if (ButtonRect_M(1750,425,80,50))      next();
    else if (ButtonRect_M(1750,525,80,50))      last();
    else if (ButtonRect_M(1750,325,80,50))      Stop_Buttom = !Stop_Buttom; 
    else if (ButtonRect_M(1750,225,80,50))      Display_Buttom = !Display_Buttom;
    else if (ButtonCircle_M(1720,125,25))       speed = 1;
    else if (ButtonCircle_M(1750,125,25))       speed = 2;
    else if (ButtonCircle_M(1780,125,25))       speed = 4;
  }
}

void next(){
  nowX = nextX;
  nowY = nextY;
   if(Click > 0){ 
      MAP[6][ClickRecord.get(J).get(step).get(1)][ClickRecord.get(J).get(step).get(0)] = 1;
      opencell(ClickRecord.get(J).get(step).get(0),ClickRecord.get(J).get(step).get(1),2);
      if(Click-1 > step ) step ++;
      nextX = ClickRecord.get(J).get(step).get(0);
      nextY = ClickRecord.get(J).get(step).get(1);
      count = (int)max(abs(nextY - nowY),abs(nextX - nowX));
      speedX = (nextX - nowX) / count / 25;
      speedY = (nextY - nowY) / count / 25;
   }
}

void last(){
  if(Click > 0){
    if(step == Click-1)  {
      MAP[6][ClickRecord.get(J).get(step).get(1)][ClickRecord.get(J).get(step).get(0)] = 0;
      closes(ClickRecord.get(J).get(step).get(0),ClickRecord.get(J).get(step).get(1));
    }
    if(step > 0 ) step -- ;
    MAP[6][ClickRecord.get(J).get(step).get(1)][ClickRecord.get(J).get(step).get(0)] = 0;
    closes(ClickRecord.get(J).get(step).get(0),ClickRecord.get(J).get(step).get(1));
    if(step == 0){
      nowX = ClickRecord.get(J).get(step).get(0);
      nowY = ClickRecord.get(J).get(step).get(1);
    }else{
      nowX = ClickRecord.get(J).get(step-1).get(0);
      nowY = ClickRecord.get(J).get(step-1).get(1);
    }
    nextX = ClickRecord.get(J).get(step).get(0);
    nextY = ClickRecord.get(J).get(step).get(1);
    count = (int)max(abs(nextY - nowY),abs(nextX - nowX));
    speedX = (nextX - nowX) / count / 25;
    speedY = (nextY - nowY) / count / 25;
  }
}
