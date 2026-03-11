import 'package:flutter/material.dart';

class AddToListButton extends StatefulWidget {
  const AddToListButton({super.key});

  @override
  State<AddToListButton> createState() => _AddToListButtonState();
}

class _AddToListButtonState extends State<AddToListButton> {
  bool isBookmarked = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      // Menghilangkan padding agar posisi ikon bisa mepet ke kanan atas 
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      icon: Icon(
        // Saat diklik jadi Icons.bookmark (solid), default Icons.bookmark_border (outline)
        isBookmarked ? Icons.bookmark : Icons.bookmark_border,
        // Saat diklik warna biru, saat default warna hitam (sebagai outline)
        color: isBookmarked ? Colors.blue : Colors.black,
        size: 30, 
      ),
      onPressed: () {
        setState(() {
          isBookmarked = !isBookmarked;
        });

        // Iseng, feedback button add list
        final message = isBookmarked ? "Added to list" : "Removed from list";
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            duration: const Duration(milliseconds: 500),
          ),
        );
      },
    );
  }
}