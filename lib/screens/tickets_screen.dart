import 'package:flutter/material.dart';

import '../data/travel_data.dart';
import '../styles/app_styles.dart';
import '../widgets/travel_cards.dart';
import 'ticket_detail_screen.dart';

class TicketsScreen extends StatefulWidget {
  const TicketsScreen({super.key});

  @override
  State<TicketsScreen> createState() => _TicketsScreenState();
}

class _TicketsScreenState extends State<TicketsScreen> {
  bool _upcoming = true;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 28, 20, 20),
          child: Text('Tickets', style: AppStyles.headline),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(children: [
            _tab('Upcoming', true),
            const SizedBox(width: 10),
            _tab('Previous', false),
          ]),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: _upcoming
              ? ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 5, 20, 30),
                  itemCount: tickets.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 18),
                  itemBuilder: (context, index) => TicketCard(
                    tickets[index],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => TicketDetailScreen(ticket: tickets[index]),
                      ),
                    ),
                  ),
                )
              : const Center(child: Text('No previous tickets', style: AppStyles.muted)),
        ),
      ],
    ),
  );

  Widget _tab(String label, bool upcoming) => Expanded(
    child: InkWell(
      onTap: () => setState(() => _upcoming = upcoming),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: _upcoming == upcoming ? AppColors.blue : Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label, textAlign: TextAlign.center,
          style: TextStyle(
            color: _upcoming == upcoming ? Colors.white : AppColors.muted,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ),
  );
}

class TicketResultsScreen extends StatelessWidget {
  const TicketResultsScreen({
    super.key,
    required this.departure,
    required this.arrival,
  });

  final String departure;
  final String arrival;

  @override
  Widget build(BuildContext context) {
    final results = tickets.where((ticket) {
      final from = departure.toLowerCase();
      final to = arrival.toLowerCase();
      final fromMatches = from.isEmpty ||
          ticket.fromCity.toLowerCase().contains(from) ||
          ticket.fromCode.toLowerCase().contains(from);
      final toMatches = to.isEmpty ||
          ticket.toCity.toLowerCase().contains(to) ||
          ticket.toCode.toLowerCase().contains(to);
      return fromMatches && toMatches;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Flight results')),
      body: results.isEmpty
          ? const Center(child: Text('No flights found', style: AppStyles.muted))
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: results.length,
              separatorBuilder: (_, _) => const SizedBox(height: 18),
              itemBuilder: (context, index) => TicketCard(
                results[index],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => TicketDetailScreen(ticket: results[index]),
                  ),
                ),
              ),
            ),
    );
  }
}
