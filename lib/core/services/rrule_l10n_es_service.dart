import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';
import 'package:rrule/rrule.dart';

class RruleL10nEsService {
  static late final l10n;

  static Future<void> init() async {
    l10n = await RruleL10nEs.create();
  }
}

@immutable
class RruleL10nEs extends RruleL10n {
  const RruleL10nEs._();

  static Future<RruleL10nEs> create() async {
    await initializeDateFormatting('es');
    return const RruleL10nEs._();
  }

  @override
  String get locale => 'es_ES';

  @override
  String frequencyInterval(Frequency frequency, int interval) {
    String plurals({required String one, required String singular}) {
      return switch (interval) {
        1 => one,
        2 => 'Cada dos $singular',
        _ => 'Cada $interval ${singular}s',
      };
    }

    return {
      Frequency.secondly: plurals(one: 'Cada segundo', singular: 'segundo'),
      Frequency.minutely: plurals(one: 'Cada minuto', singular: 'minuto'),
      Frequency.hourly: plurals(one: 'Cada hora', singular: 'hora'),
      Frequency.daily: plurals(one: 'Diariamente', singular: 'día'),
      Frequency.weekly: plurals(one: 'Semanalmente', singular: 'semana'),
      Frequency.monthly: plurals(one: 'Mensualmente', singular: 'mes'),
      Frequency.yearly: plurals(one: 'Anualmente', singular: 'año'),
    }[frequency]!;
  }

  @override
  String until(DateTime until, Frequency frequency) {
    final untilString = formatWithIntl(
      () => DateFormat.yMMMMEEEEd('es').format(until),
    );
    return ', hasta $untilString';
  }

  @override
  String count(int count) {
    return switch (count) {
      1 => ', una vez',
      2 => ', dos veces',
      _ => ', $count veces',
    };
  }

  @override
  String onInstances(String instances) => 'en la $instances instancia';

  @override
  String inMonths(String months, {InOnVariant variant = InOnVariant.simple}) =>
      '${_inVariant(variant)} $months';

  @override
  String inWeeks(String weeks, {InOnVariant variant = InOnVariant.simple}) =>
      '${_inVariant(variant)} la $weeks semana del año';

  String _inVariant(InOnVariant variant) {
    return switch (variant) {
      InOnVariant.simple => 'en',
      InOnVariant.also => 'que también están en',
      InOnVariant.instanceOf => 'de',
    };
  }

  @override
  String onDaysOfWeek(
    String days, {
    bool indicateFrequency = false,
    DaysOfWeekFrequency? frequency = DaysOfWeekFrequency.monthly,
    InOnVariant variant = InOnVariant.simple,
  }) {
    assert(variant != InOnVariant.also);

    final frequencyString = frequency == DaysOfWeekFrequency.monthly
        ? 'mes'
        : 'año';
    final suffix = indicateFrequency ? ' del $frequencyString' : '';
    return '${_onVariant(variant)} $days$suffix';
  }

  @override
  String? get weekdaysString => 'días laborables';

  @override
  String get everyXDaysOfWeekPrefix => 'cada ';

  @override
  String nthDaysOfWeek(Iterable<int> occurrences, String daysOfWeek) {
    if (occurrences.isEmpty) return daysOfWeek;

    final ordinals = list(
      occurrences.map(ordinal).toList(),
      ListCombination.conjunctiveShort,
    );
    return 'los $ordinals $daysOfWeek';
  }

  @override
  String onDaysOfMonth(
    String days, {
    DaysOfVariant daysOfVariant = DaysOfVariant.dayAndFrequency,
    InOnVariant variant = InOnVariant.simple,
  }) {
    final suffix = {
      DaysOfVariant.simple: '',
      DaysOfVariant.day: ' día',
      DaysOfVariant.dayAndFrequency: ' día del mes',
    }[daysOfVariant];
    return '${_onVariant(variant)} el $days$suffix';
  }

  @override
  String onDaysOfYear(
    String days, {
    InOnVariant variant = InOnVariant.simple,
  }) => '${_onVariant(variant)} el $days día del año';

  String _onVariant(InOnVariant variant) {
    return switch (variant) {
      InOnVariant.simple => 'en', // Original value 'el'
      InOnVariant.also => 'que también son',
      InOnVariant.instanceOf => 'de',
    };
  }

  @override
  String list(List<String> items, ListCombination combination) {
    final (two, end) = switch (combination) {
      ListCombination.conjunctiveShort => (' y ', ' y '), // Original value '&'
      ListCombination.conjunctiveLong => (' y ', ', y '),
      ListCombination.disjunctive => (' o ', ', o '),
    };
    return RruleL10n.defaultList(items, two: two, end: end);
  }

  @override
  String ordinal(int number) {
    assert(number != 0);
    if (number == -1) return 'último';

    const ordinals = [
      '',
      '1er',
      '2do',
      '3ro',
      '4to',
      '5to',
      '6to',
      '7mo',
      '8vo',
      '9no',
      '10mo',
      '11mo',
      '12mo',
      '13ro',
      '14to',
      '15to',
      '16to',
      '17mo',
      '18vo',
      '19no',
      '20mo',
      '21ro',
      '22do',
      '23ro',
      '24to',
      '25to',
      '26to',
      '27mo',
      '28vo',
      '29no',
      '30mo',
      '31ro',
    ];

    return ordinals[number.abs()];
  }
}
