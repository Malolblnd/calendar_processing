String[] edt1; //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>// //<>//
String[] edt2;
String[] edt3;
void chargerData(String[] edt, Creneau[] affichage) {
  // Chargement des données depuis le fichier EDT
  int index = 0; // Indice de l'objet
  boolean inCreneau = false;

  for (int i = 0; i < edt.length; i++) { // Parcours de chaque ligne du fichier
    String line = edt[i];
    String[] tab = splitTokens(line, ":");

    if (line.startsWith("BEGIN:VEVENT")) {
      inCreneau = true;
    } else if (line.startsWith("END:VEVENT")) {
      inCreneau = false;
      index++;
    } else if (inCreneau && tab.length > 1) { // Vérification qu'on est bien dans un créneau
      String cat = tab[0];
      String value = tab[1];

      if (cat.equals("DTSTART")) { // Conversion et stockage de la date de début
        affichage[index].DTSTART = convertirTimestampEnHeureLocale(value);
      } else if (cat.equals("DTEND")) { // Conversion et stockage de la date de fin
        affichage[index].DTEND = convertirTimestampEnHeureLocale(value);
      } else if (cat.equals("LOCATION")) { // Stockage du lieu
        affichage[index].LOCATION = value;
      } else if (cat.equals("SUMMARY")) { // Extraction et stockage du résumé et du groupe
        affichage[index].SUMMARY = value;
        affichage[index].GROUPE += extraireEntreParentheses(value);
      } else if (cat.equals("DESCRIPTION")) { // Extraction et stockage de la description
        String[] a = split(value, "n");
        if (a.length > 3) { // Prévention des erreurs d'index
          affichage[index].DESCRIPTION += a[3];
        }
      }
    }
  }

  println("Chargement terminé : " + index + " créneaux valides chargés.");
}
void chargerData1() {
  int index = 0;
  boolean inCreneau = false; //
  for (int i = 0; i < edt1.length; i++) {  
    String line = edt1[i];
    String[] tab = splitTokens(line, ":");
    if (line.startsWith("BEGIN:VEVENT")) {  
      inCreneau = true;
    } else if (line.startsWith("END:VEVENT")) {
      inCreneau = false;
      index++;
    } else if (inCreneau==true && tab.length>1) {   // verification de si c'est bien dans le creneau
      String cat = tab[0];
      String value = tab[1];
      if (cat.equals("DTSTART")) {                  // remplir variable DISTART de la classe Creneau
        char[]datedebut=new char[16];
        for (int k=0; k<datedebut.length-8; k++) {
          datedebut[k]=value.charAt(k);
          affichage0[index].DTSTART = affichage0[index].DTSTART+datedebut[k];
        }
        affichage0[index].DTSTART=affichage0[index].DTSTART+decoupagedate(value);
      }
      if (cat.equals("DTEND")) {
        char[]datefin=new char[16];
        for (int k=0; k<datefin.length-8; k++) {
          datefin[k]=value.charAt(k);
          affichage0[index].DTEND = affichage0[index].DTEND+datefin[k];
        }
        affichage0[index].DTEND=affichage0[index].DTEND+decoupagedate(value);
      }
      if (cat.equals("LOCATION")) {
        affichage0[index].LOCATION = value;
      }
      if (cat.equals("SUMMARY")) {
        affichage0[index].SUMMARY = value;
        affichage0[index].GROUPE=affichage0[index].GROUPE+extraireEntreParentheses(value);
      }
      if (cat.equals("DESCRIPTION")) {
        String a[]=split(value, "n");
        affichage0[index].DESCRIPTION=affichage0[index].DESCRIPTION+a[3];
   //     String b[]=split(value, "\\n");
  //      affichage0[index].GROUPE=b[2];
      }
    }
  }
  ///////////////////////////////////////////////// verifs affichage console
  //  for (int i=0; i<7; i++) {
  //    println(affichage[i].DTSTART, "  ", affichage[i].DTEND, "  ",
  //    affichage[i].SUMMARY, "  ", affichage[i].LOCATION, "  ", affichage[i].DESCRIPTION, "  ",affichage[i].GROUPE);
  // }
  // println("L'INDEX EST : "+index);
}

void chargerData2() {
  
  int index = 0; 
  boolean inCreneau = false; //
  for (int i = 0; i < edt2.length; i++) {    // indice du tableau contenant chaque ligne du fichier
    String line = edt2[i];
    String[] tab = splitTokens(line, ":");
    if (line.startsWith("BEGIN:VEVENT")) {  
      inCreneau = true;
    } else if (line.startsWith("END:VEVENT")) {
      inCreneau = false;
      index++;
    } else if (inCreneau==true && tab.length>1) {   // verification de si c'est bien dans le creneau
      String cat = tab[0];
      String value = tab[1];
      if (cat.equals("DTSTART")) {                  // remplir variable DISTART de la classe Creneau
        char[]datedebut=new char[16];
        for (int k=0; k<datedebut.length-8; k++) {
          datedebut[k]=value.charAt(k);
          affichage1[index].DTSTART = affichage1[index].DTSTART+datedebut[k];
        }
        affichage1[index].DTSTART=affichage1[index].DTSTART+decoupagedate(value);
      }
      if (cat.equals("DTEND")) {
        char[]datefin=new char[16];
        for (int k=0; k<datefin.length-8; k++) {
          datefin[k]=value.charAt(k);
          affichage1[index].DTEND = affichage1[index].DTEND+datefin[k];
        }
        affichage1[index].DTEND=affichage1[index].DTEND+decoupagedate(value);
      }
      if (cat.equals("LOCATION")) {
        affichage1[index].LOCATION = value;
      }
      if (cat.equals("SUMMARY")) {
        affichage1[index].SUMMARY = value;
        affichage1[index].GROUPE=affichage1[index].GROUPE+extraireEntreParentheses(value);
      }
      if (cat.equals("DESCRIPTION")) {
        String a[]=split(value, "n");
        affichage1[index].DESCRIPTION=affichage1[index].DESCRIPTION+a[3];
     
      }
    }
  }
}
void chargerData3() {
  
  int index = 0; 
  boolean inCreneau = false; //
  for (int i = 0; i < edt3.length; i++) {    // indice du tableau contenant chaque ligne du fichier
    String line = edt3[i];
    String[] tab = splitTokens(line, ":");
    if (line.startsWith("BEGIN:VEVENT")) {  
      inCreneau = true;
    } else if (line.startsWith("END:VEVENT")) {
      inCreneau = false;
      index++;
    } else if (inCreneau==true && tab.length>1) {   // verification de si c'est bien dans le creneau
      String cat = tab[0];
      String value = tab[1];
      if (cat.equals("DTSTART")) {                  // remplir variable DISTART de la classe Creneau
        char[]datedebut=new char[16];
        for (int k=0; k<datedebut.length-8; k++) {
          datedebut[k]=value.charAt(k);
          affichage2[index].DTSTART = affichage2[index].DTSTART+datedebut[k];
        }
        affichage2[index].DTSTART=affichage2[index].DTSTART+decoupagedate(value);
      }
      if (cat.equals("DTEND")) {
        char[]datefin=new char[16];
        for (int k=0; k<datefin.length-8; k++) {
          datefin[k]=value.charAt(k);
          affichage2[index].DTEND = affichage2[index].DTEND+datefin[k];
        }
        affichage2[index].DTEND=affichage2[index].DTEND+decoupagedate(value);
      }
      if (cat.equals("LOCATION")) {
        affichage2[index].LOCATION = value;
      }
      if (cat.equals("SUMMARY")) {
        affichage2[index].SUMMARY = value;
        affichage2[index].GROUPE=affichage2[index].GROUPE+extraireEntreParentheses(value);
      }
      if (cat.equals("DESCRIPTION")) {
        String a[]=split(value, "n");
        affichage2[index].DESCRIPTION=affichage2[index].DESCRIPTION+a[3];
      }
    }
  }
}
void trierCreneauxParDate(Creneau[] creneaux) {
  for (int i = 0; i < creneaux.length - 1; i++) {
    for (int j = i + 1; j < creneaux.length; j++) {
      // Comparer les chaînes de caractères des dates
      if (creneaux[i].DTSTART.compareTo(creneaux[j].DTSTART) > 0) {

        Creneau temp = creneaux[i];
        creneaux[i] = creneaux[j];
        creneaux[j] = temp;
      }
    }
  }
}
String extraireEntreParentheses(String texte) {
  int debut = texte.indexOf('(');
  int fin = texte.indexOf(')');
  if (debut != -1 && fin != -1 && fin > debut) {
    return texte.substring(debut + 1, fin);
  } else {
    return "";
  }
}
String decoupagedate(String texte) {
  int debut = texte.indexOf('T');
  int fin = texte.indexOf('Z');
  if (debut != -1 && fin != -1 && fin > debut) {
    return texte.substring(debut + 1, fin);
  } else {
    return "";
  }
}
String convertirTimestampEnHeureLocale(String timestamp) {
  // Conversion d'un timestamp UTC en heure locale
  if (timestamp == null || !timestamp.matches("\\d{8}T\\d{6}Z")) {
    println("Erreur : Timestamp invalide détecté - " + timestamp);
    return "00000000T000000"; // Valeur par défaut en cas d'erreur
  }

  // Extraction des composantes de la date et de l'heure en UTC
  int year = int(timestamp.substring(0, 4));
  int month = int(timestamp.substring(4, 6)) - 1; // Mois commence à 0
  int day = int(timestamp.substring(6, 8));
  int hour = int(timestamp.substring(9, 11));
  int minute = int(timestamp.substring(11, 13));
  int second = int(timestamp.substring(13, 15));

  // Initialisation d'un calendrier pour UTC
  Calendar calUTC = Calendar.getInstance();
  calUTC.set(Calendar.YEAR, year);
  calUTC.set(Calendar.MONTH, month);
  calUTC.set(Calendar.DAY_OF_MONTH, day);
  calUTC.set(Calendar.HOUR_OF_DAY, hour);
  calUTC.set(Calendar.MINUTE, minute);
  calUTC.set(Calendar.SECOND, second);
  calUTC.set(Calendar.MILLISECOND, 0);

  // Calcul du décalage horaire pour l'heure locale
  long utcMillis = calUTC.getTimeInMillis();
  Calendar calLocal = Calendar.getInstance();
  calLocal.setTimeInMillis(utcMillis + calLocal.getTimeZone().getOffset(utcMillis));

  // Extraction des composantes locales
  year = calLocal.get(Calendar.YEAR);
  month = calLocal.get(Calendar.MONTH) + 1; // Mois commence à 1
  day = calLocal.get(Calendar.DAY_OF_MONTH);
  hour = calLocal.get(Calendar.HOUR_OF_DAY);
  minute = calLocal.get(Calendar.MINUTE);
  second = calLocal.get(Calendar.SECOND);

  // Retour du timestamp ajusté au format standard
  return String.format("%04d%02d%02dT%02d%02d%02d", year, month, day, hour, minute, second);
  
}
