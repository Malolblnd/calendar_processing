int heureouverture=9;
int minuteouverture=0;
int heurefermeture=20;
int minutefermeture=0;
int creneau;

/*void calculerAffluence(Creneau[] creneaux) {
  int totalCreneaux = creneaux.length;
  int creneauxMatin = 0;
  int creneauxMidi = 0;
  int creneauxApresMidi = 0;
  for (int i = 0; i < totalCreneaux; i++) {
    Creneau creneau = creneaux[i];
    int heureDebut = creneau.getHour(creneau.DTSTART);
    int heureFin = creneau.getHour(creneau.DTEND);
    if (heureDebut >= 10 && heureDebut < 12) {
      creneauxMatin++;
    } else if (heureDebut >= 12 && heureDebut < 13) {
      creneauxMidi++;
    } else if (heureDebut >= 13 && heureDebut < 14) {
      creneauxApresMidi++;
    }
  }
println("Affluence de 10h-12h : " + creneauxMatin);
println("Affluence de 12h-13h : " + creneauxMidi);
println("Affluence de 13h-14h : " + creneauxApresMidi);
}*/
void calculerAffluence(Creneau[] creneaux) {
  int creneauxMatin = 0;
  int creneauxMidi = 0;
  int creneauxApresMidi = 0;

  int affluenceMatin = 0;
  int affluenceMidi = 0;
  int affluenceApresMidi = 0;

  for (int i = 0; i < creneaux.length; i++) {
    Creneau creneau = creneaux[i];
    int heureDebut = creneau.getHour(creneau.DTSTART);
    int heureFin = creneau.getHour(creneau.DTEND);
    int nombreEtudiants = 15; 

    if ((heureDebut < 12 && heureFin > 10)) {
      creneauxMatin++;
      affluenceMatin += nombreEtudiants;
    }
   
    if ((heureDebut < 13 && heureFin > 12)) {
      creneauxMidi++;
      affluenceMidi += nombreEtudiants;
    }
  
    if ((heureDebut < 14 && heureFin > 13)) {
      creneauxApresMidi++;
      affluenceApresMidi += nombreEtudiants;
    }
  }

  println("Affluence de 10h-12h : " + affluenceMatin + " étudiants sur " + creneauxMatin + " créneaux");
  println("Affluence de 12h-13h : " + affluenceMidi + " étudiants sur " + creneauxMidi + " créneaux");
  println("Affluence de 13h-14h : " + affluenceApresMidi + " étudiants sur " + creneauxApresMidi + " créneaux");
}
