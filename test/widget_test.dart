import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workflow_apk/main.dart'; // samakan dengan import lama Anda

void main() {
  testWidgets('Tampilan awal kosong', (tester) async {
    await tester.pumpWidget(const CatatTugasApp());

    expect(find.text('Belum ada tugas'), findsOneWidget);
    expect(find.text('Belum selesai: 0'), findsOneWidget);
  });

  testWidgets('Judul kosong ditolak', (tester) async {
    await tester.pumpWidget(const CatatTugasApp());

    await tester.tap(find.text('Tambah'));
    await tester.pump();

    expect(find.text('Judul wajib diisi'), findsOneWidget);
    expect(find.text('Belum selesai: 0'), findsOneWidget);
  });

  testWidgets('Tambah, centang, dan hapus tugas', (tester) async {
    await tester.pumpWidget(const CatatTugasApp());

    await tester.enterText(find.byType(TextField), 'Kerjakan modul');
    await tester.tap(find.text('Tambah'));
    await tester.pump();

    expect(find.text('Kerjakan modul'), findsOneWidget);
    expect(find.text('Belum selesai: 1'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(find.text('Belum selesai: 0'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus'));
    await tester.pump();

    expect(find.text('Kerjakan modul'), findsNothing);
    expect(find.text('Belum ada tugas'), findsOneWidget);
  });
}
