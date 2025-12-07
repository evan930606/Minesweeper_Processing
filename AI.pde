
void AI_Initialize(){
  AI_Arrary = new int [5][Y][X];
  for(int k=0;k<5;k++)
    for(int j=0;j<Y;j++)
      for(int i=0;i<X;i++)
        AI_Arrary[k][j][i] = 0;
   AI2_Arrary = new float [Y][X];
   for(int j=0;j<Y;j++)
      for(int i=0;i<X;i++)     
        AI2_Arrary[j][i] = -1;
}

int AI(){
  if(MAP[2][ BV.get("y")][ BV.get("x")] == 1 && SET[1] == 1) Touch(BV.get("x"),BV.get("y"));
  if(Pass != 3) running = false;
  Boolean pass = false;
    for(int j=0;j<Y;j++){
      for(int i=0;i<X;i++){
        if(MAP[2][j][i] == 0 && AI_Arrary[0][j][i] == 0){
          if(AI_count(i,j,2) == MAP[1][j][i] && AI_count(i,j,3) == MAP[1][j][i]) {AI_Arrary[0][j][i] = 1; pass = true;}
          if(AI_count(i,j,3) == MAP[1][j][i]) {AI_Click(i,j); pass = true; }
          if(AI_count(i,j,2) == MAP[1][j][i]) {AI_Flag(i,j);  pass = true; }
        }
      }
    }
  if(pass) return 0; 
  
    
  for(int j=0;j<Y;j++){
    for(int i=0;i<X;i++){
      if(MAP[3][j][i] == 1 || MAP[2][j][i] == 0)         AI_Arrary[1][j][i] = -1;
      if(MAP[2][j][i] == 0 && AI_Arrary[0][j][i] == 0)   AI_Arrary[1][j][i] = MAP[1][j][i] - AI_count(i,j,3);
    }
  }
  
  
  if(AI2_Buttom){
     Thread thread1 = new Thread(new Runnable() {
        public void run() {
          while (running) AI2();
          }
      });
     thread1.start();
    running = true;
  }
  
  
  return 0;
} //<>//

int AI_count(int x,int y,int k){
  int a = 0;
  for(int j = max(y-1,0);j <= min(y+1,Y-1);j++)
    for(int i = max(x-1,0); i <= min(x+1,X-1);i++)
      if(MAP[k][j][i] == 1) a++;
  return a;
}

void AI_Flag(int x,int y){
  for(int j = max(y-1,0);j <= min(y+1,Y-1);j++)
    for(int i = max(x-1,0); i <= min(x+1,X-1);i++)
      if(MAP[2][j][i] == 1) MAP[3][j][i] = 1;
}

void AI_Click(int x,int y){
  for(int j = max(y-1,0);j <= min(y+1,Y-1);j++)
    for(int i = max(x-1,0); i <= min(x+1,X-1);i++)
      if(MAP[3][j][i] == 0 && MAP[2][j][i] == 1)   Touch(i,j);
}
