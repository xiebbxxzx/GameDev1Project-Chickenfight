void startScreen() {
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(50);
  text("Chickenfight", width/2, 150);

  button(350, 250, 300, 60, "Click to Start");
  button(350, 330, 300, 60, "Settings");
}

void conclusionScreen() {
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(50);
  text("Game Over", width/2, 150);

  textSize(25);
  text("Remaining Grain: " + grain, width/2, 250);

  button(350, 350, 300, 60, "Main Menu");
}

void settingsScreen() {
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(50);
  text("Settings", width/2, 150);

  if (musicOn) {
    button(350, 250, 300, 60, "Music: On");
  } else {
    button(350, 250, 300, 60, "Music: Off");
  }

  button(350, 330, 300, 60, "Back");
}

void button(int x, int y, int w, int h, String label) {
  stroke(0);
  fill(180);
  rect(x, y, w, h);

  fill(0);
  textAlign(CENTER, CENTER);
  textSize(20);
  text(label, x + w/2, y + h/2);
}

boolean overButton(int x, int y, int w, int h) {
  return mouseX > x && mouseX < x + w &&
    mouseY > y && mouseY < y + h;
}
