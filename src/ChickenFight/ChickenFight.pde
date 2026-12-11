import gifAnimation.*;
import processing.sound.*;

SoundFile bgmusic;

Gif avgdinoGif;
Gif shielddinoGif;
Gif chickenGif;
Gif buffChickenGif;

ArrayList<Animal> animals = new ArrayList<Animal>();
ArrayList<Dinosaur> enemies = new ArrayList<Dinosaur>();

HomeBase base;

int gameState = 0;
boolean musicOn = true;
int grain = 5;
int maxGrain = 10;
int grainTimer = 0;

int spawnTimer = 0;
int spawnInterval = 480;

int lastType = -1;
int repeatCount = 0;

void setup() {
  size(1000, 600);

  bgmusic = new SoundFile(this, "phbgmusic.mp3");
  bgmusic.loop();
  bgmusic.amp(0.3);

  avgdinoGif = new Gif(this, "avgdino.gif");
  avgdinoGif.loop();

  shielddinoGif = new Gif(this, "shielddino.gif");
  shielddinoGif.loop();

  chickenGif = new Gif(this, "chicken.gif");
  chickenGif.loop();

  buffChickenGif = new Gif (this, "buffChicken.gif");
  buffChickenGif.loop();

  base = new HomeBase();
}

void draw() {
  background(127);

  if (gameState == 0) {
    startScreen();
  } else if (gameState == 1) {
    game();
  } else if (gameState == 2) {
    conclusionScreen();
  } else if (gameState == 3) {
    settingsScreen();
  }
}

void game() {
  base.display();

  spawnTimer++;
  if (spawnTimer >= spawnInterval && enemies.size() < 5) {
    spawnRandomEnemy();
    spawnTimer = 0;
    spawnInterval = int(random(360, 600));
  }

  for (Animal a : animals) {
    a.fighting = false;
  }

  for (Dinosaur d : enemies) {
    d.fighting = false;
  }

  // NEW: Check each chicken against each dinosaur.
  for (Animal a : animals) {
    for (Dinosaur d : enemies) {
      if (!a.isDead && !d.isDead && d.checkCollision(a)) {
        a.fighting = true;
        d.fighting = true;

        if (a.canAttack()) {
          d.takeDamage(a.damage);
        }

        if (d.canAttack()) {
          a.takeDamage(d.damage);
        }
      }
    }
  }

  for (int i = animals.size() - 1; i >= 0; i--) {
    Animal a = animals.get(i);

    if (a.isDead || a.x > width + 50) {
      animals.remove(i);
    } else {
      if (!a.fighting) {
        a.move();
      }
      a.display();
    }
  }

  for (int i = enemies.size() - 1; i >= 0; i--) {
    Dinosaur d = enemies.get(i);

    if (!d.isDead && !d.fighting) {
      d.move();

      if (d.x <= 160) {
        if (d.type.equals("avg")) {
          base.takeDamage(5);
        } else {
          base.takeDamage(2);
        }
        d.isDead = true;
      }
    }

    if (d.isDead) {
      enemies.remove(i);
    } else {
      d.display();
    }
  }

  regenerateGrain();
  infoPanel();

  if (base.health <= 0) {
    gameState = 2;
  }
}

void spawnRandomEnemy() {
  int choice = int(random(2));

  if (repeatCount >= 2) {
    if (lastType == 0) {
      choice = 1;
    } else {
      choice = 0;
    }
  }

  if (choice == lastType) {
    repeatCount++;
  } else {
    repeatCount = 1;
  }

  lastType = choice;

  float spawnX = width + 50;
  float spawnY = 400;

  if (choice == 0) {
    enemies.add(new Dinosaur(spawnX, spawnY, "avg"));
  } else {
    enemies.add(new Dinosaur(spawnX, spawnY, "shield"));
  }
}

void mousePressed() {
  if (gameState == 0) {
    if (overButton(350, 250, 300, 60)) {
      resetGame();
      gameState = 1;
    } else if (overButton(350, 330, 300, 60)) {
      gameState = 3;
    }
  } else if (gameState == 3) {
    if (overButton(350, 250, 300, 60)) {
      musicOn = !musicOn;

      if (musicOn) {
        bgmusic.amp(0.3);
      } else {
        bgmusic.amp(0);
      }
    } else if (overButton(350, 330, 300, 60)) {
      gameState = 0;
    }
  } else if (gameState == 1) {
    if (overButton(270, 490, 220, 80) && grain >= 3) {
      animals.add(new Animal(100, 410, "chicken"));
      grain -= 3;
    } else if (overButton(510, 490, 220, 80) && grain >= 5) {
      animals.add(new Animal(100, 420, "buff"));
      grain -= 5;
    }
  } else if (gameState == 2) {
    if (overButton(350, 350, 300, 60)) {
      gameState = 0;
    }
  }
}

void resetGame() {
  animals.clear();
  enemies.clear();
  base = new HomeBase();

  grain = 5;
  grainTimer = millis();
  spawnTimer = 0;
  spawnInterval = 480;

  lastType = -1;
  repeatCount = 0;
}
