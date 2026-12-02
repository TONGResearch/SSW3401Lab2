import 'package:flutter/material.dart';

import '../styles/app_styles.dart';
import '../widgets/travel_cards.dart';
import 'hotel_screens.dart';
import 'tickets_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _departure = TextEditingController();
  final _arrival = TextEditingController();
  final _hotelCity = TextEditingController();
  bool _findTickets = true;

  @override
  void dispose() {
    _departure.dispose();
    _arrival.dispose();
    _hotelCity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('What are you\nlooking for?', style: AppStyles.headline),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(12),
            ),
            child: Row(children: [
              _tab('Airline tickets', true),
              _tab('Hotels', false),
            ]),
          ),
          const SizedBox(height: 30),
          if (_findTickets) ...[
            _searchField(_departure, 'Departure', Icons.flight_takeoff),
            const SizedBox(height: 15),
            _searchField(_arrival, 'Arrival', Icons.flight_land),
            const SizedBox(height: 22),
            PrimaryButton('Find tickets', onPressed: () {
              FocusScope.of(context).unfocus();
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => TicketResultsScreen(
                    departure: _departure.text.trim(),
                    arrival: _arrival.text.trim(),
                  ),
                ),
              );
            }),
          ] else ...[
            _searchField(_hotelCity, 'City or destination', Icons.hotel_outlined),
            const SizedBox(height: 22),
            PrimaryButton('Find hotels', onPressed: () {
              FocusScope.of(context).unfocus();
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => HotelListScreen(query: _hotelCity.text.trim()),
                ),
              );
            }),
          ],
          const SizedBox(height: 44),
          const Text('Travel with comfort', style: AppStyles.section),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(children: [
              Icon(Icons.airline_seat_recline_extra, size: 60, color: AppColors.blue),
              SizedBox(width: 18),
              Expanded(
                child: Text(
                  'Find the right flight and a great place to stay.',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.ink),
                ),
              ),
            ]),
          ),
        ],
      ),
    ),
  );

  Widget _tab(String label, bool ticketTab) => Expanded(
    child: InkWell(
      onTap: () => setState(() => _findTickets = ticketTab),
      borderRadius: BorderRadius.circular(9),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: _findTickets == ticketTab ? AppColors.blue : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          label, textAlign: TextAlign.center,
          style: TextStyle(
            color: _findTickets == ticketTab ? Colors.white : AppColors.muted,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ),
  );

  Widget _searchField(TextEditingController controller, String hint, IconData icon) => TextField(
    controller: controller,
    textInputAction: TextInputAction.search,
    decoration: InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: AppColors.blue),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
