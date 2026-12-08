void drawBackKey() {
  fill(ink); textAlign(LEFT, TOP); textSize(20);
  text("POSTCARD REVERSE // VISUAL LEGEND & SCAMPER", 35, 28);
  fill(muted); textSize(12);
  text("108 Entry Objects (36 Days x 3 Categories)  |  Click top-right button to flip back to chart", 35, 55);

  fill(252, 249, 241); stroke(rule); strokeWeight(1.5);
  rect(35, 85, 635, 675, 8);
  rect(690, 85, 515, 675, 8);

  fill(ink); textSize(15); text("VISUAL ENCODING KEY (DRAWN LIVE)", 55, 102);
  stroke(rule); line(55, 126, 650, 126);

  fill(redCol); textSize(13); text("1. ACTIVITY OBJECT (Row 1 of Day)", 55, 138);

  fill(192, 57, 43, 38); stroke(redCol); strokeWeight(1.6);
  rectMode(CENTER); rect(82, 185, 34, 34, 5); rectMode(CORNER);
  fill(ink); textSize(11); textAlign(LEFT, CENTER);
  text("Gym (Red Square)", 108, 185);

  fill(26, 122, 138, 38); stroke(tealCol); strokeWeight(1.6);
  ellipse(255, 185, 36, 36);
  fill(ink); text("Outside (Teal Circle)", 282, 185);

  fill(112, 123, 134, 30); stroke(112, 123, 134); strokeWeight(1.6);
  ellipse(445, 185, 36, 36); noFill(); ellipse(445, 185, 29, 29);
  fill(ink); text("Home / Rest (Double Ring)", 472, 185);

  textAlign(LEFT, TOP); fill(muted); textSize(11);
  text("Inner Icons:   Triangle = Upper   |   Bars = Lower   |   X = Cycle   |   Wave = Swim   |   Dash = Sick", 55, 218);

  fill(redCol); noStroke(); ellipse(65, 248, 15, 15);
  fill(255); textAlign(CENTER, CENTER); textSize(9); text("C", 65, 247.5);
  fill(ink); textAlign(LEFT, CENTER); textSize(11);
  text("Top Badge = Favourite Muscle Group:   C = Chest,   B = Back,   Q = Quads,   H = Hamstrings", 82, 248);

  stroke(rule); line(55, 272, 650, 272);

  textAlign(LEFT, TOP); fill(tealCol); textSize(13); text("2. VIBE OBJECT (Row 2 of Day)", 55, 284);

  float[] gx = {85, 235, 385, 535};
  String[] gNames = {"Heavy Metal", "Hard Style", "Bass Boosted", "Rock / Pop"};
  for (int i = 0; i < 4; i++) {
    float cx = gx[i]; float cy = 334;
    stroke(ink); strokeWeight(1.4); noFill();
    if (i == 0) {
      ellipse(cx, cy, 40, 40);
      line(cx - 15, cy - 15, cx - 20, cy - 20); line(cx + 15, cy - 15, cx + 20, cy - 20);
      line(cx - 15, cy + 15, cx - 20, cy + 20); line(cx + 15, cy + 15, cx + 20, cy + 20);
    } else if (i == 1) {
      ellipse(cx, cy, 40, 40);
      line(cx, cy - 18, cx, cy - 24); line(cx, cy + 18, cx, cy + 24);
      line(cx - 24, cy, cx - 31, cy); line(cx + 24, cy, cx + 31, cy);
    } else if (i == 2) {
      ellipse(cx, cy, 40, 40); ellipse(cx, cy, 47, 47);
    } else {
      quad(cx, cy - 23, cx + 23, cy, cx, cy + 23, cx - 23, cy);
    }
    fill(ink); textAlign(CENTER, TOP); textSize(10.5);
    text(gNames[i], cx, 362);
  }

  fill(tealCol); noStroke(); ellipse(65, 395, 9, 9);
  fill(ink); textAlign(LEFT, CENTER); textSize(11);
  text("Teal Orbit Dot = Partner Session (No dot = Solo)   |   Outer Clock Tick = Morning -> Night", 78, 395);

  stroke(rule); line(55, 418, 650, 418);

  textAlign(LEFT, TOP); fill(amberCol); textSize(13); text("3. ENERGY OBJECT (Row 3 of Day)", 55, 430);

  float ex = 95; float ey = 482;
  stroke(ink); strokeWeight(2);
  line(ex - 16, ey + 8, ex, ey - 8);
  line(ex, ey - 8, ex + 16, ey + 1);
  noStroke();
  fill(redCol); ellipse(ex - 16, ey + 8, 6, 6);
  fill(39, 138, 86); ellipse(ex, ey - 8, 6, 6);
  fill(amberCol); ellipse(ex + 16, ey + 1, 6, 6);

  fill(ink); textAlign(LEFT, CENTER); textSize(11);
  text("3-Point Pulse Line = Before -> Mid -> After Workout Energy\n(Green = High, Amber = Med, Red = Low)", 132, 480);

  float bx = 95; float by = 532;
  noFill(); stroke(amberCol); strokeWeight(1.4);
  quad(bx, by - 6, bx + 13, by, bx, by + 6, bx - 13, by);
  noStroke(); fill(amberCol);
  ellipse(bx - 6, by, 4.5, 4.5); ellipse(bx, by, 4.5, 4.5); ellipse(bx + 6, by, 4.5, 4.5);

  fill(ink); textAlign(LEFT, CENTER); textSize(11);
  text("Amber Dots = Caffeine (1-3)   |   Diamond Frame = Pre-Workout: Yes", 132, 532);
}
