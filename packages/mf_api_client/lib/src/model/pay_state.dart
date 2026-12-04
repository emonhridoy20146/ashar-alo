//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Added in 1.14.0 (FR-CUS-012, ADR-035). Payment state, the colour of the customer's map pin, worst first: `bad` = tagged bad/legal in FOS, or a plan's full term is over (final due date passed) with money left; `missed_many` = two or more missed installments (term not over); `missed_one` = one missed installment; `due_today` = an installment falls due today, nothing missed; `on_track` = everything due so far is paid; `paid_off` = nothing left to pay. A missed installment is a past-due line with money left, or a line the ERP rolled forward while the line that took its balance is still unpaid. 
enum PayState {
          /// Added in 1.14.0 (FR-CUS-012, ADR-035). Payment state, the colour of the customer's map pin, worst first: `bad` = tagged bad/legal in FOS, or a plan's full term is over (final due date passed) with money left; `missed_many` = two or more missed installments (term not over); `missed_one` = one missed installment; `due_today` = an installment falls due today, nothing missed; `on_track` = everything due so far is paid; `paid_off` = nothing left to pay. A missed installment is a past-due line with money left, or a line the ERP rolled forward while the line that took its balance is still unpaid. 
      @JsonValue(r'bad')
      bad(r'bad'),
          /// Added in 1.14.0 (FR-CUS-012, ADR-035). Payment state, the colour of the customer's map pin, worst first: `bad` = tagged bad/legal in FOS, or a plan's full term is over (final due date passed) with money left; `missed_many` = two or more missed installments (term not over); `missed_one` = one missed installment; `due_today` = an installment falls due today, nothing missed; `on_track` = everything due so far is paid; `paid_off` = nothing left to pay. A missed installment is a past-due line with money left, or a line the ERP rolled forward while the line that took its balance is still unpaid. 
      @JsonValue(r'missed_many')
      missedMany(r'missed_many'),
          /// Added in 1.14.0 (FR-CUS-012, ADR-035). Payment state, the colour of the customer's map pin, worst first: `bad` = tagged bad/legal in FOS, or a plan's full term is over (final due date passed) with money left; `missed_many` = two or more missed installments (term not over); `missed_one` = one missed installment; `due_today` = an installment falls due today, nothing missed; `on_track` = everything due so far is paid; `paid_off` = nothing left to pay. A missed installment is a past-due line with money left, or a line the ERP rolled forward while the line that took its balance is still unpaid. 
      @JsonValue(r'missed_one')
      missedOne(r'missed_one'),
          /// Added in 1.14.0 (FR-CUS-012, ADR-035). Payment state, the colour of the customer's map pin, worst first: `bad` = tagged bad/legal in FOS, or a plan's full term is over (final due date passed) with money left; `missed_many` = two or more missed installments (term not over); `missed_one` = one missed installment; `due_today` = an installment falls due today, nothing missed; `on_track` = everything due so far is paid; `paid_off` = nothing left to pay. A missed installment is a past-due line with money left, or a line the ERP rolled forward while the line that took its balance is still unpaid. 
      @JsonValue(r'due_today')
      dueToday(r'due_today'),
          /// Added in 1.14.0 (FR-CUS-012, ADR-035). Payment state, the colour of the customer's map pin, worst first: `bad` = tagged bad/legal in FOS, or a plan's full term is over (final due date passed) with money left; `missed_many` = two or more missed installments (term not over); `missed_one` = one missed installment; `due_today` = an installment falls due today, nothing missed; `on_track` = everything due so far is paid; `paid_off` = nothing left to pay. A missed installment is a past-due line with money left, or a line the ERP rolled forward while the line that took its balance is still unpaid. 
      @JsonValue(r'on_track')
      onTrack(r'on_track'),
          /// Added in 1.14.0 (FR-CUS-012, ADR-035). Payment state, the colour of the customer's map pin, worst first: `bad` = tagged bad/legal in FOS, or a plan's full term is over (final due date passed) with money left; `missed_many` = two or more missed installments (term not over); `missed_one` = one missed installment; `due_today` = an installment falls due today, nothing missed; `on_track` = everything due so far is paid; `paid_off` = nothing left to pay. A missed installment is a past-due line with money left, or a line the ERP rolled forward while the line that took its balance is still unpaid. 
      @JsonValue(r'paid_off')
      paidOff(r'paid_off');

  const PayState(this.value);

  final String value;

  @override
  String toString() => value;
}
