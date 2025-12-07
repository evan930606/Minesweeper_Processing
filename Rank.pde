void Rank(){
  int [] score = new int [4];
  score_count(score);
  quick_sort(0,3,score);
  Execute_once = 0;
}

void score_count(int arr[]){
  for(int i=0;i<4;i++){
    switch(REC.get(i).get("Pass")){
      case 1 :
        arr[i] = 10000 + (int)(((float)REC.get(i).get("3BV")/((float)REC.get(i).get("Time")))*1000000);
        break;
      case 2 :
        arr[i] = REC.get(i).get("Click");
        break;
      case 3 :
        arr[i] = 1;
        break;
      default:
        arr[i] = 0;
        break;
    }
  }
}

void quick_sort(int first,int end,int arr[]){
  if(first < end){
    int i = first , j = end ;
    while(i != j){
      while(i < j && arr[first] >= arr[j]) j--;
      while(i < j && arr[first] <= arr[i]) i++;
      change(i,j,arr);
    }
    change(first,i,arr);
    quick_sort(first,i-1,arr);
    quick_sort(i+1,end,arr);
  }
}

void change(int i,int j,int arr[]){
  if(I == i) I = j;
  else if(I == j) I = i;
  int temp = arr[i]; arr[i] = arr[j]; arr[j] = temp;
  Hash_change(i,j);
  ArrayList_change(MineRecord,i,j);
  ArrayList_change(ClickRecord,i,j);
  ArrayList_change(FlagRecord,i,j);
}

void Hash_change(int i,int j){
  HashMap<String,Integer> temp = REC.get(i);
  REC.set(i,REC.get(j));
  REC.set(j,temp);
}

void ArrayList_change(ArrayList<ArrayList<ArrayList <Integer>>> list, int i, int j) {
    ArrayList<ArrayList <Integer>> temp = list.get(i);
    list.set(i, list.get(j));
    list.set(j, temp);
}
