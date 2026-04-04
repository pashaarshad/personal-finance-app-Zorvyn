import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../theme/app_colors.dart';
import '../../models/transaction_model.dart';
import '../../providers/transaction_provider.dart';

class AddTransactionScreen extends StatefulWidget {
  final TransactionModel? transaction;
  const AddTransactionScreen({super.key, this.transaction});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  TransactionType _type = TransactionType.expense;
  TransactionCategory _category = TransactionCategory.food;
  DateTime _date = DateTime.now();

  bool get isEditing => widget.transaction != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      final tx = widget.transaction!;
      _amountCtrl.text = tx.amount.toStringAsFixed(0);
      _notesCtrl.text = tx.notes ?? '';
      _type = tx.type;
      _category = tx.category;
      _date = tx.date;
    }
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Transaction' : 'Add Transaction'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Amount
            Center(
              child: Column(
                children: [
                  Text('Amount', style: GoogleFonts.outfit(fontSize: 14, color: AppColors.textSecondary)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('₹', style: GoogleFonts.outfit(fontSize: 36, fontWeight: FontWeight.w300, color: AppColors.textSecondary)),
                      const SizedBox(width: 4),
                      IntrinsicWidth(
                        child: TextFormField(
                          controller: _amountCtrl,
                          keyboardType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          style: GoogleFonts.outfit(fontSize: 48, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                          decoration: InputDecoration(
                            hintText: '0',
                            hintStyle: GoogleFonts.outfit(fontSize: 48, fontWeight: FontWeight.w700, color: AppColors.textTertiary),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            isDense: true,
                          ),
                          textAlign: TextAlign.center,
                          validator: (v) => (v == null || v.isEmpty || double.tryParse(v) == null || double.parse(v) <= 0) ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            // Type Toggle
            Container(
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14)),
              child: Row(children: [
                _typeBtn('↑ Expense', TransactionType.expense, AppColors.expense),
                _typeBtn('↓ Income', TransactionType.income, AppColors.income),
              ]),
            ),
            const SizedBox(height: 24),
            // Category
            Text('Category', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: TransactionCategory.values.map((c) {
                final sel = _category == c;
                return GestureDetector(
                  onTap: () => setState(() => _category = c),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: sel ? AppColors.primary.withOpacity(0.2) : AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: sel ? AppColors.primary : AppColors.divider, width: sel ? 1.5 : 1),
                    ),
                    child: Text('${c.emoji} ${c.label}',
                      style: GoogleFonts.outfit(fontSize: 13, fontWeight: sel ? FontWeight.w600 : FontWeight.w400, color: sel ? AppColors.primary : AppColors.textSecondary)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            // Date
            Text('Date', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: _pickDate,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.divider)),
                child: Row(children: [
                  const Icon(Icons.calendar_today_rounded, color: AppColors.primary, size: 20),
                  const SizedBox(width: 12),
                  Text('${_date.day}/${_date.month}/${_date.year}', style: GoogleFonts.outfit(fontSize: 15, color: AppColors.textPrimary)),
                ]),
              ),
            ),
            const SizedBox(height: 24),
            // Notes
            Text('Notes (Optional)', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notesCtrl, maxLines: 3,
              style: GoogleFonts.outfit(color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: 'Add a note...', hintStyle: GoogleFonts.outfit(color: AppColors.textTertiary),
                filled: true, fillColor: AppColors.surface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.divider)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.divider)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
              ),
            ),
            const SizedBox(height: 32),
            // Save
            SizedBox(
              width: double.infinity, height: 54,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), elevation: 0),
                child: Text(isEditing ? 'Update Transaction' : 'Add Transaction', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _typeBtn(String label, TransactionType t, Color c) {
    final sel = _type == t;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _type = t),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: sel ? c.withOpacity(0.2) : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: sel ? Border.all(color: c.withOpacity(0.5)) : null,
          ),
          child: Center(child: Text(label, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w600, color: sel ? c : AppColors.textSecondary))),
        ),
      ),
    );
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context, initialDate: _date, firstDate: DateTime(2020), lastDate: DateTime.now(),
      builder: (c, ch) => Theme(data: Theme.of(c).copyWith(colorScheme: const ColorScheme.dark(primary: AppColors.primary, surface: AppColors.surface)), child: ch!),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final provider = context.read<TransactionProvider>();
    final amount = double.parse(_amountCtrl.text);
    if (isEditing) {
      provider.updateTransaction(widget.transaction!.copyWith(amount: amount, type: _type, category: _category, date: _date, notes: _notesCtrl.text.isEmpty ? null : _notesCtrl.text));
    } else {
      provider.addTransaction(TransactionModel(id: const Uuid().v4(), amount: amount, type: _type, category: _category, date: _date, notes: _notesCtrl.text.isEmpty ? null : _notesCtrl.text));
    }
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(isEditing ? 'Updated!' : 'Added!', style: GoogleFonts.outfit()), backgroundColor: AppColors.surfaceLight, behavior: SnackBarBehavior.floating));
  }
}
