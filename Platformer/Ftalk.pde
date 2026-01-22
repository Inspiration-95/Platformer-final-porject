class Ftalk extends FGameObject{
  
  Ftalk(float x, float y){
    super();
    setPosition(x,y);
    setName("talk");
    attachImage(t1);
    setStatic(true);
    setSensor(true);
  }
  
  void act(){
    img();
  }
  
  void img(){
    if (player.havedoll){
      attachImage(t2);
    }
  }
}
