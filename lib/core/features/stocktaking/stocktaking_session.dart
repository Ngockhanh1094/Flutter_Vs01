class StocktakingSession {
  final String id; // uuid
  final int warehouseId;
  final String tang;
  final String ke;
  final DateTime createdAt;
  final bool submitted;

  const StocktakingSession({
    required this.id,
    required this.warehouseId,
    required this.tang,
    required this.ke,
    required this.createdAt,
    this.submitted = false,
  });
}
