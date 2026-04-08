import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/values/app_styles.dart';
import '../../../core/values/app_strings.dart';
import '../../controllers/rider_controller.dart';
import '../../controllers/purchase_item_controller.dart';
import '../../data/models/rider_model.dart';
import '../../data/models/purchase_item_model.dart';
import '../../routes/app_pages.dart';

class TeamView extends StatelessWidget {
  const TeamView({super.key});

  @override
  Widget build(BuildContext context) {
    final riderController = Get.find<RiderController>();
    final itemController = Get.find<PurchaseItemController>();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.bgMain,
        body: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.emeraldLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.groups_rounded, size: 22, color: AppColors.emerald),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Team',
                        style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                      ),
                    ),
                    // Add rider button
                    GestureDetector(
                      onTap: () {
                        riderController.clearForm();
                        Get.toNamed(Routes.RIDER_FORM);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.emerald,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.add, size: 16, color: Colors.white),
                            const SizedBox(width: 4),
                            Text('Add', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Tab Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.bgSection,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: TabBar(
                    indicator: BoxDecoration(
                      color: AppColors.bgCard,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.shadowLight,
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: Colors.transparent,
                    padding: const EdgeInsets.all(3),
                    labelColor: AppColors.textPrimary,
                    unselectedLabelColor: AppColors.textMuted,
                    labelStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
                    unselectedLabelStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500),
                    tabs: [
                      Tab(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.people_outline, size: 16),
                            const SizedBox(width: 6),
                            Text(AppStrings.riders),
                          ],
                        ),
                      ),
                      Tab(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.inventory_2_outlined, size: 16),
                            const SizedBox(width: 6),
                            Text(AppStrings.purchaseItems),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Tab Views
              Expanded(
                child: TabBarView(
                  children: [
                    _RidersTab(controller: riderController),
                    _ItemsTab(controller: itemController),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Riders Tab ─────────────────────────────────────────────────────────────

class _RidersTab extends StatelessWidget {
  final RiderController controller;
  const _RidersTab({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator(color: AppColors.emerald, strokeWidth: 2.5));
      }

      if (controller.riders.isEmpty) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.people_outline, size: 56, color: AppColors.textMuted.withValues(alpha: 0.3)),
              const SizedBox(height: 14),
              Text(AppStrings.noRiders, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
              const SizedBox(height: 4),
              Text(AppStrings.noRidersSubtitle, style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted)),
            ],
          ),
        );
      }

      return RefreshIndicator(
        color: AppColors.emerald,
        onRefresh: controller.loadRiders,
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          itemCount: controller.riders.length,
          itemBuilder: (context, index) {
            final rider = controller.riders[index];
            return _RiderCard(
              rider: rider,
              onTap: () {
                controller.populateForm(rider);
                Get.toNamed(Routes.RIDER_FORM, arguments: rider);
              },
              onDelete: () => _confirmDelete(context, rider),
            );
          },
        ),
      );
    });
  }

  void _confirmDelete(BuildContext context, RiderModel rider) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(AppStrings.delete, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600)),
        content: Text(AppStrings.deleteRiderConfirm, style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(AppStrings.cancel, style: GoogleFonts.inter(color: AppColors.textSecondary))),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              controller.deleteRider(rider.id);
            },
            child: Text(AppStrings.delete, style: GoogleFonts.inter(color: AppColors.error, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class _RiderCard extends StatelessWidget {
  final RiderModel rider;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  const _RiderCard({required this.rider, required this.onTap, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(16),
        decoration: AppStyles.cardDecoration,
        child: Row(
          children: [
            Container(
              width: 42, height: 42,
              decoration: BoxDecoration(
                color: AppColors.emeraldLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  rider.fullName.isNotEmpty ? rider.fullName[0].toUpperCase() : 'R',
                  style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.emerald),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(rider.fullName, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      const Icon(Icons.phone_outlined, size: 12, color: AppColors.textMuted),
                      const SizedBox(width: 4),
                      Text(rider.phoneNumber, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
                      if (rider.email != null && rider.email!.isNotEmpty) ...[
                        const SizedBox(width: 10),
                        const Icon(Icons.email_outlined, size: 12, color: AppColors.textMuted),
                        const SizedBox(width: 4),
                        Expanded(child: Text(rider.email!, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary), overflow: TextOverflow.ellipsis)),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: onDelete,
              child: Container(
                width: 30, height: 30,
                decoration: BoxDecoration(color: AppColors.errorLight, borderRadius: BorderRadius.circular(7)),
                child: const Icon(Icons.delete_outline, size: 15, color: AppColors.error),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Items Tab ──────────────────────────────────────────────────────────────

class _ItemsTab extends StatelessWidget {
  final PurchaseItemController controller;
  const _ItemsTab({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Rider filter
        Obx(() {
          if (controller.riders.isEmpty) return const SizedBox.shrink();
          return SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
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
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () {
                        controller.clearForm();
                        Get.toNamed(Routes.PURCHASE_ITEM_FORM);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColors.emerald,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('+ Add Item', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              color: AppColors.emerald,
              onRefresh: controller.loadItems,
              child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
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
          child: Text(label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: isSelected ? Colors.white : AppColors.textSecondary)),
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
        child: Row(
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
      ),
    );
  }
}
