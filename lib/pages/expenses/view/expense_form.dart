import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/expense_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/expenses/provider/expenses_notifier.dart';
import 'package:smart_pet_care/pages/expenses/repo/expenses_repo.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// route argument : the day tapped , and the entry when editing
class ExpenseFormArgs {
  final DateTime date;
  final ExpenseItem? item;
  const ExpenseFormArgs({required this.date, this.item});
}

// add / edit one entry , pops true after a save or delete so the calendar reloads
class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final _amount = TextEditingController();
  final _note = TextEditingController();
  ExpenseItem? _item;
  String _kind = 'expense';
  String _category = 'other';
  DateTime _date = dateOnly(DateTime.now());
  String? _amountError;
  bool _saving = false;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    var args = ModalRoute.of(context)?.settings.arguments;
    if (args is! ExpenseFormArgs) return;
    _date = dateOnly(args.date);
    var item = args.item;
    if (item == null) return;
    _item = item;
    _kind = item.kind;
    _category = item.category;
    _date = item.date;
    _note.text = item.note ?? '';
    double a = item.amount;
    _amount.text = a == a.roundToDouble()
        ? a.toStringAsFixed(0)
        : a.toStringAsFixed(2);
  }

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  void _setKind(String kind) {
    if (kind == _kind) return;
    setState(() {
      _kind = kind;
      // the other list may not have it (exp : food is expense only)
      if (!categoriesFor(kind).contains(_category)) _category = 'other';
    });
  }

  Future<void> _pickDate() async {
    var picked = await showDateCalendar(
      context,
      initial: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(DateTime.now().year + 5, 12, 31),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _save() async {
    double? amount = double.tryParse(_amount.text.trim());
    if (amount == null || amount <= 0) {
      setState(() => _amountError = tr.expAmountError);
      return;
    }
    setState(() => _saving = true);
    try {
      await ExpensesRepo.save(
        id: _item?.id,
        kind: _kind,
        amount: amount,
        category: _category,
        note: _note.text.trim().isEmpty ? null : _note.text.trim(),
        date: _date,
      );
      toastInfo(msg: tr.expSaved);
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      toastInfo(msg: ExpensesNotifier.errorMessage(e));
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    bool ok = await confirmDialog(
      context,
      title: tr.expDeleteTitle,
      message: tr.expDeleteMsg,
      confirmText: tr.delete,
    );
    if (!ok || !mounted) return;
    setState(() => _saving = true);
    try {
      await ExpensesRepo.delete(_item!.id);
      toastInfo(msg: tr.expDeleted);
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      toastInfo(msg: ExpensesNotifier.errorMessage(e));
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    bool income = _kind == 'income';
    Color color = income
        ? AppColors.primaryElementStatus
        : AppColors.primaryElementError;

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: buildAppBar(
        title: _item == null ? tr.expNewEntry : tr.expEditEntry,
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.only(top: 12.h, bottom: 24.h),
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: segmentedToggle(
                options: [
                  (tr.expTypeExpense, Icons.remove_circle_outline),
                  (tr.expIncome, Icons.add_circle_outline),
                ],
                selected: income ? 1 : 0,
                onChange: (i) => _setKind(i == 1 ? 'income' : 'expense'),
              ),
            ),
            formLabel(tr.expAmount),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: TextField(
                controller: _amount,
                autofocus: _item == null,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r'^\d{0,8}(\.\d{0,2})?'),
                  ),
                ],
                onChanged: (_) {
                  if (_amountError != null) {
                    setState(() => _amountError = null);
                  }
                },
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
                decoration: InputDecoration(
                  hintText: "0.00",
                  prefixText: "${income ? '+' : '-'} RM ",
                  prefixStyle: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                  errorText: _amountError,
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.grey.withValues(alpha: 0.3),
                    ),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: color, width: 2),
                  ),
                ),
              ),
            ),
            formLabel(tr.expCategory),
            chipWrap([
              for (var c in categoriesFor(_kind))
                selectChip(
                  label: categoryName(c),
                  icon: categoryIcon(c),
                  selected: c == _category,
                  onTap: () => setState(() => _category = c),
                ),
            ]),
            formLabel(tr.expDate),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: pickerField(
                icon: Icons.calendar_today_outlined,
                text: formatFullDate(_date),
                onTap: _pickDate,
              ),
            ),
            formLabel(tr.expNote),
            formTextField(
              controller: _note,
              hintText: tr.expNoteHint,
              onChanged: (_) {},
              icon: Icons.notes,
              maxLines: 3,
              maxLength: 300,
            ),
            SizedBox(height: 28.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primaryElement,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
                onPressed: _saving ? null : _save,
                child: _saving
                    ? SizedBox(
                        width: 18.w,
                        height: 18.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(tr.save, style: TextStyle(fontSize: 16.sp)),
              ),
            ),
            if (_item != null)
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0),
                child: TextButton.icon(
                  onPressed: _saving ? null : _delete,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primaryElementError,
                  ),
                  icon: const Icon(Icons.delete_outline),
                  label: Text(tr.delete),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
