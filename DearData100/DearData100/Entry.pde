class Entry {
  String dayLabel, category, var1, var2, var3, var4, var5, var6;
  int dayNum;
  float x, y;

  Entry(String dayLabel, int dayNum, String category, String v1, String v2, String v3, String v4, String v5, String v6) {
    this.dayLabel = dayLabel; this.dayNum = dayNum; this.category = category;
    this.var1 = v1; this.var2 = v2; this.var3 = v3; this.var4 = v4; this.var5 = v5; this.var6 = v6;
  }

  void setPos(float x, float y) { this.x = x; this.y = y; }
  void display(boolean visible, boolean hovered) {
    if (visible) drawGlyph(x, y, 255, hovered);
    else drawGlyph(x, y, 40, hovered);
  }

  void drawGlyph(float cx, float cy, float alpha, boolean hovered) {
    if (category.equals("Activity")) {
      fill(120, 120, 120, alpha); textAlign(RIGHT, BOTTOM); textSize(9); text(dayNum, cx - 22, cy - 20);
      if (hovered) strokeWeight(2.5); else strokeWeight(1.6);

      if (var1.equals("Gym")) {
        fill(192, 57, 43, alpha * 0.15); stroke(192, 57, 43, alpha);
        rectMode(CENTER); rect(cx, cy, 42, 42, 6); rectMode(CORNER);
      } else if (var1.equals("Outside")) {
        fill(26, 122, 138, alpha * 0.15); stroke(26, 122, 138, alpha);
        ellipse(cx, cy, 44, 44);
      } else {
        fill(112, 123, 134, alpha * 0.12); stroke(112, 123, 134, alpha);
        ellipse(cx, cy, 44, 44); noFill(); ellipse(cx, cy, 36, 36);
      }

      stroke(36, 41, 46, alpha * 0.6); noFill();
      if (var2.equals("Upper")) triangle(cx - 7, cy - 8, cx, cy - 15, cx + 7, cy - 8);
      else if (var2.equals("Lower")) { line(cx - 5, cy - 15, cx - 5, cy - 8); line(cx + 5, cy - 15, cx + 5, cy - 8); }
      else if (var2.equals("Cycle")) { line(cx - 7, cy - 15, cx + 7, cy - 8); line(cx - 7, cy - 8, cx + 7, cy - 15); }
      else if (var2.equals("Swim")) { arc(cx - 4, cy - 11, 8, 6, 0, PI); arc(cx + 4, cy - 11, 8, 6, 0, PI); }
      else if (var2.equals("Jog")) { line(cx - 7, cy - 9, cx - 2, cy - 14); line(cx + 2, cy - 9, cx + 7, cy - 14); }
      else if (var2.equals("Sick Day")) line(cx - 8, cy - 11, cx + 8, cy - 11);

      String badge = "";
      if (var3.contains("Chest")) badge = "C";
      else if (var3.contains("Back")) badge = "B";
      else if (var3.contains("Quads")) badge = "Q";
      else if (var3.contains("Hamstrings")) badge = "H";
      if (!badge.equals("")) {
        fill(192, 57, 43, alpha); noStroke(); ellipse(cx, cy - 22, 13, 13);
        fill(255, alpha); textAlign(CENTER, CENTER); textSize(8); text(badge, cx, cy - 22.5);
      }
    } else if (category.equals("Vibe")) {
      stroke(36, 41, 46, alpha * 0.75); strokeWeight(1.4); noFill();
      if (var4.equals("Heavy Metal")) {
        ellipse(cx, cy, 54, 54);
        line(cx - 21, cy - 21, cx - 26, cy - 26); line(cx + 21, cy - 21, cx + 26, cy - 26);
        line(cx - 21, cy + 21, cx - 26, cy + 26); line(cx + 21, cy + 21, cx + 26, cy + 26);
      } else if (var4.equals("Hard Style")) {
        ellipse(cx, cy, 54, 54);
        line(cx, cy - 24, cx, cy - 31); line(cx, cy + 24, cx, cy + 31);
        line(cx - 24, cy, cx - 31, cy); line(cx + 24, cy, cx + 31, cy);
      } else if (var4.equals("Bass Boosted")) { ellipse(cx, cy, 54, 54); ellipse(cx, cy, 62, 62); }
      else if (var4.equals("Rock")) quad(cx, cy - 31, cx + 31, cy, cx, cy + 31, cx - 31, cy);
      else if (var4.equals("White Girl Pop")) {
        ellipse(cx, cy, 54, 54); fill(26, 122, 138, alpha);
        ellipse(cx - 19, cy - 19, 4, 4); ellipse(cx + 19, cy - 19, 4, 4);
        ellipse(cx - 19, cy + 19, 4, 4); ellipse(cx + 19, cy + 19, 4, 4);
      } else if (var4.equals("Podcast")) {
        arc(cx, cy, 54, 54, 0.2, 1.3); arc(cx, cy, 54, 54, 1.8, 2.9);
        arc(cx, cy, 54, 54, 3.4, 4.5); arc(cx, cy, 54, 54, 5.0, 6.1);
      } else ellipse(cx, cy, 54, 54);

      if (var2.equals("Morning")) line(cx - 12, cy - 22, cx - 16, cy - 28);
      else if (var2.equals("Afternoon")) line(cx + 24, cy, cx + 31, cy);
      else if (var2.equals("Evening")) line(cx + 15, cy + 20, cx + 20, cy + 27);
      else if (var2.equals("Night")) line(cx - 15, cy + 20, cx - 20, cy + 27);
      else if (var2.equals("All Day")) line(cx - 24, cy, cx - 31, cy);
      if (var3.equals("Partner")) { fill(26, 122, 138, alpha); noStroke(); ellipse(cx + 23, cy - 23, 8, 8); }
    } else if (category.equals("Energy")) {
      float y1 = getEnergyY(var4); float y2 = getEnergyY(var5); float y3 = getEnergyY(var6);
      stroke(36, 41, 46, alpha * 0.9); strokeWeight(2);
      line(cx - 12, cy + y1, cx, cy + y2); line(cx, cy + y2, cx + 12, cy + y3);
      drawEnergyDot(cx - 12, cy + y1, var4, alpha); drawEnergyDot(cx, cy + y2, var5, alpha); drawEnergyDot(cx + 12, cy + y3, var6, alpha);

      int dots = 0;
      if (var2.contains("Low")) dots = 1; else if (var2.contains("Med")) dots = 2; else if (var2.contains("High")) dots = 3;
      float by = cy + 34;
      if (var3.contains("Far-1h")) by = cy + 39;
      if (var1.contains("Yes")) { noFill(); stroke(217, 119, 6, alpha); strokeWeight(1.3); quad(cx, by - 5, cx + 11, by, cx, by + 5, cx - 11, by); }
      noStroke(); fill(217, 119, 6, alpha);
      for (int i = 0; i < dots; i++) ellipse(cx + (i - (dots - 1) / 2.0) * 6, by, 4, 4);
    }
  }

  float getEnergyY(String s) { if (s.contains("High")) return -6; if (s.contains("Med")) return 2; return 10; }
  void drawEnergyDot(float dx, float dy, String s, float alpha) {
    if (s.contains("High")) fill(39, 138, 86, alpha); else if (s.contains("Low")) fill(192, 57, 43, alpha); else fill(217, 119, 6, alpha);
    noStroke(); ellipse(dx, dy, 5.5, 5.5);
  }
}
