import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marker/app/app_tab_bar.dart';
import 'package:marker/app/routes.dart';

void main() {
  testWidgets('shows primary tabs in order', (tester) async {
    await tester.pumpWidget(
      const CupertinoApp(
        home: Align(
          alignment: Alignment.bottomCenter,
          child: MarkerTabBar(activeRoute: AppRoute.library),
        ),
      ),
    );

    final browserCenter = tester.getCenter(find.text('Browser')).dx;
    final feedsCenter = tester.getCenter(find.text('Feeds')).dx;
    final libraryCenter = tester.getCenter(find.text('Library')).dx;
    final bookmarksCenter = tester.getCenter(find.text('Bookmarks')).dx;
    final annotationsCenter = tester.getCenter(find.text('Annotations')).dx;
    final settingsCenter = tester.getCenter(find.text('Settings')).dx;

    expect(browserCenter, lessThan(feedsCenter));
    expect(feedsCenter, lessThan(libraryCenter));
    expect(libraryCenter, lessThan(bookmarksCenter));
    expect(bookmarksCenter, lessThan(annotationsCenter));
    expect(annotationsCenter, lessThan(settingsCenter));
  });
}
