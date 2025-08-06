import 'package:baraka/data/models/position.dart';
import 'package:baraka/presentation/widgets/portfolio_card_widget.dart';
import 'package:flutter/material.dart';

class PositionListWidget extends StatelessWidget {
  final List<Position> positions;

  const PositionListWidget({
    super.key,
    required this.positions,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Positions',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: positions.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return PortfolioCardWidget(position: positions[index]);
            },
          ),
        ],
      ),
    );
  }
}

