import 'dart:convert';
import 'dart:typed_data';

import 'package:file/memory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vrc_visited_world_scanner/providers/world_scan_provider.dart';

// PNG チャンクを組み立てるヘルパー（CRC は省略、パーサーは検証しない）
Uint8List _chunk(String name, List<int> data) {
  final nameBytes = ascii.encode(name);
  final result = BytesBuilder()
    ..add([
      (data.length >> 24) & 0xff,
      (data.length >> 16) & 0xff,
      (data.length >> 8) & 0xff,
      data.length & 0xff,
    ])
    ..add(nameBytes)
    ..add(data)
    ..add([0, 0, 0, 0]); // CRC（ダミー）
  return result.toBytes();
}

// iTXt チャンクデータを組み立てる
// keyword\0 compFlag(0) compMethod(0) lang\0 transKeyword\0 text
List<int> _iTxtData(String keyword, String text) {
  return [
    ...latin1.encode(keyword),
    0, // null terminator
    0, // compression flag (none)
    0, // compression method
    0, // lang tag (empty)
    0, // translated keyword (empty)
    ...utf8.encode(text),
  ];
}

const _pngSignature = [137, 80, 78, 71, 13, 10, 26, 10];

// IHDR チャンク（1x1 px）
final Uint8List _ihdr = _chunk('IHDR', [
  0, 0, 0, 1, // width=1
  0, 0, 0, 1, // height=1
  8, 2, 0, 0, 0, // bit depth, color type, ...
]);

// IDAT チャンク（最小ダミー）
final Uint8List _idat = _chunk('IDAT', [0]);

// IEND チャンク
final Uint8List _iend = _chunk('IEND', []);

const _sampleXmp = '''
<x:xmpmeta xmlns:x="adobe:ns:meta/">
  <rdf:RDF xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#">
    <rdf:Description
      xmlns:vrc="http://ns.vrchat.com/vrc/1.0/"
      xmlns:xmp="http://ns.adobe.com/xap/1.0/"
      vrc:WorldID="wrld_test-1234"
      vrc:WorldDisplayName="Test World"
      xmp:CreateDate="2025-09-01T12:00:00" />
  </rdf:RDF>
</x:xmpmeta>
''';

Uint8List _buildPng({bool withXmp = false, bool xmpBeforeIdat = false}) {
  final bb = BytesBuilder()..add(_pngSignature)..add(_ihdr);
  if (withXmp && xmpBeforeIdat) {
    bb.add(_chunk('iTXt', _iTxtData('XML:com.adobe.xmp', _sampleXmp)));
  }
  bb.add(_idat);
  if (withXmp && !xmpBeforeIdat) {
    bb.add(_chunk('iTXt', _iTxtData('XML:com.adobe.xmp', _sampleXmp)));
  }
  bb.add(_iend);
  return bb.toBytes();
}

void main() {
  group('extractXmpFromFile', () {
    late MemoryFileSystem fs;

    setUp(() {
      fs = MemoryFileSystem();
    });

    test('XMP付きPNGからXML文字列を抽出できる', () {
      final file = fs.file('test.png')
        ..writeAsBytesSync(_buildPng(withXmp: true, xmpBeforeIdat: true));
      final xmp = extractXmpFromFile(file);
      expect(xmp, isNotNull);
      expect(xmp, contains('wrld_test-1234'));
    });

    test('XMPなしPNGはnullを返す', () {
      final file = fs.file('test.png')
        ..writeAsBytesSync(_buildPng());
      final xmp = extractXmpFromFile(file);
      expect(xmp, isNull);
    });

    test('PNGシグネチャ不正はnullを返す', () {
      final file = fs.file('test.png')..writeAsBytesSync([0, 1, 2, 3, 4, 5]);
      final xmp = extractXmpFromFile(file);
      expect(xmp, isNull);
    });

    test('XMPがIDAT後にある場合はnullを返す（IDATで打ち切り）', () {
      final file = fs.file('test.png')
        ..writeAsBytesSync(_buildPng(withXmp: true));
      final xmp = extractXmpFromFile(file);
      expect(xmp, isNull);
    });
  });

  group('parseVrcXmp', () {
    test('WorldID・WorldDisplayName・CreateDateを抽出できる', () {
      final result = parseVrcXmp(_sampleXmp);
      expect(result, isNotNull);
      final (worldId, worldName, createDate) = result!;
      expect(worldId, 'wrld_test-1234');
      expect(worldName, 'Test World');
      expect(createDate, '2025-09-01T12:00:00');
    });

    test('WorldIDがない場合はnullを返す', () {
      const xmp = '''
<x:xmpmeta xmlns:x="adobe:ns:meta/">
  <rdf:RDF xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#">
    <rdf:Description xmlns:vrc="http://ns.vrchat.com/vrc/1.0/" />
  </rdf:RDF>
</x:xmpmeta>
''';
      expect(parseVrcXmp(xmp), isNull);
    });

    test('不正なXMLはnullを返す', () {
      expect(parseVrcXmp('<broken xml'), isNull);
    });

    test('WorldDisplayNameがない場合はWorldIDをフォールバックで使う', () {
      const xmp = '''
<x:xmpmeta xmlns:x="adobe:ns:meta/">
  <rdf:RDF xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#">
    <rdf:Description
      xmlns:vrc="http://ns.vrchat.com/vrc/1.0/"
      vrc:WorldID="wrld_no-name" />
  </rdf:RDF>
</x:xmpmeta>
''';
      final result = parseVrcXmp(xmp);
      expect(result, isNotNull);
      final (worldId, worldName, _) = result!;
      expect(worldId, 'wrld_no-name');
      expect(worldName, 'wrld_no-name');
    });
  });
}
