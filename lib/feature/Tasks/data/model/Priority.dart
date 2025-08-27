// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'Priority.g.dart';

@HiveType(typeId: 1)
class Priority {
  @HiveField(0)
  final String title;

  Priority({required this.title});
}
