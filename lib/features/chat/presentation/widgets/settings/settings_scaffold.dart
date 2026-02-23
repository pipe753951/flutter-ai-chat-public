import 'package:flutter/material.dart';
import 'package:yes_no_app/features/shared/widgets/shared_widgets.dart';

class SettingsScaffold extends StatelessWidget {
  /// [AppBar] title.
  final String title;

  /// List of [Widget] to show in [SettingsScaffold].
  final List<Widget> body;

  /// [SettingsScaffold] body items spacing.
  final double bodySpacing;

  /// Is loading this screen?
  final bool loading;

  SettingsScaffold({
    super.key,
    required this.body,
    this.title = 'Settings',
    this.bodySpacing = 16,
    this.loading = false,
  });

  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    body.insert(
      0,
      AnimatedOpacityFromScrollPosition(
        scrollController: scrollController,
        maxScroll: 40,
        reverseOpacity: true,
        child: DisplaySmallText(padding: EdgeInsets.only(top: 20), text: title),
      ),
    );

    if (loading) {
      return Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Center(child: CircularProgressIndicator(year2023: false)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: AnimatedOpacityFromScrollPosition(
          scrollController: scrollController,
          maxScroll: 70,
          child: Text(title),
        ),
      ),
      body: SingleChildScrollView(
        controller: scrollController,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            spacing: bodySpacing,
            children: body,
          ),
        ),
      ),
    );
  }
}
