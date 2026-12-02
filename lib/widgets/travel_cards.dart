import 'package:flutter/material.dart';

import '../data/travel_data.dart';
import '../styles/app_styles.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.title, {super.key, this.onViewAll});
  final String title;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(title, style: AppStyles.section),
      if (onViewAll != null)
        TextButton(
          onPressed: onViewAll,
          child: const Text('View all', style: TextStyle(color: AppColors.blue)),
        ),
    ],
  );
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton(this.label, {super.key, required this.onPressed});
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    height: 52,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
    ),
  );
}

class DottedLine extends StatelessWidget {
  const DottedLine({super.key, this.color = Colors.white});
  final Color color;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final count = (constraints.maxWidth / 9).floor().clamp(1, 100);
      return Row(
        children: List.generate(count, (_) => Expanded(
          child: Container(
            height: 1,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            color: color,
          ),
        )),
      );
    },
  );
}

class TicketCard extends StatelessWidget {
  const TicketCard(this.ticket, {super.key, this.width, this.onTap});
  final Ticket ticket;
  final double? width;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 15),
            decoration: const BoxDecoration(
              color: AppColors.blue,
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              children: [
                _AirportCode(ticket.fromCode, ticket.fromCity, align: CrossAxisAlignment.start),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        const Icon(Icons.flight, color: Colors.white, size: 24),
                        const SizedBox(height: 3),
                        const DottedLine(color: Colors.white70),
                        const SizedBox(height: 5),
                        Text(ticket.duration, style: const TextStyle(color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ),
                ),
                _AirportCode(ticket.toCode, ticket.toCity, align: CrossAxisAlignment.end),
              ],
            ),
          ),
          SizedBox(
            height: 18,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                const Column(children: [
                  Expanded(child: ColoredBox(color: AppColors.blue)),
                  Expanded(child: ColoredBox(color: AppColors.coral)),
                ]),
                const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: DottedLine(color: Colors.white70),
                  ),
                ),
                Positioned(left: -9, top: 0, child: _cutout()),
                Positioned(right: -9, top: 0, child: _cutout()),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(20, 11, 20, 18),
            decoration: const BoxDecoration(
              color: AppColors.coral,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _TicketValue('DATE', ticket.date),
                _TicketValue('DEPARTURE', ticket.departureTime),
                _TicketValue('NUMBER', ticket.number.toString().padLeft(2, '0')),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  static Widget _cutout() => const CircleAvatar(
    radius: 9, backgroundColor: AppColors.background,
  );
}

class _AirportCode extends StatelessWidget {
  const _AirportCode(this.code, this.city, {required this.align});
  final String code;
  final String city;
  final CrossAxisAlignment align;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: align,
    children: [
      Text(code, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
      const SizedBox(height: 4),
      Text(city, style: const TextStyle(color: Colors.white70, fontSize: 12)),
    ],
  );
}

class _TicketValue extends StatelessWidget {
  const _TicketValue(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(value, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
      const SizedBox(height: 5),
      Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)),
    ],
  );
}

class HotelCard extends StatelessWidget {
  const HotelCard(this.hotel, {super.key, this.width = 190, this.onTap});
  final Hotel hotel;
  final double width;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    height: 270,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(hotel.image, fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(gradient: LinearGradient(
                begin: Alignment.topCenter, end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xCC1E2B3C)],
                stops: [0.45, 1],
              )),
            ),
            Positioned(
              top: 12, right: 12,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  child: Row(children: [
                    const Icon(Icons.star, color: Color(0xFFF2AF4D), size: 14),
                    const SizedBox(width: 3),
                    Text(hotel.rating.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 11)),
                  ]),
                ),
              ),
            ),
            Positioned(
              left: 14, right: 14, bottom: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(hotel.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 5),
                  Text(hotel.city, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 7),
                  Text('\$${hotel.price}/night',
                    style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
