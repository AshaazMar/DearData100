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
    }
  }
}
