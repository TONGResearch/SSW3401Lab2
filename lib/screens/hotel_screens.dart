import 'package:flutter/material.dart';

import '../data/travel_data.dart';
import '../styles/app_styles.dart';
import '../widgets/travel_cards.dart';

class HotelListScreen extends StatelessWidget {
  const HotelListScreen({super.key, this.query = ''});
  final String query;

  @override
  Widget build(BuildContext context) {
    final matches = hotels.where((hotel) => query.isEmpty ||
      hotel.city.toLowerCase().contains(query.toLowerCase()) ||
      hotel.name.toLowerCase().contains(query.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Hotels')),
      body: matches.isEmpty
          ? const Center(child: Text('No hotels found', style: AppStyles.muted))
          : GridView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: matches.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 260,
                mainAxisExtent: 270,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
              ),
              itemBuilder: (context, index) => HotelCard(
                matches[index],
                width: double.infinity,
                onTap: () => Navigator.push(context, MaterialPageRoute<void>(
                  builder: (_) => HotelDetailScreen(hotel: matches[index]),
                )),
              ),
            ),
    );
  }
}

class HotelDetailScreen extends StatelessWidget {
  const HotelDetailScreen({super.key, required this.hotel});
  final Hotel hotel;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: CustomScrollView(slivers: [
      SliverAppBar(
        expandedHeight: 330,
        pinned: true,
        flexibleSpace: FlexibleSpaceBar(
          background: Image.asset(hotel.image, fit: BoxFit.cover),
        ),
      ),
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(hotel.name, style: AppStyles.headline),
              const SizedBox(height: 8),
              Row(children: [
                const Icon(Icons.location_on_outlined, color: AppColors.blue, size: 18),
                Text(hotel.city, style: AppStyles.muted),
                const Spacer(),
                const Icon(Icons.star, color: Color(0xFFF2AF4D), size: 18),
                Text(hotel.rating.toStringAsFixed(1), style: AppStyles.body),
              ]),
              const SizedBox(height: 25),
              const Text('About this hotel', style: AppStyles.section),
              const SizedBox(height: 12),
              Text(hotel.description, style: AppStyles.body),
              const SizedBox(height: 25),
              const Text('More places to explore', style: AppStyles.section),
              const SizedBox(height: 14),
              SizedBox(
                height: 210,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: hotels.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) => ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(hotels[index].image, width: 165, fit: BoxFit.cover),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text('From \$${hotel.price} / night', style: AppStyles.section),
            ],
          ),
        ),
      ),
    ]),
  );
}
