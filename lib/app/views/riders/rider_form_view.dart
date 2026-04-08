import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_styles.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../controllers/rider_controller.dart';
import '../../data/models/rider_model.dart';

class RiderFormView extends GetView<RiderController> {
  const RiderFormView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final rider = Get.arguments as RiderModel?;
    final isEditing = rider != null;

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
                    isEditing ? AppStrings.editRider : AppStrings.addRider,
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
                      const SizedBox(height: 16),

                      // Icon
                      Container(
                        width: 56, height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.emeraldLight,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(isEditing ? Icons.edit_outlined : Icons.person_add_outlined, size: 28, color: AppColors.emerald),
                      ),

                      const SizedBox(height: 24),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: AppStyles.cardDecoration,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _FieldLabel('${AppStrings.fullName} *'),
                            const SizedBox(height: 8),
                            CustomTextField(controller: controller.fullNameController, hintText: AppStrings.fullName, prefixIcon: Icons.person_outline, inputFormatters: [LengthLimitingTextInputFormatter(255)]),

                            const SizedBox(height: 18),
                            _FieldLabel('${AppStrings.phoneNumber} *'),
                            const SizedBox(height: 8),
                            CustomTextField(controller: controller.phoneController, hintText: AppStrings.phoneNumber, prefixIcon: Icons.phone_outlined, keyboardType: TextInputType.phone, inputFormatters: [LengthLimitingTextInputFormatter(20), FilteringTextInputFormatter.digitsOnly]),

                            const SizedBox(height: 18),
                            _FieldLabel(AppStrings.emailAddress),
                            const SizedBox(height: 8),
                            CustomTextField(controller: controller.emailController, hintText: '${AppStrings.emailAddress} (optional)', prefixIcon: Icons.email_outlined, keyboardType: TextInputType.emailAddress),

                            const SizedBox(height: 28),
                            Obx(() => CustomButton(
                              text: isEditing ? AppStrings.save : AppStrings.addRider,
                              onPressed: isEditing ? () => controller.updateRider(rider.id) : controller.createRider,
                              isLoading: controller.isSubmitting.value,
                            )),
                          ],
                        ),
                      ),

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
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);
  @override
  Widget build(BuildContext context) {
    return Text(text, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textPrimary));
  }
}
