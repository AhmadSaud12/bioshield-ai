class User {
  final String id;
  final String name;
  final String role;
  final String email;
  final String? phone;
  final String? farmId;
  final String? zoneId;
  final DateTime createdAt;
  final bool isActive;

  User({
    required this.id,
    required this.name,
    required this.role,
    required this.email,
    this.phone,
    this.farmId,
    this.zoneId,
    required this.createdAt,
    this.isActive = true,
  });
}
