Table table;
Entry[] entries;
int totalDays = 0;

String[] daysOfWeek = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"};
String[] dayLabels = {"MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"};
String[] filters = {"ALL", "GYM", "OUTSIDE", "SICK", "PRE-WORKOUT"};
String activeFilter = "ALL";
boolean flipped = false;
int hoveredDay = -1;

color paper = color(247, 243, 232);
color ink = color(36, 41, 46);
color muted = color(120, 120, 120);
color rule = color(214, 207, 190);
color redCol = color(192, 57, 43);
color tealCol = color(26, 122, 138);
color amberCol = color(217, 119, 6);

void setup() {
  size(1240, 800);
  table = loadTable("data.csv", "header");
  int rows = table.getRowCount();
  entries = new Entry[rows];
  totalDays = rows / 3;

  for (int i = 0; i < rows; i++) {
    TableRow r = table.getRow(i);
    entries[i] = new Entry(r.getString("Day"), (i / 3) + 1, r.getString("Category"), r.getString("Var 1"), r.getString("Var 2"), r.getString("Var 3"), r.getString("Var 4"), r.getString("Var 5"), r.getString("Var 6"));
  }

  int[] colCounts = new int[7];
  for (int d = 0; d < totalDays; d++) {
    int col = getDayColumn(entries[d * 3 + 1].var1);
    int slot = colCounts[col]++;
    float x = 90 + col * 130;
    float y = 185 + slot * 105;
    entries[d * 3].setPos(x, y); entries[d * 3 + 1].setPos(x, y); entries[d * 3 + 2].setPos(x, y);
  }
}

void draw() {
  background(paper); noFill(); stroke(rule); strokeWeight(1.5);
  rect(15, 15, width - 30, height - 30, 8);
  if (flipped) drawBackKey();
  else drawFrontPostcard();
  drawFlipButton();
}

void drawFlipButton() {
  fill(ink); noStroke();
  rect(775, 28, 140, 28, 14);
  fill(paper); textAlign(CENTER, CENTER); textSize(11);
  if (flipped) text("BACK TO CHART", 845, 41);
  else text("VIEW KEY & SCAMPER", 845, 41);
}

void drawFrontPostcard() {
  fill(ink); textAlign(LEFT, TOP); textSize(20); text("DEAR DATA 100 // SONIC HYPERTROPHY", 35, 28);
  fill(muted); textSize(12); text("36 Days  |  " + entries.length + " Entry Objects  |  Hover a glyph to inspect", 35, 55);

  float bx = 35;
  for (int i = 0; i < filters.length; i++) {
    String f = filters[i];
    textSize(11); float bw = textWidth(f) + 20;
    if (activeFilter.equals(f)) { fill(ink); stroke(ink); } else { fill(paper); stroke(rule); }
    rect(bx, 82, bw, 24, 12);
    if (activeFilter.equals(f)) fill(paper); else fill(ink);
    textAlign(CENTER, CENTER); text(f, bx + bw / 2, 93);
    bx += bw + 8;
  }

  for (int c = 0; c < 7; c++) {
    float x = 90 + c * 130;
    stroke(rule); line(x, 140, x, 750);
    fill(ink); textAlign(CENTER, CENTER); textSize(11); text(dayLabels[c], x, 128);
  }

  hoveredDay = -1;
  for (int d = 0; d < totalDays; d++) if (dist(mouseX, mouseY, entries[d * 3].x, entries[d * 3].y) < 30) hoveredDay = d;

  for (int d = 0; d < totalDays - 1; d++) {
    Entry a = entries[d * 3]; Entry b = entries[(d + 1) * 3];
    if (d == hoveredDay || d + 1 == hoveredDay) { stroke(redCol); strokeWeight(2.2); }
    else { stroke(150, 144, 130, 100); strokeWeight(1.1); }
    if (a.x < b.x) line(a.x, a.y, b.x, b.y);
    else {
      float midY = a.y + 52;
      line(a.x, a.y, a.x, midY); line(a.x, midY, b.x, midY); line(b.x, midY, b.x, b.y);
    }
  }

  for (int i = 0; i < entries.length; i++) entries[i].display(matchesFilter(i / 3), (i / 3) == hoveredDay);
  drawSidePanel();
}

void drawSidePanel() {
  float px = 935;
  fill(252, 249, 241); stroke(rule); rect(px, 35, 275, 730, 8);

  if (hoveredDay >= 0) {
    int base = hoveredDay * 3;
    Entry act = entries[base]; Entry vibe = entries[base + 1]; Entry eng = entries[base + 2];
    fill(ink); textAlign(LEFT, TOP); textSize(16); text(act.dayLabel, px + 18, 52);
    fill(redCol); textSize(11); text("Rows " + (base + 1) + " - " + (base + 3) + " of " + entries.length, px + 18, 75);

    act.drawGlyph(px + 137, 155, 255, false); vibe.drawGlyph(px + 137, 155, 255, false); eng.drawGlyph(px + 137, 155, 255, false);

    fill(redCol); textSize(11); text("ACTIVITY", px + 18, 225);
    fill(ink); textSize(12); text(act.var1 + " - " + act.var2 + "\n" + act.var3, px + 18, 243);
    fill(tealCol); textSize(11); text("VIBE", px + 18, 305);
    fill(ink); textSize(12); text(vibe.var1 + " (" + vibe.var2 + ")\n" + vibe.var3 + " | " + vibe.var4, px + 18, 323);
    fill(amberCol); textSize(11); text("ENERGY", px + 18, 385);
    fill(ink); textSize(12); text(eng.var1 + "\n" + eng.var2 + " (" + eng.var3 + ")\n" + eng.var4 + "\n" + eng.var5 + "\n" + eng.var6, px + 18, 403);
  } else {
    fill(ink); textAlign(LEFT, TOP); textSize(15); text("HOW TO READ", px + 18, 52);
    fill(muted); textSize(12);
    text("Hover any glyph to inspect its\n3 CSV rows.\n\nSHAPE = Activity\nSquare: Gym | Circle: Outside\nDouble Ring: Home\nLetter: Fav Muscle (C/B/Q/H)\n\nRING = Vibe\nStyle: Music genre\nTeal dot: Partner\nTick: Time of day\n\nLINE & DOTS = Energy\n3-point line: Before/Mid/After\nAmber dots: Caffeine (0-3)\nDiamond: Pre-Workout", px + 18, 85);
  }
}

boolean matchesFilter(int d) {
  if (activeFilter.equals("GYM")) return entries[d * 3].var1.equals("Gym");
  if (activeFilter.equals("OUTSIDE")) return entries[d * 3].var1.equals("Outside");
  if (activeFilter.equals("SICK")) return entries[d * 3].var2.equals("Sick Day");
  if (activeFilter.equals("PRE-WORKOUT")) return entries[d * 3 + 2].var1.contains("Yes");
  return true;
}

void mousePressed() {
  if (mouseX >= 775 && mouseX <= 915 && mouseY >= 28 && mouseY <= 56) {
    flipped = !flipped;
    return;
  }
  if (!flipped) {
    float bx = 35;
    for (int i = 0; i < filters.length; i++) {
      textSize(11); float bw = textWidth(filters[i]) + 20;
      if (mouseX >= bx && mouseX <= bx + bw && mouseY >= 82 && mouseY <= 106) activeFilter = filters[i];
      bx += bw + 8;
    }
  }
}

int getDayColumn(String dayName) {
  for (int i = 0; i < daysOfWeek.length; i++) if (daysOfWeek[i].equalsIgnoreCase(dayName)) return i;
  return 0;
}
