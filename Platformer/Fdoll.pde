class Fdoll extends FGameObject{
  
  Fdoll(float x, float y){
    super();
    setPosition(x,y);
    setName("doll");
    attachImage(doll);
    setStatic(true);
  }
  
  void act(){
    pt();
  }
  
  void pt(){
    if (isTouching("player")){
      s1s.play();
      world.remove(this);
      terrain.remove(this);
      player.havedoll=true;
    }
  }
}
