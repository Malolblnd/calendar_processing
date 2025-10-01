void menuexit(PImage a) {
  a.resize(100, 100);
  int x=width-100;
  int y=0;
  image(a, x, y);
}
void edtbouton(PImage i) {
  i.resize(300, 300);
  int x=100;
  int y=height/2-200;
  image(i, x, y);
}
void logodessin(PImage t, PImage y) {
  t.resize(500, 200);
  image(t, width-600, 0);
  y.resize(600, 90);
  image(y, width-600, 200);
}
void DSbouton(PImage i1, PImage i2, PImage i3, PImage i4, PImage i5, PImage i6) {
  i1.resize(300, 300);
  i2.resize(300, 300);
  i3.resize(300, 300);
  i4.resize(400, 270);
  i5.resize(400, 300);
  i6.resize(300, 300);
  image(i1, 100, height/2+130);
  image(i2, 500, height/2+130);
  image(i3, 900, height/2+130);
  image(i4, 600, 350);
  image(i5, 1100, 350);
  image(i6, 1370, height/2+130);
}
void boutonretour(PImage w) {
  w.resize(100, 100);
  int x=width-100;
  int y=100;
  image(w, x, y);
}
void draw() {
  menuexit(croix);
}
void mousePressed() {
  if (mouseX>width-100 &&mouseY<100) {
    exit();
  }
  if (mouseX>width-100 &&mouseY>100&&mouseY<200) {
    textFont(b);
    textSize(60);
    background(255);
    noStroke();
    fill(210, 240, 240);
    rect(0, 0, width-100, 280);
    rect(width-100, 200, 100, 80);
    fill(255, 0, 0);
    text("BIENVENUE SUR LE TABLEAU DE ", 40, 100);
    text("BORD DE NOTRE APPLICATION ", 40, 175);
    text("DE L'UNIVERSITE LYON 1 !", 40, 250);
    noFill();
    boutonretour(retour);
    DSbouton(listeDS1, listeDS2, listeDS3, cdt, commun, dispo);
    edtbouton(edt);
    menuexit(croix);
    logodessin(logo, loginfo);
  }
  if (mouseX>100 &&mouseX<400 && mouseY>height/2-150&&mouseY<height/2+150) {
    background(255);
    stroke(0);
    textSize(14);
    String a=Clavier.lireString("VEUILLEZ INDIQUER VOTRE GROUPE AU FORMAT (Gnum.num)");
    String c=Clavier.lireString("VEUILLEZ INDIQUER LE JOUR (XX)");
    String b=Clavier.lireString("VEUILLEZ INDIQUER LE MOIS (XX)");

    String[] result = findFirstMonday(b, c);
    int d=Clavier.lireEntier("T'ES EN QUELLE ANNEE");
    if (d==1) {
      boutonretour(retour);
      if (a.equals("G1.1")) {
        drawWeekForGroups(groupes11, result[0], result[1], affichage0);
      }
      if (a.equals("G1.2")) {
        drawWeekForGroups(groupes12, result[0], result[1], affichage0);
      }
      if (a.equals("G2.1")) {
        drawWeekForGroups(groupes21, result[0], result[1], affichage0);
      }
      if (a.equals("G2.2")) {
        drawWeekForGroups(groupes22, result[0], result[1], affichage0);
      }
      if (a.equals("G3.1")) {
        drawWeekForGroups(groupes31, result[0], result[1], affichage0);
      }
      if (a.equals("G3.2")) {
        drawWeekForGroups(groupes32, result[0], result[1], affichage0);
      }
      if (a.equals("G3")) {
        drawWeekForGroups(groupes3, result[0], result[1], affichage0);
      }
      if (a.equals("G2")) {
        drawWeekForGroups(groupes2, result[0], result[1], affichage0);
      }
      if (a.equals("G1")) {
        drawWeekForGroups(groupes1, result[0], result[1], affichage0);
      }
    }

    if (d==2) {
      boutonretour(retour);
      if (a.equals("G1")) {
        drawWeekForGroups(groupes1, result[0], result[1], affichage1);
      }
      if (a.equals("G2")) {
        drawWeekForGroups(groupes2, result[0], result[1], affichage1);
      }
    }
    if (d==3) {
      if (a.equals("M")||a.equals("M.1")) {
        boutonretour(retour);
        drawWeekForGroups(groupes11, result[0], result[1], affichage2);
      }
      if (a.equals("M")||a.equals("M.2")) {
        boutonretour(retour);
        drawWeekForGroups(groupes11, result[0], result[1], affichage2);
      }
      if (a.equals("W")||a.equals("W.1")) {
        boutonretour(retour);
        drawWeekForGroups(groupes21, result[0], result[1], affichage2);
      }
      if (a.equals("W.2")) {
        boutonretour(retour);
        drawWeekForGroups(groupes21, result[0], result[1], affichage2);
      }
    }
  }
  if (mouseX>100 &&mouseX<400 &&mouseY>height/2+130 &&mouseY<height/2+130+300) {
    textFont(b);
    remplirListeDS(listeDSS1, affichage0);
    dessinDS(rmDoublons(listeDSS1));
    fill(0, 255, 0);
    textSize(45);
    text("DATES DES DS DU SEMESTRE 1 :", 50, 100);
    boutonretour(retour);
  }
  if (mouseX>500 &&mouseX<800 &&mouseY>height/2+130 &&mouseY<height/2+130+300) {
    textFont(b);
    remplirListeDS(listeDSS3, affichage1);
    dessinDS(rmDoublons(listeDSS3));
    fill(0, 255, 0);
    textSize(45);
    text("DATES DES DS DU SEMESTRE 2 :", 50, 100);
    boutonretour(retour);
  }
  if (mouseX>900 &&mouseX<1200 &&mouseY>height/2+130 &&mouseY<height/2+130+300) {
    textFont(b);
    remplirListeDS(listeDSS5, affichage2);
    dessinDS(rmDoublons(listeDSS5));
    fill(0, 255, 0);
    textSize(45);
    text("DATES DES DS DU SEMESTRE 3 :", 50, 100);
    boutonretour(retour);
  }
  if (mouseX>600 &&mouseX<1000 &&mouseY>350 && mouseY<620) {
   /* chargerData1();
    chargerData2();
    chargerData3();*/
    chargerData(edt1, affichage0);
    chargerData(edt2, affichage1);
    chargerData(edt3, affichage2);
     textFont(b);
     background(255);
     textSize(50);
       String année=Clavier.lireString("Quelle année: A1, A2, A3 ?");
       String groupe=Clavier.lireString("Quel groupe: G1.1, G1.2, G2.1, G2.2, G3.1, G3.2 ?");
     text("VOICI LA CHARGE DE TRAVAIL SEMESTRIELLE : "+cdt(année,groupe)/60+"H", 100, height/2);
     text("SOIT  : "+(cdt(année,groupe)/60)/18+"H PAR SEMAINE", 100, height/2+150);
     println(cdt(année,groupe));
    boutonretour(retour);
    textSize(11);
  }
  if (mouseX>1100 &&mouseX<1500 &&mouseY>350 && mouseY<650) {
     boutonretour(retour);
   
    String a1=Clavier.lireString("DONNER LE GROUPE");
    String a2=Clavier.lireString("DONNER LE GROUPE");
    String b=Clavier.lireString("DONNE DATE DE DEBUT AU FORMAT DTSTAMP (YYYYMMJJHHMMSS)");
    String c=Clavier.lireString("DONNER DATE DE FIN AU FORMAT DTSTAMP (YYYYMMJJHHMMSS)");
    entitesSelectionnees[0] = a1;
    entitesSelectionnees[1] = a2;
    dateDebut =b; // Exemple de date de début
    dateFin = c;   // Exemple de date de fin

    // Rechercher les créneaux en commun
    Creneau exemple = new Creneau();
    creneauxLibres = exemple.trouverCreneauxEnCommun(affichage0, entitesSelectionnees, dateDebut, dateFin, "080000", "180000");
    afficherCreneauxLibres(creneauxLibres);
    chargerData1();
    chargerData2();
    chargerData3();
  }
  if (mouseX>1370 &&mouseX<1770 &&mouseY>height/2+130 &&mouseY<height/2+130+300) {
    chargerData1();
    chargerData2();
    chargerData3();
    background(255);
    boutonretour(retour);
    initPersonnes();
    initSalles();
    for (int i=0; i<salleObj.length; i++) {
      salleObj[i].initObjSalle(i);
    }
    salleDispo();
    fill(0,255,0);
     textSize(60);
     
    text("VOICI LA LISTE DES SALLES DISPONIBLES :",50,170);
    textSize(40);
    fill(255,0,0);
    for (int i=0; i<t.size(); i++) {
     text(t.get(i),width/2-200,300+i*70);
    }
  }
}
