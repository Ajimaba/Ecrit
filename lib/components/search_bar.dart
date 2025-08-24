import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final String customHintText;

  const SearchBarWidget({super.key, required this.customHintText});

  @override
  Widget build(BuildContext context) {
    return SearchBar(constraints: BoxConstraints( minHeight: 50),
      backgroundColor: WidgetStatePropertyAll(
        Theme.of(context).colorScheme.primary,
      ),
      elevation: WidgetStatePropertyAll(2),
      leading: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Icon(Icons.search, color: Theme.of(context).colorScheme.surfaceContainer,),
      ),
      hintText: customHintText,
      hintStyle: WidgetStatePropertyAll(
        TextStyle(color: Theme.of(context).colorScheme.secondary),
      ),
      // side: WidgetStatePropertyAll(
      //   BorderSide(color: Theme.of(context).colorScheme.primary),
      // ),
      textStyle: WidgetStatePropertyAll(TextStyle(color: Theme.of(context).colorScheme.secondary)),
    );
  }
}
