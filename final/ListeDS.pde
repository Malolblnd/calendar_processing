StringList listeDSS1 = new StringList();
StringList listeDSS3 = new StringList();
StringList listeDSS5 = new StringList();

void remplirListeDS(StringList a, Creneau[]l) {
  remplirListeDSPourCreneaux(l, a);
  //  remplirListeDSPourCreneaux(affichage1);
  // remplirListeDSPourCreneaux(affichage2);
  println("Dates des DS :");
  for (int i = 0; i < a.size(); i++) {
    String date = a.get(i);
    println(date);
  }
}
void remplirListeDSPourCreneaux(Creneau[] creneaux, StringList a) {
  int cpt=0;
  for (int i = 0; i < creneaux.length; i++) {
    Creneau c = creneaux[i];
    if (c.SUMMARY.contains("DS")||c.SUMMARY.contains("TP noté")) {
      String dateDS = c.DTSTART.substring(0, 8);
      a.append(dateDS+" "+c.SUMMARY);
      cpt++;
    }
  }
  println(cpt);
  println();
}
StringList rmDoublons(StringList inputList) {
  StringList uniqueList = new StringList();
  for (int i = 0; i < inputList.size(); i++) {
    String item = inputList.get(i);
    if (!uniqueList.hasValue(item)) {
      uniqueList.append(item);
    }
  }

  return uniqueList;
}
void dessinDS(StringList a) {

  background(255);
 
  fill(0);
  textSize(40);
  for (int i = 0; i < a.size(); i++) {
    text(a.get(i).substring(8, 14)+"            "+a.get(i).substring(14, a.get(i).length()), 500, 200 + i * 40);
    text(a.get(i).substring(6, 8)+"/"+a.get(i).substring(4, 6)+"/"+a.get(i).substring(0, 4), 90, 200 + i * 40);
  }
  textSize(14);
  stroke(0);
  strokeWeight(12);
  line(455, 170, 455, height-70);
  line(710, 170, 710, height-70);
  strokeWeight(2);
}
