int ai_count;
int run_count = 1;
boolean guess = false;
int ai_c = 0;
//AI
//0.是否檢查 1.地圖 2.前線(未開) 3.前線(已開) 4.機率
HashMap<Integer,ArrayList<ArrayList <Integer>>> Frontline_opencell = new HashMap<Integer,ArrayList<ArrayList <Integer>>> ();
HashMap<Integer,ArrayList<ArrayList <Integer>>> Frontline_close = new HashMap<Integer,ArrayList<ArrayList <Integer>>> ();

Boolean AI2(){
  if(Pass != 3) running = false;
  Frontline_opencell.clear();
  Frontline_close.clear();
  AI2_Buttom = false;
  for(int k=1;k<5;k++)
      for(int j=0;j<Y;j++)
        for(int i=0;i<X;i++)
          AI_Arrary[k][j][i] = 0;
          
  for(int j=0;j<Y;j++){
    for(int i=0;i<X;i++){
      AI2_Arrary[j][i] = -1;
      if(MAP[3][j][i] == 1 || MAP[2][j][i] == 0)         AI_Arrary[1][j][i] = -1;
      if(MAP[2][j][i] == 0 && AI_Arrary[0][j][i] == 0)   AI_Arrary[1][j][i] = MAP[1][j][i] - AI_count(i,j,3);
    }
  }
  /////////////////////新建新地圖
  int K = 1;
  for(int j=0;j<Y;j++){
    for(int i=0;i<X;i++){
      if(AI_Arrary[1][j][i] > 0 && AI_Arrary[3][j][i] == 0){
        Frontline_opencell.put(K, new ArrayList<ArrayList <Integer>> ());
        block_opencell(i,j,K);
        K++;
      }
    }
  } 
  /////////////////劃分區域(已開)
  for(int j=0;j<Y;j++){
    for(int i=0;i<X;i++){
      if(AI_Arrary[1][j][i] == 0 && Frontline(i,j)) {AI_Arrary[2][j][i] = 0; AI_Arrary[4][j][i] = 0;}
      else {AI_Arrary[2][j][i] = -1; AI_Arrary[4][j][i] = -1;}
    }
  }
  
  for(int i=1;i<K;i++)  Frontline_close.put(i, new ArrayList<ArrayList <Integer>> ());
  
  for(int j=0;j<Y;j++)
    for(int i=0;i<X;i++)
      if(AI_Arrary[2][j][i] == 0)  close_AI(i,j);
  
 
  int [][][]Gmap = new int [2][Y][X];
  for(int k=0;k<2;k++) for(int j=0;j<Y;j++) for(int i=0;i<X;i++) Gmap[k][j][i] = 0;
  for(int i=1;i<K;i++){
    int size = Frontline_close.get(i).size();
    int []arr = new int[size];
    for(int j=1;j<=size/10;j++){
      for(int a=0;a<10*j;a++) arr[a] = 1;
      for(int k=0;k<size;k++){
       int x = Frontline_close.get(i).get(k).get(0);
       int y = Frontline_close.get(i).get(k).get(1);
       if(arr[k] == 1) Gmap[0][y][x] = 1;
       else            Gmap[0][y][x] = 0;
      }
      for(int k=0;k<Frontline_opencell.get(i).size();k++){
        int x = Frontline_opencell.get(i).get(k).get(0);
        int y = Frontline_opencell.get(i).get(k).get(1);
        if(AI2_count_block(x,y,Gmap,0,1) == AI2_count_block(x,y,AI_Arrary,1,0)) Gmap[1][y][x] = Gmap[1][y][x] > 0 ? Gmap[1][y][x] : j;
      }
    }
  }

      
  
  
  for(int i=1;i<K;i++){
    int size = Frontline_close.get(i).size();
    int []arr = new int[size];
    for(int j=0;j<size;j++) arr[j] = 0;
    ai_count = 0;
    generateBinarySequence(size,arr,0,i,Gmap); //<>//
    for(int y=0;y<Y;y++)
      for(int x=0;x<X;x++)
        if(AI_Arrary[2][y][x] == i) if(ai_count > 0) AI2_Arrary[y][x] = (float)AI_Arrary[4][y][x] / (float)ai_count;
  }
  if(Pass != 3) running = false;
  /////////////////////////////////////////////////
  
  guess = true;
  for(int y=0;y<Y;y++){
    for(int x=0;x<X;x++){
      if(AI2_Arrary[y][x] == 1.0) {
        MAP[3][y][x] = 1; 
        guess = false;
      }
      else if(AI2_Arrary[y][x] == 0.0) {
        if(MAP[2][y][x] == 1 && MAP[3][y][x] == 0) {
          Touch(x,y);   
          guess = false;
        }
      }
    }
  }
  
  if(!guess) {
    running = false;
    AI2_Buttom = true; 
    return true;
  }
  AI2_Buttom = false; 
  running = false;
  return true;
}

int AI2_count_block(int x,int y,int arr[][][],int k,int num){
  int a = 0;
  for(int j = max(y-1,0);j <= min(y+1,Y-1);j++)
    for(int i = max(x-1,0); i <= min(x+1,X-1);i++)
      if(arr[k][j][i] == num) a++;
  return a;
}

void block_opencell(int x,int y,int k){  
  ArrayList<Integer> sublist = new ArrayList<Integer>();
  sublist.add(x);
  sublist.add(y);
  Frontline_opencell.get(k).add(sublist);
  AI_Arrary[3][y][x] = k;
  for(int j = max(y-2,0);j <= min(y+2,Y-1);j++)
      for(int i = max(x-2,0); i <= min(x+2,X-1);i++)
        if(AI_Arrary[3][j][i] == 0 && AI_Arrary[1][j][i] > 0) block_opencell(i,j,k);
}

void close_AI(int x,int y){
 for(int j = max(y-1,0);j <= min(y+1,Y-1);j++){
    for(int i = max(x-1,0); i <= min(x+1,X-1);i++){
      if(AI_Arrary[3][j][i] > 0) {
         AI_Arrary[2][y][x] = AI_Arrary[3][j][i];
         ArrayList<Integer> sublist = new ArrayList<Integer>();
         sublist.add(x);
         sublist.add(y);
         Frontline_close.get(AI_Arrary[3][j][i]).add(sublist);
         return;
      }
    }
  }
}
Boolean check_up(int arr[],int k,int n,int num,int Gmap[][][]){
  for(int i=0;i<n;i++){
     int x = Frontline_close.get(k).get(i).get(0);
     int y = Frontline_close.get(k).get(i).get(1);
     if(arr[i] == 1) AI_Arrary[1][y][x] = -2 ;
     else            AI_Arrary[1][y][x] = 0;
  }
  for(int i=0;i<Frontline_opencell.get(k).size();i++){
    int x = Frontline_opencell.get(k).get(i).get(0);
    int y = Frontline_opencell.get(k).get(i).get(1);
    if(Gmap[1][y][x] > 0 && Gmap[1][y][x] <= num/10) if(!(AI2_count_flag(x,y) == AI_Arrary[1][y][x])) return false;
  }
  return true;
}

void generateBinarySequence(int n, int arr[], int i,int k,int Gmap[][][]) {
    if(i < n){
      for(int j=i;j<n;j++) arr[j] = 0;
      if(i > 0 && i%10 == 0) {if(!check_up(arr,k,n,i,Gmap)) return;}
      else if(!putflag(arr,k,n,true)) return;
        arr[i] = 0;
        generateBinarySequence(n, arr, i+1, k, Gmap);
        arr[i] = 1;
        generateBinarySequence(n, arr, i+1, k, Gmap);
    }
    else {
      if(putflag(arr,k,n,false)){
        for(int y=0;y<Y;y++)
          for(int x=0;x<X;x++)
            if(AI_Arrary[1][y][x] == -2) AI_Arrary[4][y][x] ++;
        ai_count++;
      }
    }
}

Boolean putflag(int arr[],int k,int n,boolean pruning){
   for(int i=0;i<n;i++){
     int x = Frontline_close.get(k).get(i).get(0);
     int y = Frontline_close.get(k).get(i).get(1);
     if(arr[i] == 1) AI_Arrary[1][y][x] = -2 ; //<>//
     else            AI_Arrary[1][y][x] = 0;
   }
 if(pruning){
  for(int i=0;i<Frontline_opencell.get(k).size();i++){
    int x = Frontline_opencell.get(k).get(i).get(0);
    int y = Frontline_opencell.get(k).get(i).get(1);
    if(AI2_count_flag(x,y) > AI_Arrary[1][y][x])return false;
  }
 }
 else{
  for(int i=0;i<Frontline_opencell.get(k).size();i++){
    int x = Frontline_opencell.get(k).get(i).get(0);
    int y = Frontline_opencell.get(k).get(i).get(1);
    if(!(AI2_count_flag(x,y) == AI_Arrary[1][y][x]))return false;
  }
 }
  return true;
}

int AI2_count_flag(int x,int y){
  int a = 0;
  for(int j = max(y-1,0);j <= min(y+1,Y-1);j++)
    for(int i = max(x-1,0); i <= min(x+1,X-1);i++)
      if(AI_Arrary[1][j][i] == -2) a++;
  return a;
}


Boolean Frontline(int x,int y){
  for(int j = max(y-1,0);j <= min(y+1,Y-1);j++)
    for(int i = max(x-1,0); i <= min(x+1,X-1);i++)
      if(AI_Arrary[1][j][i] > 0) return true;
  return false;
}
