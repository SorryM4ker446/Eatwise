import 'package:eatable/features/catalog/application/quick_add_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('quick add parser parses valid lines and ignores blank lines', () {
    const parser = QuickAddParser();

    final result = parser.parse('青禾轻食, 轻食, 38, 清淡 减脂\n\n牛肉面, 面食, 28');

    expect(result.errors, isEmpty);
    expect(result.drafts, hasLength(2));
    expect(result.drafts.first.name, '青禾轻食');
    expect(result.drafts.first.secondField, '轻食');
    expect(result.drafts.first.price, 38);
    expect(result.drafts.first.tags, ['清淡', '减脂']);
  });

  test('quick add parser keeps valid lines when another line fails', () {
    const parser = QuickAddParser();

    final result = parser.parse('青禾轻食, 轻食, 38, 清淡\n坏数据\n煎蛋饭, 阿姨盖浇饭, xx');

    expect(result.drafts, hasLength(1));
    expect(result.errors, hasLength(2));
    expect(result.errors.first.lineNumber, 2);
    expect(result.errors.last.message, contains('价格'));
  });
}
