class FPlayer extends FGameObject {
  
  int frame;
  int lives;
  boolean havedoll;
  
  FPlayer(){
    super();
    frame=0;
    lives=3;
    direction = R;
    havedoll=false;
    setPosition(100,30);
    setName("player");
    setRotatable(false);
    setFillColor(red);
  }
  
  void act(){
    handleInput();
    if (isTouching("spike")){
      setPosition(100,30);
      lives--;
      s2f.play();
    }
    if (isTouching("lava")){
      setPosition(100,30);
      lives--;
      s2f.play();
    }
    if (isTouching("hammer")){
      setPosition(100,30);
      lives--;
      s2f.play();
    }
    if (isTouching("thwomp")){
      setPosition(100,30);
      lives--;
      s2f.play();
    }
    if (isTouching("doll")){
      havedoll=true;
    }
    animate();
  }
  
  void animate(){
    if (frame >=action.length)frame=0;
    if (frameCount %5 ==0){
      if (direction == R){
        attachImage(action[frame]);
      }else if (direction ==L){
        attachImage(reverseImage(action[frame]));
      }
      frame++;
    }
  }
  
  void handleInput(){
    float vx = getVelocityX();
    float vy = getVelocityY();
    if (abs(vy) < 0.2){
      action = idle;
    }
    if (akey){
      setVelocity(-200,vy);
      action = run;
      direction = L;
    }
    if (dkey){
      setVelocity(200,vy);
      action = run;
      direction = R;
    }
    if (wkey){
      setVelocity(vx,-250);
    }
    if (abs(vy) > 0.1){
      action = jump;
    }
    if (isTouching("trampoline")){
      setVelocity(vx,-800);;
    }
  }

}
