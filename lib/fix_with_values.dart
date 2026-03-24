import 'dart:io';

void main() {
  final dir = Directory('lib');
  dir.listSync(recursive: true).forEach((file) {
    if (file is File && file.path.endsWith('.dart')) {
      final content = file.readAsStringSync();
      if (content.contains('.withOpacity(')) {
        final newContent = content.replaceAll('.withOpacity(', '.withOpacity(');
        file.writeAsStringSync(newContent);
        print('Fixed: ${file.path}');
      }
    }
  });
}
