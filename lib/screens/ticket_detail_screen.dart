import 'package:flutter/material.dart';

import '../data/travel_data.dart';
import '../styles/app_styles.dart';
import '../widgets/travel_cards.dart';

class TicketDetailScreen extends StatelessWidget {
  const TicketDetailScreen({super.key, required this.ticket});

  final Ticket ticket;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Ticket details')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Your ticket', style: AppStyles.headline),
          const SizedBox(height: 20),
          TicketCard(ticket),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(children: [
              _detailRow('Passenger', ticket.passenger),
              const Divider(height: 28),
              _detailRow('Seat', ticket.seat),
              const Divider(height: 28),
              _detailRow('Flight number', 'BA ${ticket.number.toString().padLeft(3, '0')}'),
              const SizedBox(height: 25),
              const DottedLine(color: AppColors.muted),
              const SizedBox(height: 24),
              SizedBox(
                height: 55,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(44, (index) => Container(
                    width: index % 4 == 0 ? 4 : 2,
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    color: AppColors.ink,
                  )),
                ),
              ),
              const SizedBox(height: 8),
              Text('BA${ticket.number.toString().padLeft(3, '0')}  ${ticket.seat}',
                style: AppStyles.muted),
            ]),
          ),
        ],
      ),
    ),
  );

  Widget _detailRow(String label, String value) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: AppStyles.muted),
      Text(value, style: AppStyles.body),
    ],
  );
}
