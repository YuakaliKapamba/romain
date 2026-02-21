String arabeRomain(int n) {
  if (n <= 0 || n > 3999) {
    return "Nombre hors limite (1-3999)";
  }

  List<int> valeurs = 
  [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];

  List<String> symboles = 
  ["M","CM","D","CD","C","XC","L","XL","X","IX","V","IV","I"];

  String resultat = "";

  for (int i = 0; i < valeurs.length; i++) {
    while (n >= valeurs[i]) {
      resultat += symboles[i];
      n -= valeurs[i];
    }
  }

  return resultat;
}

// Fonction 2 : Romain → Arabe
int romainArabe(String r) {
  Map<String, int> val = {
    "I": 1,
    "V": 5,
    "X": 10,
    "L": 50,
    "C": 100,
    "D": 500,
    "M": 1000
  };

  int somme = 0;

  for (int i = 0; i < r.length; i++) {
    int actuelle = val[r[i]]!;
    int suivante = 0;

    if (i + 1 < r.length) {
      suivante = val[r[i + 1]]!;
    }

    if (actuelle < suivante) {
      somme -= actuelle;
    } else {
      somme += actuelle;
    }
  }

  return somme;
}

void main() {
  // Test 1
  int nombre = 2080;
  String romain = arabeRomain(nombre);
  print("$nombre en romain = $romain");

  // Test 2
  String testRomain = "MMCMXC";
  int arabe = romainArabe(testRomain);
  print("$testRomain en arabe = $arabe");
}