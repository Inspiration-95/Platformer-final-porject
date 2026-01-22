import processing.sound.*;

import fisica.*;
FWorld world;
color black=#000000;
color white=#FFFFFF;
color red=#ed1c24;
color blue=#00b7ef;
color green=#22b14c;
color brown=#9c5a3c;
color gray=#b4b4b4;
color purple=#6f3198;
color dr=#990030;
color yellow =#fff200;
color pink = #ffa3b1;
color rice=#fff9bd;
color orange=#ff7e00;
color dg=#464646;
color lp=#b5a5d5;
color lgr=#a8e61d;
PImage map1,map2, stone, spike, trampoline,treetrunk, treetop, ice, treeIntersect, treeLeft, treeRight, bridge, thwomp0,thwomp1,t1,t2,npc,doll;
int gridSize=30;
float zoom=1;
boolean upkey,downkey,leftkey,rightkey,wkey,akey,skey,dkey,qkey,ekey,spacekey;
FPlayer player;
SoundFile s1s,s2f;
ArrayList<FGameObject> terrain;
ArrayList<FGameObject> enemies;
PImage[] goomba;
PImage[] hammerbro;
PImage hammer;
PImage[] idle;
PImage[] jump;
PImage[] run;
PImage[] action;
PImage[] lav;
int mapn=1;

void setup(){
  size(600,600);
  Fisica.init(this);
  terrain= new ArrayList<FGameObject>();
  enemies= new ArrayList<FGameObject>();
  s1s = new SoundFile(this,"SUCCESS.wav");
  s2f = new SoundFile(this,"FAILURE.wav");
  map1 = loadImage("mp1.png");
  map2 = loadImage("mp2.png");
  stone = loadImage("stone.png");
  spike = loadImage("spike.png");
  trampoline = loadImage("trampoline.png");
  treetrunk = loadImage("treetrunk.png");
  treetop = loadImage("treetop.png");
  ice = loadImage("ice.png");
  treeIntersect = loadImage("tree_intersect.png");
  treeLeft = loadImage("treetop_l.png");
  treeRight = loadImage("treetop_r.png");
  bridge = loadImage("bridge_center.png");
  t1 = loadImage("t1.png");
  t2 = loadImage("t2.png");
  npc= loadImage("npc.png");
  doll= loadImage("doll.png");
  idle = new PImage[2];
  idle[0] = loadImage("idle0.png");
  idle[1] = loadImage("idle1.png");
  
  jump = new PImage[1];
  jump[0] = loadImage("jump0.png");
  
  run= new PImage[3];
  run[0] = loadImage("runright0.png");
  run[1] = loadImage("runright1.png");
  run[2] = loadImage("runright2.png");
  action = idle;
  
  lav = new PImage[6];
  lav[0] = loadImage("lava0.png");
  lav[1] = loadImage("lava1.png");
  lav[2] = loadImage("lava2.png");
  lav[3] = loadImage("lava3.png");
  lav[4] = loadImage("lava4.png");
  lav[5] = loadImage("lava5.png");
  
  goomba = new PImage[2];
  goomba[0] = loadImage("goomba0.png");
  goomba[1] = loadImage("goomba1.png");
  goomba[0].resize(gridSize,gridSize);
  goomba[1].resize(gridSize,gridSize);


  hammerbro = new PImage[2];
  hammerbro[0] = loadImage("hammerbro0.png");
  hammerbro[1] = loadImage("hammerbro1.png");

  hammer = loadImage("hammer.png");
  
  thwomp0 = loadImage("thwomp0.png");
  thwomp1 = loadImage("thwomp1.png");
  loadWorld(map1);
  loadPlayer();
}

void loadWorld(PImage img){
  terrain.clear();
  enemies.clear();
  world = new FWorld(-2000,-2000,2000,2000);
  world.setGravity(0,900);
  for (int y = 0;y<img.height;y++){
    for (int x = 0;x<img.width;x++){
      color c = img.get(x,y);
      color s = img.get(x,y+1);
      color w = img.get(x-1,y);
      color e = img.get(x+1,y);
      FBox b=new FBox(gridSize,gridSize);
      b.setPosition(x*gridSize,y*gridSize);
      b.setStatic(true);
      if (c==black){
        b.attachImage(stone);
        b.setFriction(10);
        b.setName("stone");
        world.add(b);
      }else if (c==rice){
        b.attachImage(stone);
        b.setFriction(10);
        b.setName("wall");
        world.add(b);
      }else if (c==blue){
        ice.resize(gridSize,gridSize);
        b.attachImage(ice);
        b.setFriction(0);
        b.setName("ice");
        world.add(b);
      }else if (c==purple){
        b.attachImage(trampoline);
        b.setFriction(5);
        b.setName("trampoline");
        world.add(b);
      }else if (c==gray){
        b.attachImage(spike);
        b.setFriction(20);
        b.setName("spike");
        world.add(b);
      }else if (c==brown){
        b.attachImage(treetrunk);
        b.setSensor(true);
        b.setName("treetrunk");
        world.add(b);
      }else if (c==green){
        if (s==brown){
          b.attachImage(treeIntersect);
          b.setFriction(10);
          b.setName("treeIntersect");
          world.add(b);
        }else{
          if (e!=green){
            b.attachImage(treeRight);
            b.setFriction(10);
            b.setName("treeRight");
            world.add(b);
          }else if (w!=green){
            b.attachImage(treeLeft);
            b.setFriction(10);
            b.setName("treeLeft");
            world.add(b);
          }else{
            b.attachImage(treetop);
            b.setFriction(10);
            b.setName("treetop");
            world.add(b);
          }
        }
      }else if (c == dr){
        FBridge br = new FBridge(x*gridSize,y*gridSize);
        terrain.add(br);
        world.add(br);
      }else if (c == red){
        FLava lv = new FLava(x*gridSize,y*gridSize);
        terrain.add(lv);
        world.add(lv);
      }else if (c == orange){
        FGoomba gmb = new FGoomba(x*gridSize,y*gridSize);
        enemies.add(gmb);
        world.add(gmb);
      }else if (c == pink){
        FHammerbro hmb = new FHammerbro(x*gridSize,y*gridSize);
        enemies.add(hmb);
        world.add(hmb);
      }else if (c == dg && s==dg && e==dg){
        FThwomp twp = new FThwomp(x*gridSize,y*gridSize);
        enemies.add(twp);
        world.add(twp);
      }else if (c == yellow){
        Fnpc n= new Fnpc(x*gridSize,y*gridSize);
        terrain.add(n);
        world.add(n);
      }else if (c == lp){
        Ftalk t= new Ftalk(x*gridSize,y*gridSize);
        terrain.add(t);
        world.add(t);
      }else if (c == lgr){
        Fdoll d= new Fdoll(x*gridSize,y*gridSize);
        terrain.add(d);
        world.add(d);
      }
    }
  }
}

void loadPlayer(){
  player = new FPlayer();
  world.add(player);
  
}
  
void draw(){
  background(#c4f3ff);
  drawWorld();
  actWorld();
  if (mapn==3){
    background(black);
  }
}

void actWorld(){
  player.act();
  for (int i=0;i<terrain.size();i++){
    FGameObject t = terrain.get(i);
    t.act();
  }
  for (int i=0;i<enemies.size();i++){
    FGameObject e = enemies.get(i);
    e.act();
  }
}

void drawWorld(){
  pushMatrix();
  translate(-player.getX()*zoom+width/2,-player.getY()*zoom+height/2);
  scale(zoom);
  world.step();
  world.draw();
  popMatrix();
}

void keyReleased(){
  if (key =='S' || key =='s') skey=false;
  if (key =='W' || key =='w') wkey=false;
  if (key =='A' || key =='a') akey=false;
  if (key =='D' || key =='d') dkey=false;
  if (key =='Q' || key =='q') qkey=false;
  if (key =='E' || key =='e') ekey=false;
  if (key ==' ') spacekey=false;
  if (keyCode == DOWN) downkey=false;
  if (keyCode == UP) upkey=false;
  if (keyCode == LEFT) leftkey=false;
  if (keyCode == RIGHT) rightkey=false;
}

void keyPressed(){
  if (key =='S' || key =='s') skey=true;
  if (key =='W' || key =='w') wkey=true;
  if (key =='A' || key =='a') akey=true;
  if (key =='D' || key =='d') dkey=true;
  if (key =='Q' || key =='q') qkey=true;
  if (key =='E' || key =='e') ekey=true;
  if (key ==' ') spacekey=true;
  if (keyCode == DOWN) downkey=true;
  if (keyCode == UP) upkey=true;
  if (keyCode == LEFT) leftkey=true;
  if (keyCode == RIGHT) rightkey=true;
}
