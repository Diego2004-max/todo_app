import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/dummy_data.dart';
import '../widgets/action_tile.dart';
import '../widgets/category_chip.dart';
import '../widgets/header.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../shared/widgets/custom_input.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  String selectedCategory = 'Healthy';

  @override
  Widget build(BuildContext context) {
    final categories = DummyData.categories;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AddTaskHeader(
                onBack: () => Navigator.pop(context),
              ),
              const SizedBox(height: 26),
              const CustomInput(
                label: 'Task Title',
                hintText: 'Enter title...',
              ),
              const SizedBox(height: 18),
              const CustomInput(
                label: 'Description',
                trailingLabel: '(Not Required)',
                hintText: 'Add more details...',
                maxLines: 4,
              ),
              const SizedBox(height: 18),
              ActionTile(
                icon: Icons.calendar_month_rounded,
                title: 'Select Date In Calendar',
                onTap: () {},
              ),
              const SizedBox(height: 14),
              ActionTile(
                icon: Icons.attach_file_rounded,
                title: 'Additional Files',
                onTap: () {},
              ),
              const SizedBox(height: 24),
              const Text(
                'Choose Category',
                style: AppTextStyles.sectionTitle,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: categories.map((category) {
                  return CategoryChip(
                    label: category,
                    selected: selectedCategory == category,
                    onTap: () {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                  );
                }).toList(),
              ),
              const Spacer(),
              CustomButton(
                text: 'Confirm Adding',
                trailingIcon: Icons.check,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}