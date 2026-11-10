import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/expense_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/expenses/provider/expenses_notifier.dart';
import 'package:smart_pet_care/pages/expenses/repo/expenses_repo.dart';
import 'package:smart_pet_care/pages/expenses/view/expense_form.dart';
import 'package:smart_pet_care/pages/expenses/view/widgets/expense_widgets.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// Expenses (Profile) : a month calendar with each day's net under the date
// (green + , red - , grey 0) , the month totals and spending by category.
// Tap a date -> that day's entries , tap one to edit , swipe to delete , or add one.
class Expenses extends ConsumerStatefulWidget {
  const Expenses({super.key});

  @override
  ConsumerState<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends ConsumerState<Expenses> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => ref.read(expensesProvider.notifier).load(),
    );
  }

  // add (item null) or edit , reload the month after a save / delete
  Future<void> _openForm(DateTime day, {ExpenseItem? item}) async {
    var changed = await Navigator.of(context).pushNamed(
      AppRoutesNames.EXPENSE_FORM,
      arguments: ExpenseFormArgs(date: day, item: item),
    );
    if (changed == true && mounted) {
      await ref.read(expensesProvider.notifier).load();
    }
  }

  void _tapDay(DateTime day) {
    var notifier = ref.read(expensesProvider.notifier);
    notifier.selectDay(day);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.primaryBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => _DaySheet(
        day: day,
        onAdd: () => _openForm(day),
        onEdit: (item) => _openForm(day, item: item),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var state = ref.watch(expensesProvider);
    var notifier = ref.read(expensesProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: tr.expenses),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryElement,
        foregroundColor: AppColors.primaryElementText,
        onPressed: () => _openForm(state.selectedDay),
        child: const Icon(Icons.add),
      ),
      body: RefreshIndicator(
        color: AppColors.primaryElement,
        onRefresh: notifier.load,
        child: ListView(
          padding: EdgeInsets.only(top: 12.h, bottom: 90.h),
          children: [
            monthSummary(income: state.income, spending: state.spending),
            SizedBox(height: 14.h),
            expenseCalendar(
              month: state.month,
              gridStart: state.gridStart,
              selectedDay: state.selectedDay,
              dayTotals: state.dayTotals,
              isLoading: state.isLoading,
              onTapDay: _tapDay,
              onChangeMonth: notifier.changeMonth,
            ),
            SizedBox(height: 14.h),
            if (state.errorMsg != null)
              reminderError(state.errorMsg!, notifier.load)
            else
              categoryBreakdown(state.spendingByCategory),
          ],
        ),
      ),
    );
  }
}

// a day's entries , live from the provider so edits show at once
class _DaySheet extends ConsumerWidget {
  final DateTime day;
  final void Function() onAdd;
  final void Function(ExpenseItem item) onEdit;
  const _DaySheet({
    required this.day,
    required this.onAdd,
    required this.onEdit,
  });

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    ExpenseItem item,
  ) async {
    bool ok = await confirmDialog(
      context,
      title: tr.expDeleteTitle,
      message: tr.expDeleteMsg,
      confirmText: tr.delete,
    );
    if (!ok) return;
    try {
      await ExpensesRepo.delete(item.id);
      toastInfo(msg: tr.expDeleted);
    } catch (e) {
      toastInfo(msg: ExpensesNotifier.errorMessage(e));
    }
    await ref.read(expensesProvider.notifier).load();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var items = ref.watch(expensesProvider).itemsOn(day);
    double net = items.fold(0, (s, e) => s + e.signed);

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: EdgeInsets.only(top: 10.h),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 6.h),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      formatFullDate(day),
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ),
                  if (items.isNotEmpty)
                    Text(
                      formatSignedRM(net),
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: moneyColor(net),
                      ),
                    ),
                ],
              ),
            ),
            if (items.isEmpty)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 24.h),
                child: Text(
                  tr.expNoEntries,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.primarySecondaryElementText,
                  ),
                ),
              )
            else
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (var item in items)
                      Slidable(
                        key: ValueKey(item.id),
                        endActionPane: ActionPane(
                          motion: const ScrollMotion(),
                          extentRatio: 0.25,
                          children: [
                            SlidableAction(
                              onPressed: (_) => _delete(context, ref, item),
                              backgroundColor: AppColors.primaryElementError,
                              foregroundColor: AppColors.primaryElementText,
                              icon: Icons.delete_outline,
                              label: tr.delete,
                            ),
                          ],
                        ),
                        child: expenseTile(item, onTap: () => onEdit(item)),
                      ),
                  ],
                ),
              ),
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 12.h),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primaryElement,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                  ),
                  onPressed: onAdd,
                  icon: const Icon(Icons.add),
                  label: Text(tr.expAddEntry),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
