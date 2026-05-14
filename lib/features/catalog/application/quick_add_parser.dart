enum QuickAddTarget { restaurant, food }

class QuickAddDraft {
  const QuickAddDraft({
    required this.name,
    required this.secondField,
    required this.price,
    required this.tags,
  });

  final String name;
  final String secondField;
  final int price;
  final List<String> tags;
}

class QuickAddError {
  const QuickAddError({
    required this.lineNumber,
    required this.source,
    required this.message,
  });

  final int lineNumber;
  final String source;
  final String message;
}

class QuickAddParseResult {
  const QuickAddParseResult({required this.drafts, required this.errors});

  final List<QuickAddDraft> drafts;
  final List<QuickAddError> errors;

  bool get hasErrors => errors.isNotEmpty;
}

class QuickAddParser {
  const QuickAddParser();

  QuickAddParseResult parse(String source) {
    final drafts = <QuickAddDraft>[];
    final errors = <QuickAddError>[];
    final lines = source.split(RegExp(r'\r?\n'));
    for (var index = 0; index < lines.length; index++) {
      final raw = lines[index].trim();
      if (raw.isEmpty) continue;
      final parts = raw
          .split(RegExp(r'[,，]'))
          .map((part) => part.trim())
          .toList();
      if (parts.length < 3) {
        errors.add(
          QuickAddError(
            lineNumber: index + 1,
            source: raw,
            message: '至少需要：名称, 分类/餐厅, 价格。',
          ),
        );
        continue;
      }
      final name = parts[0];
      final second = parts[1];
      final price = int.tryParse(parts[2]);
      if (name.isEmpty) {
        errors.add(
          QuickAddError(lineNumber: index + 1, source: raw, message: '名称不能为空。'),
        );
        continue;
      }
      if (price == null || price < 0) {
        errors.add(
          QuickAddError(
            lineNumber: index + 1,
            source: raw,
            message: '价格必须是 0 或正整数。',
          ),
        );
        continue;
      }
      final tagSource = parts.length <= 3 ? '' : parts.sublist(3).join(' ');
      final tags = tagSource
          .split(RegExp(r'[\s、;；/]+'))
          .map((tag) => tag.trim())
          .where((tag) => tag.isNotEmpty)
          .toSet()
          .toList();
      drafts.add(
        QuickAddDraft(
          name: name,
          secondField: second.isEmpty ? '其他' : second,
          price: price,
          tags: tags,
        ),
      );
    }
    return QuickAddParseResult(drafts: drafts, errors: errors);
  }
}
