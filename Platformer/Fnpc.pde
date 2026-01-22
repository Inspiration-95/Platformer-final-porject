class Fnpc extends FGameObject{
  
  Fnpc(float x, float y){
    super();
    setPosition(x,y);
    setName("npc");
    attachImage(npc);
    setStatic(true);
  }
  
  void act(){
    dollt();
  }
  
  void dollt(){
    if (player.havedoll && isTouching("player")){
      if (mapn==1){
        loadWorld(map2);
        mapn=2;
        loadPlayer();
        s1s.play();
      }else{
        mapn=3;
        s1s.play();
      }
    }
  }
}
