import '../models/item.dart';
import '../utils/dates.dart';

List<String> insights(List<Item> all) {
  final total = all.fold<num>(0, (t, x) => t + x.number('minutes'));
  var streak = 0;
  while (all.any((x) => daysUntil(x.date('on')) == -streak)) {
    streak++;
  }
  return ['$total focused minute(s)', 'Current streak: $streak day(s)'];
}
