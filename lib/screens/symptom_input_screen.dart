import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/symptom_input_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/loading_widget.dart';

class SymptomInputView extends GetView<SymptomInputController> {
  const SymptomInputView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Symptoms'),
        actions: [
          Obx(() => controller.selectedSymptoms.isNotEmpty
              ? TextButton(
            onPressed: controller.clearSelection,
            child: const Text('Clear All'),
          )
              : const SizedBox()),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget(message: 'Loading symptoms...');
        }

        return Column(
          children: [
            _buildSearchBar(),
            if (controller.selectedSymptoms.isNotEmpty)
              _buildSelectedSymptoms(),
            Expanded(child: _buildSymptomsList()),
            _buildAnalyzeButton(),
          ],
        );
      }),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: AppColors.background,
      child: TextField(
        controller: controller.searchController,
        decoration: InputDecoration(
          hintText: 'Search symptoms...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: Obx(() => controller.isSearching.value
              ? IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              controller.searchController.clear();
            },
          )
              : const SizedBox()),
        ),
      ),
    );
  }

  Widget _buildSelectedSymptoms() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: AppColors.primary.withOpacity(0.1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Selected Symptoms',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              Obx(() => Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${controller.selectedSymptoms.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )),
            ],
          ),
          const SizedBox(height: 8),
          Obx(() => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: controller.selectedSymptoms.map((symptom) {
              return Chip(
                label: Text(symptom.name),
                deleteIcon: const Icon(Icons.close, size: 18),
                onDeleted: () => controller.removeSymptom(symptom),
                backgroundColor: AppColors.primary,
                labelStyle: const TextStyle(color: Colors.white),
                deleteIconColor: Colors.white,
              );
            }).toList(),
          )),
        ],
      ),
    );
  }

  Widget _buildSymptomsList() {
    return Obx(() {
      if (controller.filteredSymptoms.isEmpty) {
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search_off, size: 64, color: AppColors.textTertiary),
              SizedBox(height: 16),
              Text(
                'No symptoms found',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.filteredSymptoms.length,
        itemBuilder: (context, index) {
          final symptom = controller.filteredSymptoms[index];
          final isSelected = controller.selectedSymptoms.contains(symptom);

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: isSelected
                    ? AppColors.primary
                    : AppColors.primary.withOpacity(0.1),
                child: Icon(
                  isSelected ? Icons.check : Icons.circle_outlined,
                  color: isSelected ? Colors.white : AppColors.primary,
                ),
              ),
              title: Text(
                symptom.name,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppColors.primary : AppColors.textPrimary,
                ),
              ),
              subtitle: Text(
                symptom.category,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              onTap: () => controller.toggleSymptom(symptom),
            ),
          );
        },
      );
    });
  }

  Widget _buildAnalyzeButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Obx(() => CustomButton(
        text: 'Analyze Symptoms (${controller.selectedSymptoms.length})',
        onPressed: controller.analyzeSymptoms,
        icon: const Icon(Icons.analytics_outlined, color: Colors.white),
      )),
    );
  }
}