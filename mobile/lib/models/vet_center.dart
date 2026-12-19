class VetCenter {
  final String id;
  final String name;
  final String? address;
  final String? phone;
  final String? email;
  final double? latitude;
  final double? longitude;
  final bool isActive;

  VetCenter({
    required this.id,
    required this.name,
    this.address,
    this.phone,
    this.email,
    this.latitude,
    this.longitude,
    this.isActive = true,
  });
}
