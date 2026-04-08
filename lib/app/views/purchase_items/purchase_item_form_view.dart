import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_styles.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../controllers/purchase_item_controller.dart';
import '../../data/models/purchase_item_model.dart';

class PurchaseItemFormView extends GetView<PurchaseItemController> {
  const PurchaseItemFormView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final item = Get.arguments as PurchaseItemModel?;
    final isEditing = item != null;

    return Scaffold(
      backgroundColor: AppColors.bgMain,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      width: 38, height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.bgCard,
                        borderRadius: BorderRadius.circular(AppStyles.radiusSm),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(Icons.arrow_back, size: 18, color: AppColors.textPrimary),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Text(
                    isEditing ? AppStrings.editItem : AppStrings.addItem,
                    style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                  child: Column(
                    children: [
                      const SizedBox(height: 8),

                      // Required Fields Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: AppStyles.cardDecoration,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Required Details', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                            const SizedBox(height: 18),

                            // Rider Selection
                            _FieldLabel('${AppStrings.selectRider} *'),
                            const SizedBox(height: 8),
                            Obx(() => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14),
                              decoration: BoxDecoration(
                                color: AppColors.bgCard,
                                borderRadius: BorderRadius.circular(AppStyles.radiusMd),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: controller.selectedRiderId.value,
                                  isExpanded: true,
                                  hint: Text(AppStrings.selectRider, style: GoogleFonts.inter(fontSize: 14, color: AppColors.textMuted)),
                                  icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.textMuted),
                                  items: controller.riders.map((rider) => DropdownMenuItem(
                                    value: rider.id,
                                    child: Text(rider.fullName, style: GoogleFonts.inter(fontSize: 14, color: AppColors.textPrimary)),
                                  )).toList(),
                                  onChanged: (val) => controller.selectedRiderId.value = val,
                                ),
                              ),
                            )),

                            const SizedBox(height: 18),
                            _FieldLabel('${AppStrings.itemName} *'),
                            const SizedBox(height: 8),
                            CustomTextField(controller: controller.itemNameController, hintText: AppStrings.itemName, prefixIcon: Icons.shopping_bag_outlined, inputFormatters: [LengthLimitingTextInputFormatter(255)]),

                            const SizedBox(height: 18),
                            Row(
                              children: [
                                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  _FieldLabel('${AppStrings.quantity} *'),
                                  const SizedBox(height: 8),
                                  CustomTextField(controller: controller.quantityController, hintText: '0', prefixIcon: Icons.numbers, keyboardType: const TextInputType.numberWithOptions(decimal: true)),
                                ])),
                                const SizedBox(width: 12),
                                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  _FieldLabel('${AppStrings.unitPrice} *'),
                                  const SizedBox(height: 8),
                                  CustomTextField(controller: controller.unitPriceController, hintText: '0.00', prefixIcon: Icons.attach_money, keyboardType: const TextInputType.numberWithOptions(decimal: true)),
                                ])),
                              ],
                            ),

                            const SizedBox(height: 18),
                            _FieldLabel('${AppStrings.purchaseDate} *'),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: () => _pickDate(context, controller.purchaseDateController),
                              child: AbsorbPointer(child: CustomTextField(controller: controller.purchaseDateController, hintText: 'YYYY-MM-DD', prefixIcon: Icons.calendar_today_outlined, readOnly: true)),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Optional Fields Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: AppStyles.cardDecoration,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Optional Details', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                            const SizedBox(height: 18),

                            Row(children: [
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _FieldLabel(AppStrings.itemCode), const SizedBox(height: 8),
                                CustomTextField(controller: controller.itemCodeController, hintText: AppStrings.itemCode, prefixIcon: Icons.qr_code_2, inputFormatters: [LengthLimitingTextInputFormatter(80)]),
                              ])),
                              const SizedBox(width: 12),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _FieldLabel(AppStrings.barcode), const SizedBox(height: 8),
                                CustomTextField(controller: controller.barcodeController, hintText: AppStrings.barcode, prefixIcon: Icons.barcode_reader, inputFormatters: [LengthLimitingTextInputFormatter(120)]),
                              ])),
                            ]),

                            const SizedBox(height: 14),
                            Row(children: [
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _FieldLabel(AppStrings.category), const SizedBox(height: 8),
                                CustomTextField(controller: controller.categoryController, hintText: AppStrings.category, prefixIcon: Icons.category_outlined, inputFormatters: [LengthLimitingTextInputFormatter(150)]),
                              ])),
                              const SizedBox(width: 12),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _FieldLabel(AppStrings.brand), const SizedBox(height: 8),
                                CustomTextField(controller: controller.brandController, hintText: AppStrings.brand, prefixIcon: Icons.branding_watermark_outlined, inputFormatters: [LengthLimitingTextInputFormatter(120)]),
                              ])),
                            ]),

                            const SizedBox(height: 14),
                            Row(children: [
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _FieldLabel(AppStrings.unit), const SizedBox(height: 8),
                                CustomTextField(controller: controller.unitController, hintText: 'kg, pcs', prefixIcon: Icons.straighten, inputFormatters: [LengthLimitingTextInputFormatter(50)]),
                              ])),
                              const SizedBox(width: 12),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _FieldLabel(AppStrings.unitSize), const SizedBox(height: 8),
                                CustomTextField(controller: controller.unitSizeController, hintText: '0', prefixIcon: Icons.scale, keyboardType: const TextInputType.numberWithOptions(decimal: true)),
                              ])),
                            ]),

                            const SizedBox(height: 14),
                            Row(children: [
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _FieldLabel(AppStrings.costPrice), const SizedBox(height: 8),
                                CustomTextField(controller: controller.costPriceController, hintText: '0.00', prefixIcon: Icons.money_off, keyboardType: const TextInputType.numberWithOptions(decimal: true)),
                              ])),
                              const SizedBox(width: 12),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _FieldLabel(AppStrings.totalPrice), const SizedBox(height: 8),
                                CustomTextField(controller: controller.totalPriceController, hintText: 'Auto', prefixIcon: Icons.attach_money, keyboardType: const TextInputType.numberWithOptions(decimal: true)),
                              ])),
                            ]),

                            const SizedBox(height: 14),
                            _FieldLabel(AppStrings.expiryDate), const SizedBox(height: 8),
                            GestureDetector(
                              onTap: () => _pickDate(context, controller.expiryDateController, allowFuture: true),
                              child: AbsorbPointer(child: CustomTextField(controller: controller.expiryDateController, hintText: 'YYYY-MM-DD', prefixIcon: Icons.event_outlined, readOnly: true)),
                            ),

                            const SizedBox(height: 14),
                            _FieldLabel(AppStrings.batchNumber), const SizedBox(height: 8),
                            CustomTextField(controller: controller.batchNumberController, hintText: AppStrings.batchNumber, prefixIcon: Icons.tag, inputFormatters: [LengthLimitingTextInputFormatter(100)]),

                            const SizedBox(height: 14),
                            Row(children: [
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _FieldLabel(AppStrings.supplierName), const SizedBox(height: 8),
                                CustomTextField(controller: controller.supplierNameController, hintText: AppStrings.supplierName, prefixIcon: Icons.business_outlined, inputFormatters: [LengthLimitingTextInputFormatter(150)]),
                              ])),
                              const SizedBox(width: 12),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _FieldLabel(AppStrings.supplierContact), const SizedBox(height: 8),
                                CustomTextField(controller: controller.supplierContactController, hintText: AppStrings.supplierContact, prefixIcon: Icons.phone_outlined, keyboardType: TextInputType.phone, inputFormatters: [LengthLimitingTextInputFormatter(30)]),
                              ])),
                            ]),

                            const SizedBox(height: 14),
                            Row(children: [
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _FieldLabel(AppStrings.status), const SizedBox(height: 8),
                                CustomTextField(controller: controller.statusController, hintText: 'delivered', prefixIcon: Icons.local_shipping_outlined, inputFormatters: [LengthLimitingTextInputFormatter(30)]),
                              ])),
                              const SizedBox(width: 12),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _FieldLabel(AppStrings.paymentStatus), const SizedBox(height: 8),
                                CustomTextField(controller: controller.paymentStatusController, hintText: 'paid', prefixIcon: Icons.payment_outlined, inputFormatters: [LengthLimitingTextInputFormatter(30)]),
                              ])),
                            ]),

                            const SizedBox(height: 14),
                            _FieldLabel(AppStrings.notes), const SizedBox(height: 8),
                            CustomTextField(controller: controller.notesController, hintText: 'Additional notes', prefixIcon: Icons.notes),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      Obx(() => CustomButton(
                        text: isEditing ? AppStrings.save : AppStrings.addItem,
                        onPressed: isEditing ? () => controller.updateItem(item.id) : controller.createItem,
                        isLoading: controller.isSubmitting.value,
                      )),

                      SizedBox(height: size.height * 0.05),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDate(BuildContext context, TextEditingController dateController, {bool allowFuture = false}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: allowFuture ? DateTime(2100) : DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.emerald, onPrimary: Colors.white, surface: Colors.white, onSurface: AppColors.textPrimary),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      dateController.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);
  @override
  Widget build(BuildContext context) {
    return Text(text, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textSecondary));
  }
}
