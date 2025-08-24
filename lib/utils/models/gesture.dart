import 'package:flutter/material.dart';

class GestureTutorial {
  final String name;

  final String label;

  final IconData icon;

  const GestureTutorial({
    required this.name,
    required this.label,
    required this.icon,
  });

  factory GestureTutorial.fromMap(Map<String, dynamic> map) {
    return GestureTutorial(
      name: map['name'] as String,
      label: map['label'] as String,
      icon: map['icon'] as IconData,
    );
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'label': label, 'icon': icon};
  }

  GestureTutorial copyWith({String? name, String? label, IconData? icon}) {
    return GestureTutorial(
      name: name ?? this.name,
      label: label ?? this.label,
      icon: icon ?? this.icon,
    );
  }

  @override
  String toString() {
    return 'GestureTutorial(name: $name, label: $label)';
  }
}
