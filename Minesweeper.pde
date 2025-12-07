int K = 0;
int I = 0;//Now Game Pointer
int J = 0;//Now Record Pointer
int GameStage = 0;
int Execute_once = 0;
int Mode,Time,Pass,MinCli,X,Y,Mine,Click,startTime,Area;
float W,Center_X,Center_Y,Width;
int step,Flag,drawCount;
boolean running = false;
ArrayList<ArrayList<ArrayList <Integer>>> MineRecord = new ArrayList<ArrayList<ArrayList <Integer>>> ();
ArrayList<ArrayList<ArrayList <Integer>>> ClickRecord = new ArrayList<ArrayList<ArrayList <Integer>>> ();
ArrayList<ArrayList<ArrayList <Integer>>> FlagRecord = new ArrayList<ArrayList<ArrayList <Integer>>> ();
ArrayList<HashMap<String,Integer>> REC = new ArrayList<HashMap<String,Integer>>();
HashMap<String,Integer> BV = new HashMap<String,Integer>();

int [][][] MAP;
float[][]AI2_Arrary;
int [][][]AI_Arrary;
String [] BV_Hash = {"x","y","max","num"};
String [] REC_Hash = {"Mode","Time","Pass","3BV","X","Y","Mine","Click","startTime"};
int [][] LNI = {{9,9,10},{16,16,40},{30,16,99},{0,0,0}};
int [] SET = {0,0,2,1};//Hidden Time,No-guessing,Flag color,Mine color
Boolean [] KEY = {false,false,false};//Width,Height,Mines
Boolean Stop_Buttom,Display_Buttom,AI_Buttom,AI2_Buttom;
float nowX,nowY,nextX,nextY,speedX,speedY;
int speed,count;
PImage photo_Mouse,photo_Click;

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
void setup(){
   size(1800,800);
   REC_setting();
   BV3_setting();
   Photo_setting(); 
}

void REC_setting(){
  for(int i=0;i<4;i++){
    REC.add(new HashMap<String,Integer>());
    MineRecord.add(new ArrayList<ArrayList<Integer>>());
    ClickRecord.add(new ArrayList<ArrayList<Integer>>());
    FlagRecord.add(new ArrayList<ArrayList<Integer>>());
    for(String str : REC_Hash) REC.get(i).put(str,0);
  }
}

void BV3_setting(){
  for(String str : BV_Hash) BV.put(str,0);
}

void Photo_setting(){
  photo_Mouse = loadImage("A.png");
  photo_Mouse.resize(28,34);
  photo_Click = loadImage("B.png");
  photo_Click.resize(50,50);
}

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
void draw(){
  background(255);
  if(Execute_once == 1)      Rank();
  if(GameStage == 0)         TOC();
  else if(GameStage == 1)    Minesweeper();
  else if(GameStage == 2)    Custom();
  else if(GameStage == 3)    Record();
  else if(GameStage == 4)    MinRecord();
  else if(GameStage == 5)    Setting();
}

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
void mousePressed(){
  if(GameStage == 0)         TOCMouse();
  else if(GameStage == 1)    MinesweeperMouse();
  else if(GameStage == 2)    CustomMouse();
  else if(GameStage == 3)    RecordMouse();
  else if(GameStage == 4)    MinRecordMouse();
  else if(GameStage == 5)    SettingMouse();
}
