import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ListItem {
  final String label;
  final String value;

  const ListItem({required this.label, required this.value});
}

class ListContainer extends StatelessWidget {
  final String? title;
  final List<ListItem> items;

  const ListContainer({super.key, this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null) ...[
          Text(
            title!,
            style: GoogleFonts.notoSans(
              fontSize: 14,
              color: theme.colorScheme.secondary,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 12),
        ],
        Container(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: List.generate(items.length * 2 - 1, (index) {
              if (index.isOdd) {
                // divider
                return Divider(height: 1, color: Colors.black26);
              }

              final item = items[index ~/ 2];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.label,
                      style: GoogleFonts.notoSans(
                        color: Colors.grey,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Flexible(
                      child: Text(
                        item.value,
                        textAlign: TextAlign.right,
                        style: GoogleFonts.notoSans(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
