import 'config.dart';

/// Title is required and needs at least [minTitle] characters after trim.
/// Returns an error message, or null when the value is valid.
String? validateTitle(String? v) {
  final title = (v ?? '').trim();
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}

/// Pages is a whole number from 1 to [maxPages].
String? validatePages(String? v) {
  // radix: 10 also rejects hex input such as 0x10.
  final pages = int.tryParse((v ?? '').trim(), radix: 10);
  if (pages == null) return 'กรุณากรอกจำนวนหน้าเป็นจำนวนเต็ม';
  if (pages < 1 || pages > maxPages) {
    return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  }
  return null;
}
