import 'package:flutter/material.dart';

class ExploreCard extends StatelessWidget {
  final int index;

  const ExploreCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final colors = [
      const Color(0xFF6C63FF),
      const Color(0xFFFF6B9D),
      const Color(0xFF00D4AA),
      const Color(0xFFFFC107),
      const Color(0xFF9C27B0),
    ];

    final icons = [
      Icons.landscape_rounded,
      Icons.palette_rounded,
      Icons.music_note_rounded,
      Icons.camera_alt_rounded,
      Icons.local_cafe_rounded,
    ];

    final titles = [
      'Nature & Travel',
      'Art & Design',
      'Music & Sound',
      'Photography',
      'Lifestyle',
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: colors[index].withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: colors[index].withOpacity(0.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icons[index], color: colors[index], size: 30),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titles[index],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D3142),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${(index + 1) * 12} items available',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: colors[index],
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
