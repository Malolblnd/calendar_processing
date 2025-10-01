String[] groupes11 = {"G1", "G1.1", "CM", "DS", "TP noté", "TOEIC", "", "GTP1", "entretiens individuels", "M", "M.1", "G1 ang", "entretiens", "présentations"};
String[] groupes12 = {"G1", "G1.2", "CM", "DS", "TP noté", "TOEIC", "", "GTP1", "entretiens individuels", "M", "M.2", "G1 ang", "entretiens", "présentations"};
String[] groupes1 = {"G1", "G1.2+G1.1", "CM", "DS", "TP noté", "TOEIC", "", "GTP1", "entretiens individuels", "M", "M.1", "M.2", "G1 ang", "entretiens", "présentations"};
String[] groupes2 = {"G2", "G2.1+G2.2", "CM", "DS", "TP noté", "TOEIC", "", "GTP2", "entretiens individuels", "W", "W.1", "G1 ang", "entretiens", "présentations"};
String[] groupes21 = {"G1", "G2.1", "CM", "DS", "TP noté", "TOEIC", "", "GTP1", "entretiens individuels", "W", "W.2", "G1 ang", "entretiens", "présentations"};
String[] groupes22 = {"G3", "G2.2", "G3.1", "CM", "DS", "TP noté", "", "présentations"};
String[] groupes31= {"G3", "G3.1", "CM", "DS", "TP noté", "", "présentations"};
String[] groupes32={"G3", "G3.2", "CM", "DS", "TP noté", "", "présentations"};
String[] groupes3={"G3", "G3.2", "G3.1", "CM", "DS", "TP noté", "", "présentations"};
void drawWeek(String groupe1, String mois, String jour, Creneau []affiche) {
  int xStart = 50;
  int yStart = 100;
  int maxDayHeight = 900;
  int dayWidth = 350;
  int hourHeight = maxDayHeight / 13;
  for (int i = 0; i < 5; i++) {
    noFill();
    rect(xStart + i * dayWidth, yStart, dayWidth, maxDayHeight);
  }
  textSize(40);
  text("LUNDI", xStart+50 + 0 * dayWidth, yStart-5);
  text("MARDI", xStart+50 + 1 * dayWidth, yStart-5);
  text("MERCREDI", xStart+50 + 2 * dayWidth, yStart-5);
  text("JEUDI", xStart+50 + 3 * dayWidth, yStart-5);
  text("VENDREDI", xStart+50 + 4 * dayWidth, yStart-5);
  textSize(12);
  for (int i = 0; i < affiche.length; i++) {
    Creneau c=affiche[i];
    if ((c.GROUPE.equals(groupe1) || c.GROUPE.equals("")) &&
      c.getJour(c.DTSTART).equals(jour) &&
      c.getMois(c.DTSTART).equals(mois)) {
      int startHour = c.getHour(c.DTSTART);
      int startMinute = c.getMinute(c.DTSTART);
      int endHour = c.getHour(c.DTEND);
      int endMinute = c.getMinute(c.DTEND);
      String startDate = c.DTSTART;
      Calendar cal = Calendar.getInstance();
      int year = Integer.parseInt(startDate.substring(0, 4));
      int month = Integer.parseInt(startDate.substring(4, 6)) - 1; // mois commence à 0
      int day = Integer.parseInt(startDate.substring(6, 8));
      cal.set(year, month, day);
      int dayOfWeek = (cal.get(Calendar.DAY_OF_WEEK) + 5) % 7; // Lundi = 0
      int x = xStart + dayOfWeek * dayWidth;
      float y = yStart + (startHour - 6) * hourHeight + (startMinute / 60.0) * hourHeight;
      float h = ((endHour - startHour) * hourHeight) + ((endMinute - startMinute) / 60.0) * hourHeight;


      // Définir la couleur en fonction du groupe
      if (c.GROUPE.equals("CM")) {
        fill(0, 255, 0);
      } else if (c.GROUPE.equals("DS")||c.GROUPE.equals("TP noté")) {
        fill(255, 0, 0);
      } else if (c.GROUPE.contains("G1.") || c.GROUPE.contains("G2.") || c.GROUPE.contains("G3.")) {
        fill(173, 216, 230);
      } else if (c.GROUPE.equals("G1") || c.GROUPE.equals("G2") || c.GROUPE.equals("G3")) {
        fill(255, 192, 203);
      } else if (c.GROUPE.equals("G1 ang")) {
        fill(255, 0, 203);
      } else {
        fill(238, 232, 170);
      }
      rect(x, y, dayWidth, h);
      fill(0);
      if (c.LOCATION.length()>25) {
        text(c.LOCATION.substring(0, 25)+"...", x + 5, y + 15);
      } else {
        text(c.LOCATION, x + 5, y + 15);
      }
      text(c.SUMMARY, x + 5, y + 30);
      text(c.DESCRIPTION, x + 5, y + 45);
      noFill();
    }
  }
}

void drawWeekForGroups(String groupes[], String mois, String jourDebut, Creneau[] affiche) {
  int startDay = Integer.parseInt(jourDebut);
  int startMonth = Integer.parseInt(mois);
  Calendar calendar = Calendar.getInstance();
  calendar.set(2025, startMonth - 1, startDay);
  for (int i = 0; i < 6; i++) {
    String currentDay = String.format("%02d", calendar.get(Calendar.DAY_OF_MONTH));
    String currentMonth = String.format("%02d", calendar.get(Calendar.MONTH) + 1);
    for (int j = 0; j < groupes.length; j++) {
    String groupe = groupes[j];
    drawWeek(groupe, currentMonth, currentDay, affiche);
}
    calendar.add(Calendar.DAY_OF_MONTH, 1);
  }
}


String[] findFirstMonday(String month, String day) {
  int dayInt = Integer.parseInt(day);
  int monthInt = Integer.parseInt(month);
  LocalDate givenDate;
  givenDate = LocalDate.of(LocalDate.now().getYear(), monthInt, dayInt);
  LocalDate firstMonday = givenDate.with(DayOfWeek.MONDAY);
  return new String[] { String.valueOf(firstMonday.getMonthValue()), String.valueOf("0"+firstMonday.getDayOfMonth()) };
}

int tailleaffiche(String a[]) {
  int blocCount = 0;
  for (int i = 0; i < a.length; i++) {
    String line = a[i];
    if (line.startsWith("BEGIN:VEVENT")) {
      blocCount++;
    }
  }
  return(blocCount);
}
