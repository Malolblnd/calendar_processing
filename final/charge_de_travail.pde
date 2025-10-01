int getdureeM(Creneau c) {
  
    // Extraire les heures et minutes pour DTSTART et DTEND
    int startHour = c.getHour(c.DTSTART);
    int startMinute = c.getMinute(c.DTSTART);
    int endHour = c.getHour(c.DTEND);
    int endMinute = c.getMinute(c.DTEND);

    // Calcule de la durée du créneau en minutes
    int startTotalMinutes = startHour * 60 + startMinute;
    int endTotalMinutes = endHour * 60 + endMinute;

    // Vérification des valeurs
    if (endTotalMinutes < startTotalMinutes) {
      println("Erreur : Durée négative pour le créneau - DTSTART : " + c.DTSTART + ", DTEND : " + c.DTEND);
      return 0; // Retourner 0 en cas de durée invalide
    }

    return endTotalMinutes - startTotalMinutes; // Calcul de la durée
  
  
}



int cdt(String annee, String groupe) {
  // Déterminer l'affichage correspondant à l'année (A1, A2, A3)
  Creneau[] affichage = null;
  if (annee.equals("A1")) affichage = affichage0;
  else if (annee.equals("A2")) affichage = affichage1;
  else if (annee.equals("A3")) affichage = affichage2;
  else return 0; // Année invalide

  // Obtenir les sous-groupes associés au groupe global
  String[] sousGroupes = obtenirSousGroupes(groupe);
  boolean estGroupeGlobal = (sousGroupes != null);

  int chargeTotale = 0;

  for (int i = 0; i < affichage.length; i++) {
    Creneau c = affichage[i];

    // Validation du créneau
    if (!isValidTimestamp(c.DTSTART) || !isValidTimestamp(c.DTEND)) {
      println("Erreur : Timestamps invalides pour le créneau - DTSTART : " + c.DTSTART + ", DTEND : " + c.DTEND);
      continue; // Ignorer ce créneau
    }
    if (c.DTEND.compareTo(c.DTSTART) <= 0) {
      println("Erreur : DTEND précède ou égale à DTSTART pour le créneau - DTSTART : " + c.DTSTART + ", DTEND : " + c.DTEND);
      continue; // Ignorer ce créneau
    }

    if (estGroupeGlobal) {
      // Si c'est un groupe global, vérifier les sous-groupes
      for (String sousGroupe : sousGroupes) {
        if (c.GROUPE.equals(sousGroupe) || c.GROUPE.equals("CM") ||
          c.SUMMARY.contains("TP") || c.SUMMARY.contains("DS") || c.SUMMARY.contains("CM")) {
          chargeTotale += getdureeM(c);
          break; // Passer au créneau suivant
        }
      }
    } else {
      // Si c'est un sous-groupe ou une entité spécifique
      if (c.GROUPE.equals(groupe) || c.GROUPE.equals("CM") ||
          c.SUMMARY.contains("TP") || c.SUMMARY.contains("DS") || c.SUMMARY.contains("CM")) {
        chargeTotale += getdureeM(c);
      }
    }
  }

  return chargeTotale; // Retourner la charge totale en minutes
}

String[] obtenirSousGroupes(String groupe) {
  // Associer les sous-groupes aux groupes globaux
  if (groupe.equals("G1")) return groupes1;
  if (groupe.equals("G1.1")) return groupes11;
  if (groupe.equals("G1.2")) return groupes12;
  if (groupe.equals("G2")) return groupes2;
  if (groupe.equals("G2.1")) return groupes21;
  if (groupe.equals("G2.2")) return groupes22;
  if (groupe.equals("G3")) return groupes3;
  if (groupe.equals("G3.1")) return groupes31;
  if (groupe.equals("G3.2")) return groupes32;
  return null; // Aucun sous-groupe associé
}

boolean isValidTimestamp(String timestamp) {
  return timestamp != null && timestamp.matches("\\d{8}T\\d{6}");  // 8 caractère, Un T puis un autre Caractere
}
