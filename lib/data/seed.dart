import '../models/field_spec.dart';
import '../models/item.dart';
import '../models/schema.dart';
import '../utils/dates.dart';

const _rows = <List<Object>>[
  ['Algorithms', 50, 1, 0],
  ['Reading', 25, 0, -1],
  ['Flutter', 90, 3, -1],
  ['Math', 15, 4, -2],
];

List<Item> seedItems() => [
      for (var r = 0; r < _rows.length; r++)
        Item(id: 'seed-$r', values: {
          for (var i = 0; i < fields.length; i++)
            fields[i].key: fields[i].type == FieldType.date ? isoInDays(_rows[r][i] as int) : _rows[r][i],
        }),
    ];
