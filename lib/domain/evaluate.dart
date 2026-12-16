import '../models/item.dart';
import '../models/result.dart';

Result evaluate(Item x, List<Item> all) {
  final score = (x.number('minutes') * 2 - x.number('breaks') * 15).round();
  return Result(score, score >= 80 ? 'Tall tree' : score >= 40 ? 'Young tree' : 'Seedling', ['${x.number('minutes')} minutes, ${x.number('breaks')} interruption(s)']);
}
