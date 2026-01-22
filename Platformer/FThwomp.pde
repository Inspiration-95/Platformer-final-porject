class FThwomp extends FGameObject{
  
  boolean done;
  
  FThwomp(float x, float y){
    super();
    done=false;
    attachImage(thwomp0);
    setPosition(x+gridSize/2,y+gridSize/2);
    setWidth(2*gridSize);
    setHeight(2*gridSize);
    setName("thwomp");
    setStatic(true);
  }
  
  void act(){
    detect();
  }
  
  
  void detect(){
    if (!done && abs(player.getX()-getX())<gridSize*2 && player.getY()>getY()){
      done=true;
      setStatic(false);
      attachImage(thwomp1);
    }
  }
  
  boolean getDo(){
    return done;
  }
  
}
