class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    String delimiterPattern = ',|\n';

    if (numbers.startsWith('//')) {
      final delimiterSectionEnd = numbers.indexOf('\n');
      final delimiterSection = numbers.substring(2, delimiterSectionEnd);
      numbers = numbers.substring(delimiterSectionEnd + 1);

      final regex = RegExp(r'\[(.*?)\]');
      final matches = regex.allMatches(delimiterSection).toList();
      if (matches.isNotEmpty) {
        final escapedDelimiters = matches.map((m) => RegExp.escape(m.group(1)!)).join('|');
        delimiterPattern = '$escapedDelimiters|\n';
      } else {
        delimiterPattern = '${RegExp.escape(delimiterSection)}|\n';
      }
    }

    final nums = numbers.split(RegExp(delimiterPattern)).map(int.parse).toList();

    final negatives = nums.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw FormatException('negative numbers not allowed: ${negatives.join(',')}');
    }

    return nums.reduce((a, b) => a + b);
  }

}
