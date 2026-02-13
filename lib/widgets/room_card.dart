import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/room.dart';

class RoomCard extends StatelessWidget {
  final Room room;

  const RoomCard({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: room.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(room.name, style: const TextStyle(fontWeight: FontWeight.w600)),
              const Spacer(),

              // arrow icon 
              SvgPicture.asset(
                'assets/icons/frame.svg',
                width: 18,
                height: 18,

                // If SVG looks dark/invisible, uncomment:
                // colorFilter: const ColorFilter.mode(Colors.white70, BlendMode.srcIn),
              ),
            ],
          ),
          const Spacer(),
          Text(
            "${room.setTemp.toStringAsFixed(1)}°C",
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            room.isOff ? "Off" : "Inside now ${room.insideNow.toStringAsFixed(1)}°",
            style: const TextStyle(color: Colors.white54),
          ),
        ],
      ),
    );
  }
}
