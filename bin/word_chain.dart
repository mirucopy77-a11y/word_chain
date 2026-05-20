import 'dart:io';
import 'dart:convert';

void main() {
  if (!File('words.txt').existsSync()) {
    print('words.txt 파일을 찾을 수 없습니다.');
    return;
  }

  List<String> dictionary = File('words.txt').readAsLinesSync(encoding: utf8);
  for (int i = 0; i < dictionary.length; i++) {
    dictionary[i] = dictionary[i].trim();
  }

  print('=== CLI 끝말잇기 게임을 시작합니다! ===');

  String previousWord = '';

  while (true) {
    print('첫 단어를 입력하고 Enter를 누르세요:');
    String? firstInput = stdin.readLineSync(encoding: utf8);

    if (firstInput != null && firstInput.trim().isNotEmpty) {
      String word = firstInput.trim();
      
      if (!dictionary.contains(word)) {
        print('사전에 없는 단어입니다. 다시 입력해주세요.\n');
        continue;
      }
      
      previousWord = word;
      break;
    }
    
    print('단어가 입력되지 않았습니다. 다시 입력해주세요.\n');
  }

  List<String> usedWords = [previousWord];

  while (true) {
    print('\n[현재 단어: $previousWord]');
    print('다음 단어를 입력하세요:');
    
    String? currentInput = stdin.readLineSync(encoding: utf8);

    if (currentInput == null || currentInput.trim().isEmpty) {
      print('단어를 입력해야 합니다! 다시 입력하세요.');
      continue;
    }

    String currentWord = currentInput.trim();

    if (!dictionary.contains(currentWord)) {
      print('\n사전에 없는 단어입니다! "$currentWord"');
      print('GAME OVER');
      print('총 입력한 단어 수: ${usedWords.length}개');
      break;
    }

    String lastChar = previousWord.substring(previousWord.length - 1);
    String firstChar = currentWord.substring(0, 1);

    if (lastChar != firstChar) {
      print('\n틀렸습니다! "$lastChar"로 시작하는 단어여야 합니다.');
      print('GAME OVER');
      print('총 입력한 단어 수: ${usedWords.length}개');
      break;
    }

    if (usedWords.contains(currentWord)) {
      print('\n이미 사용한 단어입니다! "$currentWord"');
      print('GAME OVER');
      print('총 입력한 단어 수: ${usedWords.length}개');
      break;
    }

    usedWords.add(currentWord);
    previousWord = currentWord; 
    print('통과!');
  }
}