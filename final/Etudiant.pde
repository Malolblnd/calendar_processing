class Etudiant {
  String sousGroupe;
  String groupeEtu; 
  int effectif;
  float RU;
  void initObjEtu(int x){
    sousGroupe=etudiantTab[x][0];
    groupeEtu=etudiantTab[x][1];
    effectif= int(etudiantTab[x][2]);
    RU=float(etudiantTab[x][3]);
    
  }
}

String [][] etudiantTab;
Etudiant[] etu;
String [] professeurs;

void initPersonnes() {
  String []donneeEtu=loadStrings("etudiants.csv");
  etudiantTab= new String[donneeEtu.length-1][4];
  for (int i=1; i<donneeEtu.length; i++) {
    String provisoireEtu []= splitTokens(donneeEtu[i], ";");
    for (int j=0; j<provisoireEtu.length; j++) {
      etudiantTab[i-1][j]=provisoireEtu[j];
    }
   //printArray(Etudiant[i]);
  }
   professeurs= loadStrings("enseignants.csv");
   etu= new Etudiant[etudiantTab.length];
    for(int i=0; i<etu.length; i++){
      etu[i]= new Etudiant();
    }
}
