
void infoPanel() {
  fill(0);
  textAlign(LEFT, CENTER);
  textSize(25);
  text("Grain: " + grain + "/" + maxGrain, 20, 30);

  button(400, 490, 200, 80, "Chicken: 3 Grain");
}

void regenerateGrain() {
  if (millis() - grainTimer >= 2000) {
    if (grain < maxGrain) {
      grain++;
    }

    grainTimer = millis();
  }
}
