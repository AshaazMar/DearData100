Table table;
Entry[] entries;
int totalDays = 0;

color paper = color(247, 243, 232);
color ink = color(36, 41, 46);
color muted = color(120, 120, 120);
color rule = color(214, 207, 190);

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
}

void draw() {
  background(paper); noFill(); stroke(rule); strokeWeight(1.5);
  rect(15, 15, width - 30, height - 30, 8);

  fill(ink); textAlign(LEFT, TOP); textSize(20);
  text("DEAR DATA 100 // SONIC HYPERTROPHY", 35, 28);
  fill(muted); textSize(12);
  text(totalDays + " Days  |  " + entries.length + " Entry Objects Loaded", 35, 55);
}
