import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/route_paths.dart';
import '../providers/subscription_provider.dart';
import '../widgets/card_preview.dart';

/// Add New Card Screen matching Figma Screen 52.
class AddCardScreen extends ConsumerStatefulWidget {
  const AddCardScreen({super.key});

  @override
  ConsumerState<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends ConsumerState<AddCardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Andrew Ainsley');
  final _numberController =
      TextEditingController(text: '2672 4738 7837 7285');
  final _expiryController = TextEditingController(text: '09/26');
  final _cvvController = TextEditingController(text: '699');

  @override
  void initState() {
    super.initState();
    _nameController.addListener(() => setState(() {}));
    _numberController.addListener(() => setState(() {}));
    _expiryController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  Future<void> _handleAddCard() async {
    if (!_formKey.currentState!.validate()) return;

    await ref.read(subscriptionProvider.notifier).addNewCard(
          cardHolderName: _nameController.text.trim(),
          cardNumber: _numberController.text.trim(),
          expiryDate: _expiryController.text.trim(),
          cvv: _cvvController.text.trim(),
        );

    if (!mounted) return;

    context.showSnackBar('Card added successfully!');
    context.pushReplacement(RoutePaths.paymentSelection);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1F1F1F);
    final fieldBg = isDark ? const Color(0xFF1B1B22) : const Color(0xFFF9F9FB);
    final borderColor =
        isDark ? const Color(0xFF2C2C38) : const Color(0xFFEEEEEE);
    final state = ref.watch(subscriptionProvider);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Add New Card',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.qr_code_scanner_rounded, color: textColor),
            onPressed: () => context.showSnackBar('Scan card feature ready.'),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. Live Card Visual Preview
                      CardPreviewWidget(
                        cardHolderName: _nameController.text,
                        cardNumber: _numberController.text,
                        expiryDate: _expiryController.text,
                      ),
                      const SizedBox(height: 24),

                      // 2. Card Name field
                      Text(
                        'Card Name',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _nameController,
                        hintText: 'Cardholder Name',
                        fieldBg: fieldBg,
                        borderColor: borderColor,
                        textColor: textColor,
                        validator: (val) {
                          if (val == null || val.trim().isEmpty) {
                            return 'Enter cardholder name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),

                      // 3. Card Number field
                      Text(
                        'Card Number',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _numberController,
                        hintText: 'Card Number',
                        keyboardType: TextInputType.number,
                        fieldBg: fieldBg,
                        borderColor: borderColor,
                        textColor: textColor,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(16),
                        ],
                        validator: (val) {
                          if (val == null || val.trim().length < 12) {
                            return 'Enter valid card number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),

                      // 4. Expiry Date & CVV Row
                      Row(
                        children: [
                          // Expiry Date
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Expiry Date',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                _buildTextField(
                                  controller: _expiryController,
                                  hintText: 'MM/YY',
                                  trailingIcon: Icons.calendar_today_rounded,
                                  fieldBg: fieldBg,
                                  borderColor: borderColor,
                                  textColor: textColor,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(5),
                                  ],
                                  validator: (val) {
                                    if (val == null || !val.contains('/')) {
                                      return 'MM/YY format';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 14),

                          // CVV
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'CVV',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                _buildTextField(
                                  controller: _cvvController,
                                  hintText: 'CVV',
                                  isPassword: true,
                                  keyboardType: TextInputType.number,
                                  fieldBg: fieldBg,
                                  borderColor: borderColor,
                                  textColor: textColor,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(4),
                                  ],
                                  validator: (val) {
                                    if (val == null || val.length < 3) {
                                      return '3 digits';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),

            // Red "Add" Button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: state.isLoading ? null : _handleAddCard,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryRed,
                    foregroundColor: Colors.white,
                    elevation: 3,
                    shadowColor: AppColors.primaryRed.withValues(alpha: 0.35),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  child: state.isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Add',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required Color fieldBg,
    required Color borderColor,
    required Color textColor,
    IconData? trailingIcon,
    bool isPassword = false,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: fieldBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: controller,
              obscureText: isPassword,
              keyboardType: keyboardType,
              inputFormatters: inputFormatters,
              validator: validator,
              style: TextStyle(color: textColor, fontSize: 15),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hintText,
              ),
            ),
          ),
          if (trailingIcon != null)
            Icon(trailingIcon, size: 18, color: Colors.grey),
        ],
      ),
    );
  }
}

