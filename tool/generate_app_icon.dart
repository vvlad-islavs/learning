import 'dart:io';
import 'dart:math' as math;

import 'package:image/image.dart' as img;

const _size = 1024;

void main(List<String> args) async {
  final outPath = args.isNotEmpty ? args.first : 'assets/icon/app_icon.png';

  final image = img.Image(width: _size, height: _size);

  _drawBackground(image);
  _drawBook(image);
  _drawCap(image);
  _drawAccents(image);

  final bytes = img.encodePng(image, level: 6);
  final file = File(outPath);
  await file.parent.create(recursive: true);
  await file.writeAsBytes(bytes);
  stdout.writeln('Wrote $outPath (${bytes.length} bytes)');
}

void _drawBackground(img.Image image) {
  final topLeft = img.ColorRgba8(63, 81, 181, 255); // indigo
  final bottomRight = img.ColorRgba8(3, 155, 229, 255); // blue
  for (var y = 0; y < _size; y++) {
    for (var x = 0; x < _size; x++) {
      final t = ((x + y) / (2 * (_size - 1))).clamp(0, 1).toDouble();
      final r = (topLeft.r + (bottomRight.r - topLeft.r) * t).round();
      final g = (topLeft.g + (bottomRight.g - topLeft.g) * t).round();
      final b = (topLeft.b + (bottomRight.b - topLeft.b) * t).round();
      image.setPixel(x, y, img.ColorRgba8(r, g, b, 255));
    }
  }

  // Subtle vignette
  final cx = (_size - 1) / 2.0;
  final cy = (_size - 1) / 2.0;
  final maxD = math.sqrt(cx * cx + cy * cy);
  for (var y = 0; y < _size; y++) {
    for (var x = 0; x < _size; x++) {
      final d = math.sqrt(math.pow(x - cx, 2) + math.pow(y - cy, 2));
      final v = (1.0 - (d / maxD) * 0.22).clamp(0.78, 1.0);
      final p = image.getPixel(x, y);
      image.setPixel(
        x,
        y,
        img.ColorRgba8((p.r * v).round(), (p.g * v).round(), (p.b * v).round(), 255),
      );
    }
  }
}

void _drawBook(img.Image image) {
  final white = img.ColorRgba8(255, 255, 255, 255);
  final page = img.ColorRgba8(245, 248, 255, 255);
  final outline = img.ColorRgba8(15, 23, 42, 120);

  final w = (_size * 0.62).round();
  final h = (_size * 0.42).round();
  final x0 = ((_size - w) / 2).round();
  final y0 = (_size * 0.42).round();
  final r = (_size * 0.05).round();

  _roundedRectFilled(image, x0, y0, w, h, r, white);
  _roundedRectFilled(image, x0 + (w * 0.04).round(), y0 + (h * 0.08).round(), (w * 0.92).round(),
      (h * 0.84).round(), r - 6, page);

  // Spine
  final spineX = x0 + (w / 2).round();
  img.drawLine(image, x1: spineX, y1: y0 + (h * 0.10).round(), x2: spineX, y2: y0 + (h * 0.90).round(), color: outline, thickness: 6);

  // Page lines
  for (var i = 0; i < 6; i++) {
    final yy = y0 + (h * (0.24 + i * 0.10)).round();
    img.drawLine(
      image,
      x1: x0 + (w * 0.10).round(),
      y1: yy,
      x2: spineX - (w * 0.08).round(),
      y2: yy,
      color: img.ColorRgba8(15, 23, 42, 40),
      thickness: 4,
    );
    img.drawLine(
      image,
      x1: spineX + (w * 0.08).round(),
      y1: yy,
      x2: x0 + (w * 0.90).round(),
      y2: yy,
      color: img.ColorRgba8(15, 23, 42, 40),
      thickness: 4,
    );
  }
}

void _drawCap(img.Image image) {
  final dark = img.ColorRgba8(15, 23, 42, 210);
  final accent = img.ColorRgba8(255, 255, 255, 220);

  final cx = (_size * 0.50).round();
  final cy = (_size * 0.28).round();

  final hatW = (_size * 0.34).round();
  final hatH = (_size * 0.08).round();
  final baseW = (_size * 0.18).round();
  final baseH = (_size * 0.06).round();

  // Mortarboard (parallelogram)
  final x0 = cx - (hatW / 2).round();
  final y0 = cy - (hatH / 2).round();
  final skew = (hatW * 0.12).round();
  final p1 = img.Point(x0 + skew, y0);
  final p2 = img.Point(x0 + hatW, y0 + (hatH * 0.35).round());
  final p3 = img.Point(x0 + hatW - skew, y0 + hatH);
  final p4 = img.Point(x0, y0 + (hatH * 0.65).round());
  img.fillPolygon(image, vertices: [p1, p2, p3, p4], color: dark);

  // Cap base
  final bx0 = cx - (baseW / 2).round();
  final by0 = cy + (hatH * 0.55).round();
  _roundedRectFilled(image, bx0, by0, baseW, baseH, (baseH * 0.4).round(), dark);

  // Tassel
  final tasselX = cx + (hatW * 0.22).round();
  final tasselY = cy + (hatH * 0.15).round();
  img.drawLine(image, x1: tasselX, y1: tasselY, x2: tasselX + (hatW * 0.10).round(), y2: tasselY + (hatH * 2.2).round(), color: accent, thickness: 6);
  img.fillCircle(image, x: tasselX + (hatW * 0.10).round(), y: tasselY + (hatH * 2.2).round(), radius: (hatH * 0.32).round(), color: accent);
}

void _drawAccents(img.Image image) {
  final glow = img.ColorRgba8(255, 255, 255, 110);
  final r = (_size * 0.03).round();

  // Small “sparkles” around the cap/book area.
  img.fillCircle(image, x: (_size * 0.18).round(), y: (_size * 0.22).round(), radius: r, color: glow);
  img.fillCircle(image, x: (_size * 0.82).round(), y: (_size * 0.24).round(), radius: (r * 0.75).round(), color: glow);
  img.fillCircle(image, x: (_size * 0.22).round(), y: (_size * 0.64).round(), radius: (r * 0.70).round(), color: glow);
  img.fillCircle(image, x: (_size * 0.80).round(), y: (_size * 0.62).round(), radius: (r * 0.85).round(), color: glow);
}

void _roundedRectFilled(img.Image image, int x, int y, int w, int h, int radius, img.Color color) {
  img.fillRect(image, x1: x + radius, y1: y, x2: x + w - radius, y2: y + h, color: color);
  img.fillRect(image, x1: x, y1: y + radius, x2: x + w, y2: y + h - radius, color: color);
  img.fillCircle(image, x: x + radius, y: y + radius, radius: radius, color: color);
  img.fillCircle(image, x: x + w - radius, y: y + radius, radius: radius, color: color);
  img.fillCircle(image, x: x + radius, y: y + h - radius, radius: radius, color: color);
  img.fillCircle(image, x: x + w - radius, y: y + h - radius, radius: radius, color: color);
}

