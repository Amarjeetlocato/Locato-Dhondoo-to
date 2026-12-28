import 'package:flutter/material.dart';
import 'package:locato/features/services/presentation/widgets/discovery_service_card.dart';

class ServiceCardWidget extends StatelessWidget {
  final dynamic service;
  const ServiceCardWidget({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return DiscoveryServiceCard(service: service);
  }
}
