void Setting(){
  TextMiddle("Setting",60,900,100);
  TextMiddle("Hidden timer",50,450,250);
  TextMiddle("No-guessing",50,450,350);
  TextMiddle("Flag color",50,450,450);
  TextMiddle("Mine color",50,450,550);
  ButtonRect("Return",50,900,700,250,70);
  ButtonRect("",50,1350,250,50,50);
  ButtonRect("",50,1350,350,50,50);
  for(int i=0;i<8;i++){
    for(int j=0;j<2;j++){
     fill(255*(i%2),255*((i%4)/2),255*(i/4));
     ButtonCircle_2(1095+i*75,450+j*100,50);
   }
 }
 if(SET[0] == 1) image(photo_Click,1325,225);
 if(SET[1] == 1) image(photo_Click,1325,325); 
  for(int j=2;j<4;j++)
    for(int i=0;i<8;i++)
      if(SET[j] == i) image(photo_Click,1070+i*75,225+j*100);
}

void SettingMouse(){
  if (mouseButton == LEFT){
    if(ButtonRect_M(1350,250,50,50))       SET[0] = Boolean_conversion(SET[0]);
    else if(ButtonRect_M(1350,350,50,50))  SET[1] = Boolean_conversion(SET[1]); 
    else if(ButtonRect_M(900,700,250,70))  GameStage = 0;    
    for(int i=0;i<8;i++)
      for(int j=0;j<2;j++)
        if(ButtonCircle_M(1095+i*75,450+j*100,50)) SET[j+2] = i;
  }
}
