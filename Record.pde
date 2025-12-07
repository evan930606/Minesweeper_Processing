void Record(){
  rectMode(CORNER);
  fill(255,0);
  for(int y=200;y<=(200+70*5);y+=70){
    if(y == (200+70*4)) continue;
    for(int x=200;x<=(200+200*6);x+=200){
      rect(x,y,200,70);
    }
  }
  TextMiddle("Record",60,900,100);
  TextMiddle("BEST",50,300,235);
  TextMiddle("Mode",50,500,235);
  TextMiddle("Time",50,700,235);
  TextMiddle("Pass",50,900,235);
  TextMiddle("3BV/S",50,1100,235);
  TextMiddle("View",50,1300,235);
  TextMiddle("Delete",50,1500,235);
  TextMiddle("Last",50,300,585);
  ButtonRect("Return",50,900,700,250,70);
  for(int i=0;i<3;i++) {
    TextMiddle(str(i+1),50,300,305 + 70*i);
    if(REC.get(i).get("Mode") > 0) RecordRank(i,i);
  }
  if(REC.get(I).get("Mode") > 0) RecordRank(I,4);
}

void RecordRank(int i,int j){
  int y = 305 + 70*j;
  String [] Mode_string = {"BEG","INT","ADV","CG"};
  for(int k=0;k<4;k++) if(REC.get(i).get("Mode") == k+1)  TextMiddle(Mode_string[k],50,500,y);
  TextMiddle(nf((float)REC.get(i).get("Time")/1000,0,2),50,700,y);
  String [] Pass_string ={"O","X","-"};
  for(int k=0;k<3;k++) if(REC.get(i).get("Pass") == k+1)  TextMiddle(Pass_string[k],50,900,y);
  float a;
  if(REC.get(i).get("Pass") == 1) a = (float)REC.get(i).get("3BV")/((float)REC.get(i).get("Time")/1000);
  else a = 0.0;
  TextMiddle(nf(a,0,2),50,1100,y);
  fill(255,0);
  if(REC.get(i).get("Pass") == 3){
    ButtonRect("Watch",30,1250,y,90,60);
    ButtonRect("Conti",30,1350,y,90,60);
  }
  else ButtonRect("Watch",40,1300,y,180,60);
  ButtonRect("Delete",40,1500,y,180,60);
}

void RecordMouse(){
  if(mouseButton == LEFT){
    if(ButtonRect_M(900,700,250,70))   {
      Execute_once = 1;
      GameStage = 0;
    }
    for(int i=0;i<3;i++) if(REC.get(i).get("Mode") > 0) RankMouse(i,i);
    if(REC.get(I).get("Mode") > 0)   RankMouse(I,4);
  }
}


void RankMouse(int i,int j){
  int y = 305 + 70*j;  
  if(REC.get(i).get("Pass") == 3){
    if(ButtonRect_M(1250,y,90,60)) {
      REC.get(i).put("Pass",2);
      RecordSetting(i,3);
    }
    if(ButtonRect_M(1350,y,90,60))    RecordSetting(i,2);
  }
  else if(ButtonRect_M(1300,y,180,60))  RecordSetting(i,3);
  if(ButtonRect_M(1500,y,180,60))  for(String str : REC_Hash) REC.get(i).put(str,0);
}
