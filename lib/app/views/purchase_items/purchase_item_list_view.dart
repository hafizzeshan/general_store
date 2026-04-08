import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_styles.dart';
import '../../../core/values/app_strings.dart';
import '../../controllers/purchase_item_controller.dart';
import '../../data/models/purchase_item_model.dart';
import '../../routes/app_pages.dart';

class PurchaseItemListView extends GetView<PurchaseItemController> {
  const PurchaseItemListView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.bgMain,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.clearForm();
          Get.toNamed(Routes.PURCHASE_ITEM_FORM);
        },
        backgroundColor: AppColors.emerald,
        child: const Icon(Icons.add, color: Colors.white),
      ),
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
                  Text(AppStrings.purchaseItems, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                ],
              ),
            ),

            // Filter Chips
            Obx(() {
              if (controller.riders.isEmpty) return const SizedBox.shrink();
              return SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
                  children: [
                    _FilterChip(
                      label: AppStrings.allRiders,
                      isSelected: controller.selectedRiderFilter.value == null,
                      onTap: () => controller.filterByRider(null),
                    ),
                    ...controller.riders.map((rider) => _FilterChip(
                      label: rider.fullName,
                      isSelected: controller.selectedRiderFilter.value == rider.id,
                      onTap: () => controller.filterByRider(rider.id),
                    )),
                  ],
                ),
              );
            }),

            const SizedBox(height: 8),

            // List
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator(color: AppColors.emerald, strokeWidth: 2.5));
                }

                if (controller.items.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.inventory_2_outlined, size: 56, color: AppColors.textMuted.withValues(alpha: 0.3)),
                        const SizedBox(height: 14),
                        Text(AppStrings.noItems, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
                        const SizedBox(height: 4),
                        Text(AppStrings.noItemsSubtitle, style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted)),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  color: AppColors.emerald,
                  onRefresh: controller.loadItems,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                    padding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: 4),
                    itemCount: controller.items.length,
                    itemBuilder: (context, index) {
                      final item = controller.items[index];
                      return _ItemCard(
                        item: item,
                        riderName: controller.getRiderName(item.riderProfileId),
                        onTap: () {
                          controller.populateForm(item);
                          Get.toNamed(Routes.PURCHASE_ITEM_FORM, arguments: item);
                        },
                        onDelete: () => _confirmDelete(context, item),
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, PurchaseItemModel item) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(AppStrings.delete, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600)),
        content: Text(AppStrings.deleteItemConfirm, style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(AppStrings.cancel, style: GoogleFonts.inter(color: AppColors.textSecondary))),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              controller.deleteItem(item.id);
            },
            child: Text(AppStrings.delete, style: GoogleFonts.inter(color: AppColors.error, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _FilterChip({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.emerald : AppColors.bgCard,
          borderRadius: BorderRadius.circular(20),
          border: isSelected ? null : Border.all(color: AppColors.border),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: isSelected ? Colors.white : AppColors.textSecondary),
          ),
        ),
      ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  final PurchaseItemModel item;
  final String riderName;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  const _ItemCard({required this.item, required this.riderName, required this.onTap, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(16),
        decoration: AppStyles.cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 38, height: 38,
                  decoration: BoxDecoration(color: AppColors.emeraldLight, borderRadius: BorderRadius.circular(9)),
                  child: const Icon(Icons.shopping_bag_outlined, size: 18, color: AppColors.emerald),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.itemName, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                      const SizedBox(height: 2),
                      Text(riderName, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('PKR ${item.effectiveTotal.toStringAsFixed(2)}', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                    const SizedBox(height: 2),
                    Text('${item.quantity} x PKR ${item.unitPrice.toStringAsFixed(2)}', style: GoogleFonts.inter(fontSize: 11, color: AppColors.textMuted)),
                  ],
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: onDelete,
                  child: Container(
                    width: 28, height: 28,
                    decoration: BoxDecoration(color: AppColors.errorLight, borderRadius: BorderRadius.circular(6)),
                    child: const Icon(Icons.delete_outline, size: 14, color: AppColors.error),
                  ),
                ),
              ],
            ),
            if (item.category != null || item.status != null) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                children: [
                  if (item.category != null) _Badge(label: item.category!, color: AppColors.info, bgColor: AppColors.infoLight),
                  if (item.status != null) _Badge(
                    label: item.status!,
                    color: item.status == 'delivered' ? AppColors.success : AppColors.warning,
                    bgColor: item.status == 'delivered' ? AppColors.successLight : AppColors.warningLight,
                  ),
                  if (item.paymentStatus != null) _Badge(
                    label: item.paymentStatus!,
                    color: item.paymentStatus == 'paid' ? AppColors.success : AppColors.error,
                    bgColor: item.paymentStatus == 'paid' ? AppColors.successLight : AppColors.errorLight,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  final Color bgColor;
  const _Badge({required this.label, required this.color, required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w500, color: color)),
    );
  }
}
