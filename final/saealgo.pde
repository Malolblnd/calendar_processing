import controlP5.*; //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>//
import java.time.LocalDate;
import java.util.Calendar;
import java.time.DayOfWeek;
import java.util.Arrays;
import java.time.*;
import java.time.temporal.ChronoUnit;
ControlP5 cp5;
Creneau affichage0[] ;
Creneau affichage1[] ;
Creneau affichage2[];
PFont a;
PFont b;
PImage croix;
PImage edt;
PImage listeDS1;
PImage listeDS2;
PImage listeDS3;
PImage retour;
PImage logo;
PImage loginfo;
PImage cdt;
PImage commun;
PImage dispo;

String[] entitesSelectionnees = new String[2]; // Les deux entités sélectionnées
String dateDebut = "";
String dateFin = "";
ArrayList<String[]> creneauxLibres; // Stockera les créneaux en commun
void settings() {
  fullScreen();
}
void setup() {
   dispo=loadImage("dispo.PNG");
  background(255);
  commun=loadImage("commun.png");
  loginfo=loadImage("loginfo.png");
  logo=loadImage("logo.png");
  croix=loadImage("croix.jpg");
  edt=loadImage("edt.png");
  cdt=loadImage("cdt.png");
  listeDS1=loadImage("s1DS.png");
  listeDS2=loadImage("s3DS.png");
  listeDS3=loadImage("s5DS.png");
  retour=loadImage("retour.png");
  boutonretour(retour);
  DSbouton(listeDS1, listeDS2, listeDS3, cdt,commun,dispo);
  edtbouton(edt);
  menuexit(croix);
  a=createFont("Arial", 15);
  b=createFont("TT Octosquares Trial Bold.ttf", 15);
  noStroke();
  textFont(b);
  textSize(60);
  fill(210, 240, 240);
  rect(0, 0, width-100, 280);
  rect(width-100, 200, 100, 80);
  fill(255, 0, 0);
  logodessin(logo, loginfo);
  text("BIENVENUE SUR LE TABLEAU DE ", 40, 100);
  text("BORD DE NOTRE APPLICATION ", 40, 175);
  text("DE L'UNIVERSITE LYON 1 !", 40, 250);
  noFill();
  textSize(16);
  // navbar();
  edt1=loadStrings("BUT1.ics");
  edt2=loadStrings("BUT2.ics");
  edt3=loadStrings("BUT3.ics");
  affichage0 = new Creneau[tailleaffiche(edt1)];
  affichage1 = new Creneau[tailleaffiche(edt2)];
  affichage2 = new Creneau[tailleaffiche(edt3)];
  for (int i = 0; i < affichage0.length; i++) {
    affichage0[i] = new Creneau();
    affichage0[i].init();
    affichage0[i].indice=i;
  }
  for (int i = 0; i < affichage1.length; i++) {
    affichage1[i] = new Creneau();
    affichage1[i].init();
    affichage1[i].indice=i;
  }
  for (int i = 0; i < affichage2.length; i++) {
    affichage2[i] = new Creneau();
    affichage2[i].init();
    affichage2[i].indice=i;
  }

  // Charger les données pour chaque fichier
  //chargerData1();
  //chargerData2();
  //chargerData3();
  //trierCreneauxParDate(affichage0);
  
   // Charger les données pour chaque fichier
  chargerData(edt1, affichage0);
  chargerData(edt2, affichage1);
  chargerData(edt3, affichage2);

 /*  entitesSelectionnees[0] = "G3.2";
   entitesSelectionnees[1] = "G3.1";
   dateDebut = "20240909080000";
   dateFin = "20240913200000";
   
   // Rechercher les créneaux en commun
   Creneau exemple = new Creneau();
   creneauxLibres = exemple.trouverCreneauxEnCommun(affichage0, entitesSelectionnees, dateDebut, dateFin, "080000", "180000");
   afficherCreneauxLibres(creneauxLibres);*/
}
void afficherCreneauxLibres(ArrayList<String[]> creneauxLibres) {
  // Affichage des créneaux libres disponibles
  background(255);
  textSize(20);
  fill(0);

  // Informations sur les entités et la période sélectionnées
  text("Créneaux libres disponibles :", 50, 50);
  text("Entités : " + entitesSelectionnees[0] + " et " + entitesSelectionnees[1], 50, 80);
  text("Période : " + dateDebut + " à " + dateFin, 50, 110);

  int y = 150;
  String currentDay = "";
//  int i=0;i<creneau.length;i++
//  creneauLibres=creneau[i]
  for (int i=0;i< creneauxLibres.size();i++) {
   String []creneau=creneauxLibres.get(i);
    // Vérification des données du créneau libre
    if (creneau == null || creneau.length != 2 || creneau[0] == null || creneau[1] == null) {
      println("Erreur : Créneau libre mal formé - " + Arrays.toString(creneau));
      continue;
    }

    // Formatage des timestamps pour affichage
    String date, debut, fin; {
      date = formatTimestamp(creneau[0]).split(" ")[0]; // Extraction de la date (YYYY-MM-DD)
      debut = formatTimestamp(creneau[0]).split(" ")[1]; // Extraction de l'heure de début (HH:MM)
      fin = formatTimestamp(creneau[1]).split(" ")[1]; // Extraction de l'heure de fin (HH:MM)
    }

    // Validation des valeurs formatées
    if (date.equals("Invalide") || debut.equals("Invalide") || fin.equals("Invalide")) {
      println("Erreur : Créneau libre invalide après formatage - " + Arrays.toString(creneau));
      continue;
    }

    // Affichage de la date si elle change
    if (!date.equals(currentDay)) {
      textSize(22);
      fill(50, 50, 150);
      text("Date : " + date, 50, y);
      y += 30;
      currentDay = date;
    }

    // Affichage des heures de début et de fin
    textSize(18);
    fill(0);
    text("De " + debut + " à " + fin, 100, y);
    y += 25;
  }
}

String formatTimestamp(String timestamp) {
  // Conversion du timestamp en format lisible
  if (timestamp == null || timestamp.length() != 15 || !timestamp.matches("\\d{8}T\\d{6}")) {
    return "Invalide";
  }

  // Extraction de la date et de l'heure
  String year = timestamp.substring(0, 4);
  String month = timestamp.substring(4, 6);
  String day = timestamp.substring(6, 8);
  String hour = timestamp.substring(9, 11);
  String minute = timestamp.substring(11, 13);

  // Construction du format final
  return year + "-" + month + "-" + day + " " + hour + ":" + minute;
}
