/// Money is stored in paise (integers). Display uses Indian digit grouping: Rs 2,74,990.
String rupees(num paise) {
  final negative = paise < 0;
  final abs = paise.abs().round();
  final whole = abs ~/ 100;
  final frac = abs % 100;
  final s = whole.toString();
  String grouped;
  if (s.length <= 3) {
    grouped = s;
  } else {
    final last3 = s.substring(s.length - 3);
    var rest = s.substring(0, s.length - 3);
    final parts = <String>[];
    while (rest.length > 2) {
      parts.insert(0, rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) parts.insert(0, rest);
    grouped = '${parts.join(',')},$last3';
  }
  final fraction = frac == 0 ? '' : '.${frac.toString().padLeft(2, '0')}';
  return '${negative ? '-' : ''}₹$grouped$fraction';
}

int discountPercent(int mrpPaise, int pricePaise) => mrpPaise > pricePaise ? ((mrpPaise - pricePaise) * 100 ~/ mrpPaise) : 0;

String warrantyLabel(int months) => months > 0 && months % 12 == 0 ? '${months ~/ 12} year warranty' : '$months month warranty';

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

String formatDateTime(DateTime? d) {
  if (d == null) return '';
  final l = d.toLocal();
  final h = l.hour % 12 == 0 ? 12 : l.hour % 12;
  final ap = l.hour >= 12 ? 'PM' : 'AM';
  return '${l.day} ${_months[l.month - 1]} ${l.year}, $h:${l.minute.toString().padLeft(2, '0')} $ap';
}

String formatDate(DateTime? d) {
  if (d == null) return '';
  final l = d.toLocal();
  return '${l.day} ${_months[l.month - 1]} ${l.year}';
}

DateTime? parseDate(dynamic v) => v == null ? null : DateTime.tryParse(v.toString());

/// Terms of sale shown before buying. They follow the shop's printed bill for each kind of phone; Indian e-commerce rules
/// add the right to return a phone that arrives damaged, dead, not as described or wrong, so that is stated too.
List<String> saleTerms({required bool isNew, int warrantyMonths = 0}) => isNew
    ? const [
        "Warranty is given only by the manufacturer, as per the manufacturer's policy, at the brand's authorised service centre.",
        'BudgetPhonewala is not responsible for the performance or the warranty of the device.',
        'Goods once sold are not taken back unless the manufacturer approves it, or the phone arrives damaged, dead or not the one you ordered (report it within 7 days of delivery).',
        'A phone bought on finance cannot be resold before the EMI is closed.',
      ]
    : [
        if (warrantyMonths > 0)
          '$warrantyMonths month shop warranty from delivery: hardware faults not caused by you are repaired, replaced or refunded. Claim it from your order. Physical or liquid damage is not covered.'
        else
          'Second-hand phone sold as checked: no shop warranty, no guarantee and no exchange.',
        "Any remaining manufacturer warranty can be claimed at the brand's service centre, as per the manufacturer's policy.",
        'If the phone arrives damaged, dead, not as described or not the one you ordered, report it within 7 days of delivery for a return.',
        'GST is charged under the margin scheme for second-hand goods (section 15(5) of the CGST Act read with rule 32(5)).',
        'A phone bought on finance cannot be resold before the EMI is closed.',
      ];
