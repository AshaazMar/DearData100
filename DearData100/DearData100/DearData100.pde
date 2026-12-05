Table table;
Entry[] entries;
int totalDays = 0;

String[] daysOfWeek = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"};
String[] dayLabels = {"MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"};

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

  fill(ink); textAlign(LEFT, TOP); textSize(20);
  text("DEAR DATA 100 // SONIC HYPERTROPHY", 35, 28);
  fill(muted); textSize(12);
  text("36 Days  |  " + entries.length + " Entry Objects", 35, 55);

  for (int c = 0; c < 7; c++) {
    float x = 90 + c * 130;
    stroke(rule); line(x, 140, x, 750);
    fill(ink); textAlign(CENTER, CENTER); textSize(11); text(dayLabels[c], x, 128);
  }

  for (int i = 0; i < entries.length; i++) entries[i].display(true, false);
}

int getDayColumn(String dayName) {
  for (int i = 0; i < daysOfWeek.length; i++) if (daysOfWeek[i].equalsIgnoreCase(dayName)) return i;
  return 0;
}
