double referralBonusRate(int referralsCount){
  // first = 20%, each new invite +5%, cap 70%
  final rate = 0.20 + (referralsCount.clamp(0, 10) * 0.05);
  return rate > 0.70 ? 0.70 : rate;
}