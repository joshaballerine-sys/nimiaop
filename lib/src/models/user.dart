class User {
  final String email;
  final String refCode;
  final DateTime createdAt;
  double capital;
  double displayProfit;
  DateTime? lockUntil;
  int invites;
  double bonusRate; // e.g., 0.2 .. 0.7

  User({
    required this.email,
    required this.refCode,
    required this.createdAt,
    this.capital = 0,
    this.displayProfit = 0,
    this.lockUntil,
    this.invites = 0,
    this.bonusRate = 0.2,
  });
}