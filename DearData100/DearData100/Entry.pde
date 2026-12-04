class Entry {
  String dayLabel, category, var1, var2, var3, var4, var5, var6;
  int dayNum;
  float x, y;

  Entry(String dayLabel, int dayNum, String category, String v1, String v2, String v3, String v4, String v5, String v6) {
    this.dayLabel = dayLabel; this.dayNum = dayNum; this.category = category;
    this.var1 = v1; this.var2 = v2; this.var3 = v3; this.var4 = v4; this.var5 = v5; this.var6 = v6;
  }

  void setPos(float x, float y) { this.x = x; this.y = y; }
}
