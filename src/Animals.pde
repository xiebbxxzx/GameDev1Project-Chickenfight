
class Animal {
  float x = 170;
  float y = 430;
  float speed = 1;
  int health = 100;
  int damage = 20;
  boolean isDead = false;
  int lastAttackTime = 0;
  int attackCooldown = 1000;
  String type;
  Gif AniGif;

  Animal (float x, float y, String type) {
    this.x = x;
    this.y = y;
    this. type = type;
    this.speed = 0.4;
    this.health = 100;

    if (type.equals("chicken")) {
      AniGif = chickenGif;
    }
  }

  void display() {
    imageMode(CENTER);
    image(AniGif, x, y, 100, 100);
  }

  void move() {
    x += speed;
  }

  void takeDamage(int damage) {
    health -= damage;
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
