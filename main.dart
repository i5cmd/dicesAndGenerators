import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print('{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}');
    print("[1] Standard dice (d6)");
    print('[2] Tetrahedron dice (d4)');
    print('[3] Octahedron dice (d8)');
    print('[4] Pentagonal trapezohedron dice (d10)');
    print('[5] Dodecahedron dice (d12)');
    print('[6] Icosahedron dice (d20)');
    print('[7] Percentile dice');
    print('{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}');
    print('[8] Generate a random string with n characters');
    print('{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}');
    stdout.write('> ');
    int? choice = int.tryParse(stdin.readLineSync() ?? '');
    while (choice == null || choice > 8 || choice <= 0) {
      choice = int.tryParse(stdin.readLineSync() ?? '');
    }
    switch (choice) {
      case 1: roll(6); break;
      case 2: roll(4); break;
      case 3: roll(8); break;
      case 4: roll(10); break;
      case 5: roll(12); break;
      case 6: roll(20); break;
      case 7: percentileRoll(); break;
      case 8: print("Number of characters?"); int? number = int.tryParse(stdin.readLineSync() ?? ''); if (number == null) break; generate(number); break; 
    }
  }
}

void roll(int num) {
  List<int> dice = [];
  print("How much dice? > ");
  int? much = int.tryParse(stdin.readLineSync() ?? '');
  while (much == null) {
    print("Cannot roll. Try again > ");
    much = int.tryParse(stdin.readLineSync() ?? '');
  }
  for (int i = 0; i < much; i++) {
    dice.add(Random().nextInt(num) + 1);
  }
  print(dice);
}

void generate(int num) {
  String numbers = "0123456789";
  String lowercase = "qwertyuiopasdfghjklzxcvbnm";
  String uppercase = "QWERTYUIOPASDFGHJKLZXCVBNM";
  String usualnicknamechars = "._";
  String specialcharacters = "~`!@#%^&*()+=-{}|\:;?>/";
  String characters = ' ';
  print("Numbers? Y/N");
  String numchoice = stdin.readLineSync() ?? '';
  if (numchoice == 'y') {
    characters += numbers;
  }
  print("Lowercase? Y/N");
  String lowchoice = stdin.readLineSync() ?? '';
  if (lowchoice == 'y') {
    characters += lowercase;
  }
  print("Uppercase? Y/N");
  String upchoice = stdin.readLineSync() ?? '';
  if (upchoice == 'y') {
    characters += uppercase;
  }
  print("Special characters you can usually put into nicknames? Y/N");
  String scharschoice = stdin.readLineSync() ?? '';
  if (scharschoice == 'y') {
    characters += usualnicknamechars;
  }
  print("Other special characters? Y/N");
  String ochoice = stdin.readLineSync() ?? '';
  if (ochoice == 'y') {
    characters += specialcharacters;
  }
  String requestedString = "";
  for (int i = 0; i < num; i++) {
    String temp = characters[Random().nextInt(characters.length)];
    requestedString += temp;
  }
  print(requestedString);
}

void percentileRoll() {
  List<int> dice = [];
  print("How much dice? > ");
  int? much = int.tryParse(stdin.readLineSync() ?? '');
  while (much == null) {
    print("Cannot roll. Try again > ");
    much = int.tryParse(stdin.readLineSync() ?? '');
  }
  for (int i = 0; i < much; i++) {
    dice.add((Random().nextInt(10) + 1) * 10);
  }
  print(dice);
}