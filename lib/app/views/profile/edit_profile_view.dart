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
import '../../controllers/profile_controller.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: AppColors.bgMain,
      body: SafeArea(
        child: Column(
          children: [
            // Header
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
                  Text(AppStrings.editProfile, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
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
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: AppStyles.cardDecoration,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _FieldLabel(AppStrings.emailAddress),
                            const SizedBox(height: 8),
                            CustomTextField(controller: controller.emailController, hintText: AppStrings.emailAddress, prefixIcon: Icons.email_outlined, keyboardType: TextInputType.emailAddress),

                            const SizedBox(height: 18),
                            _FieldLabel(AppStrings.fullName),
                            const SizedBox(height: 8),
                            CustomTextField(controller: controller.fullNameController, hintText: AppStrings.fullName, prefixIcon: Icons.person_outline, inputFormatters: [LengthLimitingTextInputFormatter(255)]),

                            const SizedBox(height: 18),
                            _FieldLabel(AppStrings.phoneNumber),
                            const SizedBox(height: 8),
                            CustomTextField(controller: controller.phoneController, hintText: AppStrings.phoneNumber, prefixIcon: Icons.phone_outlined, keyboardType: TextInputType.phone, inputFormatters: [LengthLimitingTextInputFormatter(20), FilteringTextInputFormatter.digitsOnly]),

                            const SizedBox(height: 18),
                            _FieldLabel(AppStrings.location),
                            const SizedBox(height: 8),
                            CustomTextField(controller: controller.locationController, hintText: AppStrings.location, prefixIcon: Icons.location_on_outlined, inputFormatters: [LengthLimitingTextInputFormatter(255)]),

                            const SizedBox(height: 18),
                            _FieldLabel(AppStrings.bio),
                            const SizedBox(height: 8),
                            CustomTextField(controller: controller.bioController, hintText: AppStrings.bio, prefixIcon: Icons.info_outline, inputFormatters: [LengthLimitingTextInputFormatter(1000)]),

                            const SizedBox(height: 18),
                            _FieldLabel(AppStrings.dateOfBirth),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: () => _pickDate(context, controller),
                              child: AbsorbPointer(
                                child: CustomTextField(controller: controller.dobController, hintText: 'YYYY-MM-DD', prefixIcon: Icons.cake_outlined, readOnly: true),
                              ),
                            ),

                            const SizedBox(height: 28),
                            Obx(() => CustomButton(text: AppStrings.updateProfile, onPressed: controller.updateProfile, isLoading: controller.isLoading.value)),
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

  Future<void> _pickDate(BuildContext context, ProfileController controller) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.emerald, onPrimary: Colors.white, surface: Colors.white, onSurface: AppColors.textPrimary),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      controller.dobController.text = DateFormat('yyyy-MM-dd').format(picked);
    }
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
