enum Condition { sunny, partly, cloudy, rainy }

Condition conditionFromCode(int c) {
  if (c == 0) return Condition.sunny;
  if (c <= 2) return Condition.partly;
  if (c == 3 || c == 45 || c == 48) return Condition.cloudy;
  return Condition.rainy; // 51+ gerimis, hujan, badai
}

String labelOf(Condition c) => switch (c) {
  Condition.sunny => 'Sunny',
  Condition.partly => 'Partly Cloudy',
  Condition.cloudy => 'Cloudy',
  Condition.rainy => 'Rainy',
};