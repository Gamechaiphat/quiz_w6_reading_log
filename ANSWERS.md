# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: นายไชยภัทร อ่อนวันนา
รหัสนักศึกษา: 67103150
ค่าของฉัน (จาก lib/config.dart): minTitle = 3 · maxPages = 300

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- วางโค้ด validateTitle ของฉัน (ไฟล์:บรรทัด): `lib/validators.dart:5-12`

```dart
String? validateTitle(String? v) {
  final title = (v ?? '').trim();
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}
```

- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ `"  Go"` (หลัง trim เหลือ 2 ตัว) ข้อความ error ที่ขึ้น: `ชื่อต้องยาวอย่างน้อย 3 ตัวอักษร`  → screenshots/s2_error.png
- input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ `"  SQL  "` (หลัง trim เหลือ 3 ตัว)
- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: TODO(เขียนเอง)

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (ไฟล์:บรรทัด): `lib/screens/home_screen.dart:37` → `setState(() => book.finished = true);`
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน b.finished = true ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม: กลับมา Home แล้วจอเหมือนเดิม ตัวนับยังเป็น 0/1 ไม่ขีดฆ่า ไอคอนไม่เปลี่ยน แต่พอเพิ่มหนังสืออีกเล่ม ตัวนับกลายเป็น 1/2 · ทำไม: TODO(เขียนเอง)
- (ใส่ setState กลับคืนก่อนส่ง)

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (ไฟล์:บรรทัด): `lib/screens/home_screen.dart:20-28`

```dart
Future<void> _openAdd() async {
  final newBook = await Navigator.push<Book>(
    context,
    MaterialPageRoute(builder: (_) => const AddScreen()),
  );
  if (!mounted) return;
  if (newBook == null) return; // Back was pressed
  setState(() => _books.add(newBook));
}
```

- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ: ได้ `null` · จัดการที่ `lib/screens/home_screen.dart:26` (return ออกก่อนถึง setState จึงไม่มีอะไรถูกเพิ่ม)
- ทำไมต้องตรวจ mounted หลัง await: TODO(เขียนเอง)

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งอะไรให้ DetailScreen และส่งทางไหน (ไฟล์:บรรทัด): ส่ง `Book` ของแถวที่แตะ ผ่าน constructor `DetailScreen(book: book)` ที่ `lib/screens/home_screen.dart:33` · ฝั่งรับอยู่ที่ `lib/screens/detail_screen.dart:7`
- DetailScreen ส่งอะไรกลับ (ไฟล์:บรรทัด): ส่ง `true` ด้วย `Navigator.pop(context, true)` ที่ `lib/screens/detail_screen.dart:27` (ถ้ากด Back จะได้ `null`)
- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen: อยู่ใน `_HomeScreenState` ที่ `lib/screens/home_screen.dart:18` · TODO(เขียนเอง)
- controller ถูก dispose ที่ไหน (ไฟล์:บรรทัด): ใน `dispose()` ของ `_AddScreenState` · `_titleInput` ที่ `lib/screens/add_screen.dart:21` และ `_pagesInput` ที่ `lib/screens/add_screen.dart:22`

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
- ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน: ใช้ Claude Code เขียนโค้ด P1–P6 และ test, หาเลขบรรทัด, กรอกส่วนที่เป็นข้อเท็จจริงใน A1–A4 และถ่ายภาพหน้าจอจาก emulator
- ตรวจหรือแก้อะไรเองหลังได้คำตอบ: TODO(เขียนเอง)
