import 'package:eatable/core/services/external_merchant_link_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  test('radius is normalized to 0.1km through 40km', () {
    expect(ExternalMerchantLinkService.normalizeRadiusKm(0.01), 0.1);
    expect(ExternalMerchantLinkService.normalizeRadiusKm(3), 3);
    expect(ExternalMerchantLinkService.normalizeRadiusKm(50), 40);
    expect(ExternalMerchantLinkService.radiusMetersFromKm(50), 40000);
  });

  test('meituan target prefers detail links over search fallback', () {
    final service = ExternalMerchantLinkService();

    final deep = service.buildMeituanTarget(
      name: '测试小馆',
      meituanDeepLink: 'imeituan://shop/1',
      meituanWebUrl: 'https://www.meituan.com/shop/1',
    );
    expect(deep.kind, MerchantLinkKind.meituanDetail);
    expect(deep.label, '打开美团详情');
    expect(deep.uris.first.toString(), 'imeituan://shop/1');

    final search = service.buildMeituanTarget(name: '测试小馆', address: '测试地址');
    expect(search.kind, MerchantLinkKind.meituanSearch);
    expect(search.label, '去美团搜索');
    expect(search.uris.single.toString(), contains('www.meituan.com/s/'));
    expect(
      search.uris.single.toString(),
      contains('%E6%B5%8B%E8%AF%95%E5%B0%8F%E9%A6%86'),
    );
  });

  test('open target tries deep link before web url', () async {
    final launched = <String>[];
    final service = ExternalMerchantLinkService(
      launcher: (uri, LaunchMode mode) async {
        launched.add(uri.toString());
        return uri.scheme == 'https';
      },
    );

    final ok = await service.openMeituan(
      name: '测试小馆',
      meituanDeepLink: 'imeituan://shop/1',
      meituanWebUrl: 'https://www.meituan.com/shop/1',
    );

    expect(ok, isTrue);
    expect(launched, ['imeituan://shop/1', 'https://www.meituan.com/shop/1']);
  });
}
