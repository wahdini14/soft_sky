enum Condition { sunny, partly, cloudy, rainy }

Condition conditionFromCode(int c) {
  if (c == 0) return Condition.sunny;
  if (c <= 2) return Condition.partly;
  if (c == 3 || c == 45 || c == 48) return Condition.cloudy;
  return Condition.rainy; // 51+ gerimis, hujan, salju, badai
}

String labelOf(Condition c) => switch (c) {
      Condition.sunny => 'Sunny',
      Condition.partly => 'Partly Cloudy',
      Condition.cloudy => 'Cloudy',
      Condition.rainy => 'Rainy',
    };

/// Path ilustrasi: assets/illustrations/sunny.svg, partly.svg, dst.
String assetOf(Condition c) => 'assets/illustrations/${c.name}.svg';

/// Derajat arah angin menjadi N, NE, E, dst.
String compass(int deg) {
  const dirs = ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'];
  return dirs[((deg + 22.5) / 45).floor() % 8];
}

String uvLabel(double uv) {
  if (uv < 3) return 'Low';
  if (uv < 6) return 'Moderate';
  if (uv < 8) return 'High';
  if (uv < 11) return 'Very High';
  return 'Extreme';
}