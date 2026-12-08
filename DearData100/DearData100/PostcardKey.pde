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

  stroke(rule); line(55, 560, 650, 560);

  textAlign(LEFT, TOP); fill(ink); textSize(13); text("4. OOP & DATASET ARCHITECTURE", 55, 572);
  fill(muted); textSize(11.5);
  text("- 36 Days tracked (Oct 23 - Nov 27) x 3 rows per day = 108 Entry objects\n" +
       "- Breakdown: 19 Gym sessions, 13 Outside sessions, 4 Home / Sick Days\n" +
       "- Each CSV row is instantiated in setup() as an Entry object storing its own\n" +
       "  variables (var1-var6) and coordinates (x, y), and renders itself via display().", 55, 596, 595, 145);

  fill(ink); textSize(15); text("SCAMPER DESIGN METHODOLOGY", 710, 102);
  stroke(rule); line(710, 126, 1185, 126);

  String[] letters = {"S", "C", "A", "M", "P", "E", "R"};
  String[] titles = {
    "SUBSTITUTE",
    "COMBINE",
    "ADAPT",
    "MAGNIFY",
    "PUT TO OTHER USE",
    "ELIMINATE",
    "REARRANGE"
  };
  String[] descs = {
    "Replaced raw CSV numbers and words with visual primitives: squares, circles, music rings, and pulse lines.",
    "Merged 3 separate rows per day (Activity, Vibe, Energy) onto one coordinate so 3 Entry objects form 1 glyph.",
    "Adapted Lupi & Posavec's two-sided Dear Data postcard format into an interactive Processing sketch.",
    "Highlighted Before -> Mid -> After energy shifts as high-contrast colored spikes and hover path links.",
    "Repurposed a standard gym and caffeine log into a personal music, mood, and burnout self-portrait.",
    "Stripped cluttered text labels off the front canvas so patterns stand out; raw data appears on hover.",
    "Reorganized a linear 36-day table into 7 weekday columns (MON-SUN) linked by a timeline thread."
  };

  float sy = 140;
  for (int i = 0; i < 7; i++) {
    fill(ink); noStroke();
    rect(710, sy + 2, 24, 24, 5);
    fill(paper); textAlign(CENTER, CENTER); textSize(12);
    text(letters[i], 722, sy + 13);

    fill(redCol); textAlign(LEFT, TOP); textSize(12);
    text(titles[i], 744, sy + 1);
    fill(ink); textSize(11.5);
    text(descs[i], 744, sy + 18, 440, 56);

    sy += 86;
  }
}
