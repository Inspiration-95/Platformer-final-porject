class FLava extends FGameObject{
  
  int frame;
  
  FLava(float x, float y){
    super();
    frame=0;
    setPosition(x,y);
    setName("lava");
    setStatic(true);
  }
  
  void act(){
    animate();
  }
  
  void animate(){
    if (frame >=lav.length)frame=0;
    if (frameCount %5 ==0){
      attachImage(lav[frame]);
      frame++;
    }
  }
}
