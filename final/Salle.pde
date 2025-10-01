StringList t; //<>//
class Salle {
  String numSalle;
  int capacitéSalle;
  String typeSalle;
  void initObjSalle(int x) {
    numSalle=sallesTab[x][0];
    capacitéSalle= int(sallesTab[x][1]);
    typeSalle=sallesTab[x][2];
  }
}
String [][] sallesTab;
Salle [] salleObj;

void initSalles() { //initialisation de toute les salles
  String []donneeSalle=loadStrings("salles.csv");
  sallesTab= new String[donneeSalle.length-1][3];
  for (int i=1; i<donneeSalle.length; i++) {
    String provisoireSalle []= splitTokens(donneeSalle[i], ";");
    for (int j=0; j<provisoireSalle.length; j++) {
      sallesTab[i-1][j]=provisoireSalle[j];
    }
    //printArray(Salles[i]);
  }
  salleObj= new Salle[sallesTab.length];
  for (int i=0; i<salleObj.length; i++) {
    salleObj[i]= new Salle();
  }
}

/*float occupationParSalle(int x, int y) { //ancienne version
 int dateDebut=x;
 int dateFin=y;
 int totalCreneaux=0;
 int totalJour=0;
 float moyenne;
 String nSalle;
 for (int i=dateDebut; i<dateFin; i++) {
 for (int k=0; k<affichage0.length; k++) {
 
 if (int(affichage0[k].DTSTART.substring(0, 8))>=dateDebut && int(affichage0[k].DTSTART.substring(0, 8))<=dateFin && affichage0[k].LOCATION==nSalle) {
 totalCreneaux++;
 }
 }
 for (int k=0; k<affichage1.length; k++) {
 if (int(affichage1[k].DTSTART.substring(0, 8))>=dateDebut && int(affichage1[k].DTSTART.substring(0, 8))<=dateFin && affichage1[k].LOCATION==nSalle) {
 totalCreneaux++;
 }
 }
 for (int k=0; k<affichage2.length; k++) {
 if (int(affichage2[k].DTSTART.substring(0, 8))>=dateDebut && int(affichage2[k].DTSTART.substring(0, 8))<=dateFin && affichage2[k].LOCATION==nSalle) {
 totalCreneaux++;
 }
 }
 totalJour++;
 }
 moyenne=(totalCreneaux/totalJour)*100;
 return moyenne;
 }*/

/*void salleDispo() { //salle dispo pour une heure precise
  int jour= Clavier.lireEntier("Donne moi un jour");
  int mois= Clavier.lireEntier("Donne moi un mois");
  String heure= Clavier.lireString("Donnez l'heure au format'HH:MM'");
  boolean test;
  println(jour,"/", mois);
  for (int i=0; i<salleObj.length; i++) {
    test=true;
    for (int l=int(heure.substring(0,2)); l<(int(heure.substring(0,2))+2); l++) { // heures
      for (int m=0; m<60; m++) { //minutes
        for (int k=0; k<affichage0.length; k++) {
          if (affichage0[k].LOCATION.contains(salleObj[i].numSalle)) {
            if (mois==int(affichage0[k].getMois(affichage0[k].DTSTART)) && jour==int(affichage0[k].getJour(affichage0[k].DTSTART))) {
              if (l==affichage0[k].getHour(affichage0[k].DTSTART) && m==affichage0[k].getMinute(affichage0[k].DTSTART) /*&& l<=affichage0[k].getHour(affichage0[k].DTEND)) {
                test=false;
                return;
              }
            }
          }
        }
        for (int k=0; k<affichage1.length; k++) {
          if (affichage1[k].LOCATION.contains(salleObj[i].numSalle)) {
            if (mois==int(affichage1[k].getMois(affichage1[k].DTSTART)) && jour==int(affichage1[k].getJour(affichage1[k].DTSTART))) {
              if (l>=affichage1[k].getHour(affichage1[k].DTSTART) && m==affichage1[k].getHour(affichage1[k].DTSTART)/* && l<=affichage1[k].getHour(affichage0[k].DTEND)) {
                test=false;
                return;
              }
            }
          }
        }
        for (int k=0; k<affichage2.length; k++) {
          if (affichage2[k].LOCATION.contains(salleObj[i].numSalle)) {
            if (mois==int(affichage2[k].getMois(affichage2[k].DTSTART)) && jour==int(affichage2[k].getJour(affichage2[k].DTSTART))) {
              if (l==affichage2[k].getHour(affichage2[k].DTSTART) && m==affichage2[k].getHour(affichage2[k].DTSTART) /*&& l<=affichage2[k].getHour(affichage0[k].DTEND)) {
                test=false;
                return;
              }
            }
          }
        }
      }
    }
    if (test==true) {
      println(salleObj[i].numSalle);
    }
  }
}*/
StringList salleDispo() { //salle dispo pour une heure precise
 t=new StringList();
 t.clear();
  String dateC= Clavier.lireString("Donne moi la date au format 'YYYY-MM-JJ'");
  String heureC= Clavier.lireString("Donnez l'heure au format'HH:MM'");
  LocalDate date= LocalDate.of(int(dateC.substring(0,4)),int(dateC.substring(5,7)),int(dateC.substring(8)));
  LocalTime heure=LocalTime.of(int(heureC.substring(0,2)),int(heureC.substring(3)));
  boolean test;
  //LocalDate dateCreneauK= LocalDate.of(int(affichage0[2].DTSTART.substring(0, 4)), int(affichage0[2].DTSTART.substring(4, 6)), int(affichage0[2].DTSTART.substring(6, 8)));
  //LocalTime heureDTSTARTK=LocalTime.of(int(affichage0[2].DTSTART.substring(8, 10)), int(affichage0[2].DTSTART.substring(10, 12)));
  //LocalTime heureDTENDK=LocalTime.of(int(affichage0[2].DTEND.substring(8, 10)), int(affichage0[2].DTEND.substring(10, 12)));
  println(date);
  println(heure);
  println(affichage0[2].DTSTART);
  //println(dateCreneauK);
  //println(heureDTSTARTK);
  //println(heureDTENDK);
  for (int i=0; i<salleObj.length; i++) {
    test=true;
    for (int k=0; k<affichage0.length; k++) {
      LocalDate dateCreneau= LocalDate.of(int(affichage0[k].DTSTART.substring(0, 4)), int(affichage0[k].DTSTART.substring(4, 6)), int(affichage0[k].DTSTART.substring(6, 8)));
      LocalTime heureDTSTART=LocalTime.of(int(affichage0[k].DTSTART.substring(9, 11)), int(affichage0[k].DTSTART.substring(11, 13)));
      LocalTime heureDTEND=LocalTime.of(int(affichage0[k].DTEND.substring(9, 11)), int(affichage0[k].DTEND.substring(11, 13)));
      if (affichage0[k].LOCATION.contains(salleObj[i].numSalle)) {
        if (date.equals(dateCreneau)) {
          if ((heure.isAfter(heureDTSTART)||heure.equals(heureDTSTART)) && (heure.isBefore(heureDTEND)||heure.equals(heureDTEND))) {
            test=false;
            //return;
          }
        }
      }
    }
    for (int k=0; k<affichage1.length; k++) {
      LocalDate dateCreneau= LocalDate.of(int(affichage1[k].DTSTART.substring(0, 4)), int(affichage1[k].DTSTART.substring(4, 6)), int(affichage1[k].DTSTART.substring(6, 8)));
      LocalTime heureDTSTART=LocalTime.of(int(affichage1[k].DTSTART.substring(9, 11)), int(affichage1[k].DTSTART.substring(11, 13)));
      LocalTime heureDTEND=LocalTime.of(int(affichage1[k].DTEND.substring(9, 11)), int(affichage1[k].DTEND.substring(11, 13)));
      if (affichage1[k].LOCATION.contains(salleObj[i].numSalle)) {
        if (date.equals(dateCreneau)) {
          if ((heure.isAfter(heureDTSTART)||heure.equals(heureDTSTART)) && (heure.isBefore(heureDTEND)||heure.equals(heureDTEND))) {
            test=false;
            //return;
          }
        }
      }
    }
    for (int k=0; k<affichage2.length; k++) {
      LocalDate dateCreneau= LocalDate.of(int(affichage2[k].DTSTART.substring(0, 4)), int(affichage2[k].DTSTART.substring(4, 6)), int(affichage2[k].DTSTART.substring(6, 8)));
      LocalTime heureDTSTART=LocalTime.of(int(affichage2[k].DTSTART.substring(9, 11)), int(affichage2[k].DTSTART.substring(11, 13)));
      LocalTime heureDTEND=LocalTime.of(int(affichage2[k].DTEND.substring(9, 11)), int(affichage2[k].DTEND.substring(11, 13)));
      if (affichage2[k].LOCATION.contains(salleObj[i].numSalle)) {
        if (date.equals(dateCreneau)) {
          if ((heure.isAfter(heureDTSTART)||heure.equals(heureDTSTART)) && (heure.isBefore(heureDTEND)||heure.equals(heureDTEND))) {
            test=false;
            //return;
          }
        }
      }
    }
    if (test==true) {
      //println(salleObj[i].numSalle);
      t.append(salleObj[i].numSalle);
    }
  }
  return t;
}
