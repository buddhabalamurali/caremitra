import 'package:flutter/material.dart';

class CareService {
  final String id;
  final String title;
  final String subtitle;
  final String image;
  final IconData icon;
  final Color color;

  const CareService({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.icon,
    required this.color,
  });

  static const List<CareService> defaultServices = [
    CareService(
      id: 'kids',
      title: 'Kids Care',
      subtitle: 'Loving care for little ones',
      image: 'assets/banners/kids_care_banner.png',
      icon: Icons.child_care_rounded,
      color: Color(0xFFFFE8F0),
    ),
    CareService(
      id: 'elderly',
      title: 'Elder Care',
      subtitle: 'Comfort and support at home',
      image: 'assets/banners/grandparents_care_banner.png',
      icon: Icons.elderly_rounded,
      color: Color(0xFFE4F7E9),
    ),
    CareService(
      id: 'pets',
      title: 'Pet Care',
      subtitle: 'Care for your furry friends',
      image: 'assets/banners/pets_care_banner.png',
      icon: Icons.pets_rounded,
      color: Color(0xFFFFF0D9),
    ),
    CareService(
      id: 'disability',
      title: 'Disability Care',
      subtitle: 'Support for everyday living',
      image: 'assets/banners/disability_care_banner.png',
      icon: Icons.accessible_rounded,
      color: Color(0xFFE1F4FF),
    ),
  ];
}