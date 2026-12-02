import 'package:flutter/material.dart';

import '../data/travel_data.dart';
import '../styles/app_styles.dart';
import '../widgets/travel_cards.dart';
import 'hotel_screens.dart';
import 'ticket_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onSearchTap,
    required this.onTicketsTap,
  });

  final VoidCallback onSearchTap;
  final VoidCallback onTicketsTap;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Good morning', style: AppStyles.greeting),
                  SizedBox(height: 5),
                  Text('Book Tickets', style: AppStyles.headline),
                ],
              ),
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/logo.png'),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          InkWell(
            onTap: onSearchTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: const Row(children: [
                Icon(Icons.search, color: AppColors.blue),
                SizedBox(width: 12),
                Text('Search for flights or hotels', style: AppStyles.muted),
              ]),
            ),
          ),
          const SizedBox(height: 25),
          SectionHeading('Upcoming Flights', onViewAll: onTicketsTap),
          const SizedBox(height: 12),
          SizedBox(
            height: 200,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              itemCount: tickets.length,
              separatorBuilder: (_, _) => const SizedBox(width: 16),
              itemBuilder: (context, index) => Center(
                child: TicketCard(
                  tickets[index],
                  width: 305,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => TicketDetailScreen(ticket: tickets[index]),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          SectionHeading(
            'Hotels',
            onViewAll: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const HotelListScreen()),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 270,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              itemCount: hotels.length,
              separatorBuilder: (_, _) => const SizedBox(width: 16),
              itemBuilder: (context, index) => HotelCard(
                hotels[index],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => HotelDetailScreen(hotel: hotels[index]),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
