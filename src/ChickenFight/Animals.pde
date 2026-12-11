
class Animal {
  float x = 170;
  float y = 430;
  float speed = 1;
  float Size = 100;
  int health = 100;
  int damage = 20;
  boolean isDead = false;
  boolean fighting = false;
  PImage frozenFrame;
  int freezeUntil = 0;
  int lastAttackTime = 0;
  int attackCooldown = 1000;
  String type;
  Gif AniGif;

  Animal (float x, float y, String type) {
    this.x = x;
    this.y = y;
    this. type = type;
    this.speed = 0.4;
    this.health = 50;

    if (type.equals("chicken")) {
      AniGif = chickenGif;
      health = 40;
      damage = 25;
      speed = 0.4;
    } else if (type.equals("buff")) {
      AniGif = buffChickenGif;
      health = 80;
      damage = 50;
      speed = 0.25;
      Size = 150;
    }
  }

  void display() {
    imageMode(CENTER);

    float drawY = y - (Size - 140) / 2;

    if (millis() < freezeUntil) {
      image(frozenFrame, x, drawY, Size, Size);
    } else {
      image(AniGif, x, drawY, Size, Size);
    }
  }

  void move() {
    x += speed;
  }

  void takeDamage(int damage) {
    health -= damage;
    frozenFrame = AniGif.get();
    freezeUntil = millis() + 200;
    x -= 15;

    if (health <= 0) {
      isDead = true;
    }
  }

  boolean canAttack() {
    if (millis() - lastAttackTime >= attackCooldown) {
      lastAttackTime = millis();
      return true;
    }
    return false;
  }
}
