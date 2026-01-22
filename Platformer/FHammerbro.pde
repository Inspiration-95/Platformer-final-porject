class FHammerbro extends FGameObject {
    float time = 30;
    int direction = L;
    int frame = 0;
    int speed=50;


    FHammerbro(float x, float y) {
        super();
        frame=0;
        setPosition(x, y);
        setName("hammerbro");
        setRotatable(false);
        setStatic(false); 
    }

    void act() {
        animate();
        hammer();
        collide();
        move();
    }

    void animate() {
      if (frame>=hammerbro.length) frame=0;
      if (frameCount %5==0){
        if (direction==R) attachImage(hammerbro[frame]);
        if (direction==L) attachImage(reverseImage(hammerbro[frame]));
        frame++;
      }
    }

    void hammer() {
        time -= 1;
        if (time <= 0) {
            time =30; 
            Hammer b = new Hammer(getX(), getY() - gridSize, direction);
            world.add(b);
        }
    }
    
    void move(){
      float vy=getVelocityY();
      setVelocity(speed*direction,vy);
    }
  
    void collide() {
      if (isTouching("wall")){
        direction*=-1;
        setPosition(getX()+direction,getY());
      }
    }
}

class Hammer extends FGameObject {
    int lifeSpan = 300; 

    Hammer(float x, float y, int direction) {
        super();
        attachImage(hammer);
        setName("hammer");
        setPosition(x, y);
        setVelocity(direction * 200, -500); 
        setAngularVelocity(10);
        setSensor(true);
    }

    void act() {
        if (lifeSpan <= 0) {
            world.remove(this);
        } else {
            lifeSpan--;
            if (isTouching("player")) {
                player.lives--;
                world.remove(this);
            } else if (isTouching("stone") || isTouching("wall")) {
                world.remove(this);
            }
        }
    }
}
