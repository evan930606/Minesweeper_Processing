
//////////////////////////////////////////////////////////////////////
int Boolean_conversion(int num){
  return num == 0 ? 1 : 0;
}
///////////////////////////////////////////////////////////////////////
void TextMiddle(String str,int size,int x,int y){
  textAlign(CENTER, BOTTOM);
  fill(0);
  textSize(size);
  text(str,x,y+textAscent()/1.5);
}
////////////////////////////////////////////////////////////////////////
void ButtonRect(String str,int size,int x,int y,int l,int w){
  fill(255);
  rectMode(CENTER);
  stroke(0);
  rect(x,y,l,w);
  if(ButtonRect_M(x,y,l,w)) Rectstroke(x,y,l,w);
  TextMiddle(str,size,x,y);
}

Boolean ButtonRect_M(int x,int y,int l,int w){
  return (x-l/2 < mouseX && mouseX < x+l/2 && y-w/2 < mouseY && mouseY < y+w/2) ;
}

void Rectstroke(int x,int y,int l,int w){
  stroke(150,150,150);
  fill(0,0);
  for(int i=0;i<5;i++) rect(x,y,l+i*2,w+i*2);
  stroke(0);
}
//////////////////////////////////////////////////////////////////////////
void ButtonCircle_1(String str,int size,int x,int y,int r){
  fill(255);
  stroke(0);
  circle(x,y,r);
  if(ButtonCircle_M(x,y,r)) Circlestroke(x,y,r);
  TextMiddle(str,size,x,y);
}

void ButtonCircle_2(int x,int y,int r){
  stroke(0);
  circle(x,y,r);
  if(ButtonCircle_M(x,y,r)) Circlestroke(x,y,r);
  fill(255);
}

Boolean ButtonCircle_M(int x,int y,int r){
  return dist(mouseX,mouseY,x,y) < r/2;
}

void Circlestroke(int x,int y,int r){
  stroke(150,150,150);
  fill(0,0);
  for(int i=1;i<10;i++)  circle(x,y,r+i);
  stroke(0);
}
