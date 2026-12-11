// Joyce Xie
class Dinosaur {

  // Member variables
  float x, y;
  float w, h;
  float imgW, imgH;
  float speed;
  int health;
  String type;
  boolean isDead;
  boolean fighting = false;
  PImage frozenFrame;
  int freezeUntil = 0;
  int damage = 20;
  int lastAttackTime = 0;
  int attackCooldown = 1000;
  Gif dinoGif;


  // Constructor
  Dinosaur(float x, float y, String type) {
    this.x = x;
    this.y = y;
    this.type = type;
    this.isDead = false;

    if (type.equals("avg")) {
      this.dinoGif = avgdinoGif;
      this.w = 50;
      this.h = 50;
      this.imgW = 100;
      this.imgH = 200;
      this.speed = 0.6;
      this.health = 100;
    } else if (type.equals("shield")) {
      this.dinoGif = shielddinoGif;
      this.w = 60;
      this.h = 60;
      this.imgW = 160;
      this.imgH = 140;
      this.speed = 0.3;
      this.health = 200;
    }
  }

  // Member methods
  void display() {
    imageMode(CENTER);

    if (millis() < freezeUntil) {
      image(frozenFrame, x, y, imgW, imgH);
    } else {
      image(dinoGif, x, y, imgW, imgH);
    }
  }

  void move() {
    x -= speed;

    if (x < -100) {
      isDead = true;
    }
  }

  void takeDamage(int damage) {
    health -= damage;
    frozenFrame = dinoGif.get();
    freezeUntil = millis() + 200;
    

    if (health <= 0) {
      isDead = true;
    }
  }

  boolean checkCollision(Animal a) {
    float distance = abs(x - a.x);

    if (distance <= 50) {
      return true;
    }
    return false;
  }

  boolean canAttack() {
    if (millis() - lastAttackTime >= attackCooldown) {
      lastAttackTime = millis();
      return true;
    }
    return false;
  }
}
