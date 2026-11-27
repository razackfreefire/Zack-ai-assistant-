import 'package:flutter/material.dart';
import 'theme.dart';

class CentreInfo {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<String> features;

  const CentreInfo({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.features,
  });
}

// Order matches the bottom navigation: tab 1 = Business ... tab 4 = Learning.
const centres = <CentreInfo>[
  CentreInfo(
    title: 'Business Centre',
    subtitle: 'Products, prices and customers',
    icon: Icons.storefront_rounded,
    color: ZColors.blue,
    features: [
      'Product research and ideas',
      'Supplier and dropshipping guidance',
      'Product names and descriptions',
      'Ad ideas, captions and sales scripts',
      'Cost, price and profit calculator',
      'Customer-service replies',
    ],
  ),
  CentreInfo(
    title: 'Personal Assistant',
    subtitle: 'Talk to ZACK by voice',
    icon: Icons.auto_awesome_rounded,
    color: ZColors.purple,
    features: [
      'Voice conversation with on-screen transcript',
      'Clear listening and speaking states',
      'Open supported phone apps',
      'Play music through supported apps',
      'Help place calls, with your confirmation',
      'Floating pearl button over other apps',
    ],
  ),
  CentreInfo(
    title: 'Security Centre',
    subtitle: 'Protect your phone and accounts',
    icon: Icons.shield_rounded,
    color: ZColors.gold,
    features: [
      'Phone and account protection guidance',
      'Understand suspicious activity alerts',
      'Email-security guidance',
      'Android security settings help',
      'Common security risks explained',
    ],
  ),
  CentreInfo(
    title: 'Learning Centre',
    subtitle: 'Languages and new skills',
    icon: Icons.school_rounded,
    color: ZColors.teal,
    features: [
      'English learning',
      'Other languages',
      'Step-by-step lessons',
      'Help with difficult subjects',
      'Learn new skills',
    ],
  ),
];
