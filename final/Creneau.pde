class Creneau {
  String DTSTART ;
  String DTEND ;
  String SUMMARY;
  String LOCATION;
  String DESCRIPTION;
  String GROUPE;
  int indice;
  int nbetu;
  void init() {
    DTSTART = "";
    DTEND = "";
    SUMMARY = "";
    LOCATION = "";
    DESCRIPTION="";
    GROUPE="";
  }

  int getHour(String timestamp) {
    
      return int(timestamp.substring(9, 11)); // Extraire les heures (HH)
    
    
  }

  int getMinute(String timestamp) {  
      return int(timestamp.substring(11, 13)); // Extraire les minutes (MM)
  }
  String getJour(String jourStr) {
    String jour = jourStr.substring(6, 8);
    return jour;
  }
  String getMois(String jourStr) {
    String mois = jourStr.substring(4, 6);
    return mois;
  }
  String max(String date1, String date2) {
    return (date1.compareTo(date2) > 0) ? date1 : date2;
  }

  String min(String date1, String date2) {
    return (date1.compareTo(date2) < 0) ? date1 : date2;
  }

  ArrayList<String[]> trouverCreneauxEnCommun(Creneau[] affichage, String[] entites, String dateDebut, String dateFin, String plageDebut, String plageFin) {
    // Étendre les entités avec leurs sous-groupes
    ArrayList<String> entitesEtendues = new ArrayList<String>();
    for (String entite : entites) {
      if (!entitesEtendues.contains(entite)) {
        entitesEtendues.add(entite);
      }
      String[] sousGroupes = obtenirSousGroupes(entite);
      if (sousGroupes != null) {
        for (String sousGroupe : sousGroupes) {
          if (!entitesEtendues.contains(sousGroupe)) {
            entitesEtendues.add(sousGroupe);
          }
        }
      }
    }

    // Convertir en tableau pour la compatibilité
    String[] entitesEtenduesArray = entitesEtendues.toArray(new String[entitesEtendues.size()]);

    // Filtrer les créneaux en fonction des entités étendues
    Creneau[] creneauxFiltres = trouverCreneauxParEntites(affichage, entitesEtenduesArray);

    // Afficher les créneaux occupés pour vérification
    printCreneauxParJour(creneauxFiltres, dateDebut, dateFin);

    // Calculer les créneaux libres sur la période donnée
    ArrayList<String[]> creneauxLibres = trouverCreneauxLibresSurPeriode(creneauxFiltres, dateDebut, dateFin, plageDebut, plageFin);

    // Afficher les créneaux libres calculés
    println("===== Créneaux libres calculés =====");
    for (String[] libre : creneauxLibres) {
      println("De " + formatTimestamp(libre[0]) + " à " + formatTimestamp(libre[1]));
    }
    println("=====================================");

    return creneauxLibres;
  }

  Creneau[] trouverCreneauxParEntites(Creneau[] affichage, String[] entites) {
    ArrayList<Creneau> creneauxOccupes = new ArrayList<Creneau>();

    for (Creneau c : affichage) {
      for (String entite : entites) {
        String[] sousGroupes = obtenirSousGroupes(entite);

        if (sousGroupes != null) {
          // Cas d'un groupe global : rechercher dans les sous-groupes
          for (String sousGroupe : sousGroupes) {
            if (c.GROUPE.equals(sousGroupe) || c.GROUPE.equals("CM") || c.GROUPE.equals("") ||
              c.SUMMARY.contains("TP") || c.SUMMARY.contains("DS") || c.SUMMARY.contains("CM")) {
              creneauxOccupes.add(c);
              break; // Passer au créneau suivant après une correspondance
            }
          }
        } else {
          // Vérifier si l'entité est un sous-groupe 
          boolean estSousGroupe = false;
          for (String[] groupeGlobal : new String[][]{groupes11, groupes12, groupes1, groupes2, groupes21, groupes22, groupes31, groupes32, groupes3}) {
            for (String sousGroupe : groupeGlobal) {
              if (sousGroupe.equals(entite)) {
                estSousGroupe = true;
                break;
              }
            }
            if (estSousGroupe) break;
          }

          if (estSousGroupe) { //<>//
            // Cas d'un sous-groupe :
            if (c.GROUPE.equals(entite) || c.GROUPE.equals("CM") || c.GROUPE.equals("") ||
              c.SUMMARY.contains("TP") || c.SUMMARY.contains("DS") || c.SUMMARY.contains("CM")) {
              creneauxOccupes.add(c);
              break; // Passer au créneau suivant après une correspondance
            }
          } else {
            // Cas d'une entité spécifique (professeur, salle, etc.)
            if (c.DESCRIPTION.contains(entite) || c.SUMMARY.contains(entite)) {
              creneauxOccupes.add(c);
              break; // Passer au créneau suivant après une correspondance
            }
          }
        }
      }
    }

    return creneauxOccupes.toArray(new Creneau[creneauxOccupes.size()]);
  }



String[] obtenirSousGroupes(String groupe) {
  if (groupe.equals("groupes11")) return groupes11;
  if (groupe.equals("groupes12")) return groupes12;
  if (groupe.equals("groupes1")) return groupes1;
  if (groupe.equals("groupes2")) return groupes2;
  if (groupe.equals("groupes21")) return groupes21;
  if (groupe.equals("groupes22")) return groupes22;
  if (groupe.equals("groupes31")) return groupes31;
  if (groupe.equals("groupes32")) return groupes32;
  if (groupe.equals("groupes3")) return groupes3;
  return null; // Aucun sous-groupe trouvé
}


ArrayList<String[]> trouverCreneauxLibresSurPeriode(Creneau[] creneauxOccupes, String dateDebut, String dateFin, String plageDebut, String plageFin) {
  ArrayList<String[]> creneauxLibresTotaux = new ArrayList<String[]>();

  int jourDebut = int(dateDebut.substring(6, 8));
  int jourFin = int(dateFin.substring(6, 8));
  int mois = int(dateDebut.substring(4, 6));
  int annee = int(dateDebut.substring(0, 4));

  for (int jour = jourDebut; jour <= jourFin; jour++) {
    String dateCourante = String.format("%04d%02d%02d", annee, mois, jour);
    String debutJournee = dateCourante + "T" + plageDebut;
    String finJournee = dateCourante + "T" + plageFin;

    if (!isValidTimestamp(debutJournee) || !isValidTimestamp(finJournee)) {
      println("Erreur : Plage horaire invalide pour la journée - début : " + debutJournee + ", fin : " + finJournee);
      continue;
    }

    ArrayList<Creneau> creneauxDuJour = new ArrayList<Creneau>();
    for (Creneau c : creneauxOccupes) {
      if (c.DTSTART.startsWith(dateCourante)) {
        creneauxDuJour.add(c);
      }
    }

    ArrayList<String[]> creneauxLibres = trouverCreneauxLibresSurJour(
      creneauxDuJour.toArray(new Creneau[creneauxDuJour.size()]),
      debutJournee,
      finJournee
      );

    creneauxLibresTotaux.addAll(creneauxLibres);
  }

  return creneauxLibresTotaux;
}

ArrayList<String[]> trouverCreneauxLibresSurJour(Creneau[] creneauxOccupes, String debutJournee, String finJournee) {
  ArrayList<String[]> creneauxLibres = new ArrayList<String[]>();

  Arrays.sort(creneauxOccupes, (c1, c2) -> c1.DTSTART.compareTo(c2.DTSTART));

  String heureDebut = debutJournee;
  String heureFin = finJournee;

  for (Creneau c : creneauxOccupes) {
    if (isValidTimestamp(c.DTSTART) && isValidTimestamp(c.DTEND)) {
      if (c.DTSTART.compareTo(heureDebut) > 0) {
        creneauxLibres.add(new String[]{heureDebut, c.DTSTART});
      }
      heureDebut = max(heureDebut, c.DTEND);
    } else {
      println("Erreur : Créneau invalide détecté - DTSTART : " + c.DTSTART + ", DTEND : " + c.DTEND);
    }
  }

  if (heureDebut.compareTo(heureFin) < 0) {
    creneauxLibres.add(new String[]{heureDebut, heureFin});
  }

  return creneauxLibres;
}

boolean isValidTimestamp(String timestamp) {
  return timestamp != null && timestamp.matches("\\d{8}T\\d{6}");
}

String formatTimestamp(String timestamp) {
  if (timestamp == null || timestamp.length() != 15 || !timestamp.matches("\\d{8}T\\d{6}")) {
    return "Invalide";
  }
  String year = timestamp.substring(0, 4);
  String month = timestamp.substring(4, 6);
  String day = timestamp.substring(6, 8);
  String hour = timestamp.substring(9, 11);
  String minute = timestamp.substring(11, 13);
  return year + "-" + month + "-" + day + " " + hour + ":" + minute;
}

void printCreneauxParJour(Creneau[] creneaux, String dateDebut, String dateFin) {
  int jourDebut = int(dateDebut.substring(6, 8));
  int jourFin = int(dateFin.substring(6, 8));
  int mois = int(dateDebut.substring(4, 6));
  int annee = int(dateDebut.substring(0, 4));

  println("===== Créneaux occupés par jour =====");
  for (int jour = jourDebut; jour <= jourFin; jour++) {
    String dateCourante = String.format("%04d%02d%02d", annee, mois, jour);
    println("Date : " + dateCourante.substring(0, 4) + "-" + dateCourante.substring(4, 6) + "-" + dateCourante.substring(6, 8));

    ArrayList<Creneau> creneauxDuJour = new ArrayList<Creneau>();
    for (Creneau c : creneaux) {
      if (c.DTSTART.startsWith(dateCourante)) {
        creneauxDuJour.add(c);
      }
    }

    if (creneauxDuJour.size() > 0) {
      for (Creneau c : creneauxDuJour) {
        if (isValidTimestamp(c.DTSTART) && isValidTimestamp(c.DTEND)) {
          println("- De " + formatTimestamp(c.DTSTART) +
            " à " + formatTimestamp(c.DTEND) +
            " | Groupe : " + c.GROUPE +
            " | Location : " + c.LOCATION +
            " | Summary : " + c.SUMMARY);
        } else {
          println("Erreur : Créneau invalide - DTSTART : " + c.DTSTART + ", DTEND : " + c.DTEND);
        }
      }
    } else {
      println("Aucun créneau occupé pour cette journée.");
    }
  }
  println("=====================================");
}

}
