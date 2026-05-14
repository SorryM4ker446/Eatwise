import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

final externalMerchantLinkServiceProvider =
    Provider<ExternalMerchantLinkService>((ref) {
      return ExternalMerchantLinkService();
    });

enum MerchantLinkKind { meituanDetail, meituanSearch }

class MerchantLinkTarget {
  const MerchantLinkTarget({
    required this.kind,
    required this.uris,
    required this.label,
  });

  final MerchantLinkKind kind;
  final List<Uri> uris;
  final String label;
}

typedef MerchantUrlLauncher = Future<bool> Function(Uri uri, LaunchMode mode);

class ExternalMerchantLinkService {
  ExternalMerchantLinkService({MerchantUrlLauncher? launcher})
    : _launcher = launcher ?? ((uri, mode) => launchUrl(uri, mode: mode));

  final MerchantUrlLauncher _launcher;

  static const double minRadiusKm = 0.1;
  static const double maxRadiusKm = 40;

  static double normalizeRadiusKm(double value) {
    if (!value.isFinite) return 3;
    return value.clamp(minRadiusKm, maxRadiusKm).toDouble();
  }

  static int radiusMetersFromKm(double value) =>
      (normalizeRadiusKm(value) * 1000).round();

  MerchantLinkTarget buildMeituanTarget({
    required String name,
    String? address,
    String? meituanDeepLink,
    String? meituanWebUrl,
  }) {
    final uris = <Uri>[];
    final deep = _parseUri(meituanDeepLink);
    final web = _parseUri(meituanWebUrl);
    if (deep != null) uris.add(deep);
    if (web != null) uris.add(web);
    if (uris.isNotEmpty) {
      return MerchantLinkTarget(
        kind: MerchantLinkKind.meituanDetail,
        uris: uris,
        label: '打开美团详情',
      );
    }
    return MerchantLinkTarget(
      kind: MerchantLinkKind.meituanSearch,
      uris: [_buildSearchUri(name: name, address: address)],
      label: '去美团搜索',
    );
  }

  Future<bool> openMeituan({
    required String name,
    String? address,
    String? meituanDeepLink,
    String? meituanWebUrl,
  }) {
    return openTarget(
      buildMeituanTarget(
        name: name,
        address: address,
        meituanDeepLink: meituanDeepLink,
        meituanWebUrl: meituanWebUrl,
      ),
    );
  }

  Future<bool> openTarget(MerchantLinkTarget target) async {
    for (final uri in target.uris) {
      try {
        final launched = await _launcher(uri, LaunchMode.externalApplication);
        if (launched) return true;
      } catch (_) {
        // Try the next official link or the search fallback.
      }
    }
    return false;
  }

  Uri? _parseUri(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    final uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.hasScheme) return null;
    return uri;
  }

  Uri _buildSearchUri({required String name, String? address}) {
    final query = [
      name.trim(),
      address?.trim(),
    ].where((item) => item != null && item.isNotEmpty).join(' ');
    return Uri.parse('https://www.meituan.com/s/${Uri.encodeComponent(query)}');
  }
}
