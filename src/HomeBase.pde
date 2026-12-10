
class HomeBase {
  int health = 100;
  float x = 85;
  float y = 355;
  PImage base;

  //Constructor
  HomeBase() {
    base = loadImage("Animalspawn.png");
  }

  void display() {
    fill(150, 100, 50);
    imageMode(CENTER);
    image(base, x, y, 200, 200);

    fill(0);
    textAlign(CENTER, CENTER);
    textSize(20);
    text(health + "/100", 100, 310);
  }

  void takeDamage(int damage) {
    health -= damage;

    if (health < 0) {
      health = 0;
    }
  }
}
