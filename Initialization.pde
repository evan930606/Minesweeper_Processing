void NewGameSetting(int i){
  I = 3;
  ClickRecord.get(I).clear();
  FlagRecord.get(I).clear();
  X = LNI[i][0];
  Y = LNI[i][1];
  Mine = LNI[i][2];
  Click = 0;
  Mode = i+1;
  Pass = 3;
  MapGeneration(1);
  GenerateMines();
  BVCalculation();
  startTime = millis();
  GameStage = 1;
  println(MinCli);
}

void RecordSetting(int j,int k){
  J = j;
  X = REC.get(J).get("X");
  Y = REC.get(J).get("Y");
  Mine = REC.get(J).get("Mine");
  Click = REC.get(J).get("Click");
  Pass = REC.get(J).get("Pass");
  Mode = REC.get(J).get("Mode");
  MapGeneration(k);
  RecordMines();
  if(k == 3) Watchsetting();
  else{
    Recordstep();
    for(int i=0;i < FlagRecord.get(J).size();i++)
      MAP[3][FlagRecord.get(J).get(i).get(1)][FlagRecord.get(J).get(i).get(0)] = 1;
    startTime = REC.get(J).get("startTime");
    I = J;
    GameStage = 1;
  }
}

void Watchsetting(){
  Stop_Buttom = false;
  Display_Buttom = false;
  step = 0;
  if(Click == 0) nowX = nowY = nextX = nextY = 10000;
  else{
    nowX = nextX = ClickRecord.get(J).get(step).get(0);
    nowY = nextY = ClickRecord.get(J).get(step).get(1);
  }
  speed = 1;
  speedX = 0;
  speedY = 0;
  GameStage = 4;
}

void MapGeneration(int k){
  AI_Initialize();
  AI2_Buttom = true;
  AI_Buttom = false;
  Display_Buttom = true;
  running = true;
  K = k;
  Width = W = min(1700/X,800/Y);
  Center_X = (1700-W*X)/2;
  Center_Y = (800-W*Y)/2;
  Area = X*Y;
  MAP = new int [7][Y][X];
  ArrayInitialize(); 
}

void ArrayInitialize(){
  for(int k=0;k<7;k++){
    for(int j=0;j<Y;j++){
      for(int i=0;i<X;i++){
        if(k == 2 || k == 5) MAP[k][j][i] = 1;
        else MAP[k][j][i] = 0;
      }
    }
  }
}

void GenerateMines(){
  MineRecord.get(I).clear();
  for(int k=0;k<Mine;k++){
    int x,y;
    do{
      x = (int)random(X);
      y = (int)random(Y);
    } while(MAP[0][y][x] == 1);
    MineRecord.get(I).add(new ArrayList <Integer>());
    MineRecord.get(I).get(k).add(x);
    MineRecord.get(I).get(k).add(y);
    MAP[0][y][x] = 1;
    frequency(x,y);
  }
}

void RecordMines(){
  for(int k=0;k<Mine;k++){
    int x = MineRecord.get(J).get(k).get(0);
    int y = MineRecord.get(J).get(k).get(1);
    MAP[0][y][x] = 1;
    frequency(x,y);
  }
}

void Recordstep(){
  for(int k=0;k<Click;k++){
    int x = ClickRecord.get(J).get(k).get(0);
    int y = ClickRecord.get(J).get(k).get(1);
    opencell(x,y,2);
  }
}

void frequency(int x,int y){
  for(int j = max(y-1,0);j <= min(y+1,Y-1);j++)
    for(int i = max(x-1,0); i <= min(x+1,X-1);i++)
      MAP[1][j][i] ++;
}

void BVCalculation(){
  BV.put("max",0);
  BV.put("num",0);
  MinCli = 0;
  for(int j=0;j<Y;j++){
    print("|");
    for(int i=0;i<X;i++){
      if(MAP[0][j][i] == 0 && MAP[5][j][i] == 1) {
        BV.put("num",0);
        if(MAP[1][j][i] == 0) {
          opencell(i,j,5);
          MinCli++;
        }
        else  BV.put("num",1);
      }
      if(BV.get("num") > BV.get("max")){
         BV.put("max",BV.get("num"));
         BV.put("x",i);
         BV.put("y",j);
      }
      if(MAP[0][j][i] == 1) print("X");
      else                  print(" ");
      print("|");
    }
    println("");
  }
  for(int j=0;j<Y;j++)
    for(int i=0;i<X;i++)
      if(MAP[0][j][i] == 0 && MAP[5][j][i] == 1) MinCli++;
}

void opencell(int x,int y,int k){
  MAP[k][y][x] = 0;
  if(MAP[6][y][x] == 0) MAP[6][y][x] = step;
  if(k == 5) BV.put("num",BV.get("num")+1);
  if(k == 2 && MAP[0][y][x] == 0) Area --;
  if(MAP[1][y][x] == 0){
    for(int j = max(y-1,0);j <= min(y+1,Y-1);j++){
      for(int i = max(x-1,0); i <= min(x+1,X-1);i++){
        if(MAP[k][j][i] == 1) {
          opencell(i,j,k);
        }
      }
    }
  }
}

void closes(int x,int y){
  MAP[2][y][x] = 1;
  if(MAP[1][y][x] == 0){
    for(int j = max(y-1,0);j <= min(y+1,Y-1);j++)
      for(int i = max(x-1,0); i <= min(x+1,X-1);i++)
        if(MAP[2][j][i] == 0 && MAP[6][j][i] == step)  closes(i,j);
  }
}
