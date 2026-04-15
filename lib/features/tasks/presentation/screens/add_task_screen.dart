import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/dummy_data.dart';
import '../../widgets/action_tile.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/header.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../shared/widgets/custom_input.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String selectedCategory = 'Healthy';
  DateTime? selectedDate;
  String selectedFileName = '';

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryGreen,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void _selectFakeFile() {
    setState(() {
      selectedFileName = 'archivo_demo.pdf';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Archivo seleccionado: archivo_demo.pdf'),
      ),
    );
  }

  void _confirmTask() {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();

    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('El título de la tarea es obligatorio'),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tarea creada'),
          content: Text(
            'Título: $title\n'
            'Descripción: ${description.isEmpty ? "Sin descripción" : description}\n'
            'Categoría: $selectedCategory\n'
            'Fecha: ${selectedDate != null ? _formatDate(selectedDate!) : "No seleccionada"}\n'
            'Archivo: ${selectedFileName.isEmpty ? "Ninguno" : selectedFileName}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // cierra dialog
                Navigator.pop(context); // vuelve al home
              },
              child: const Text('Aceptar'),
            ),
          ],
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    return '$day/$month/$year';
  }

  @override
  Widget build(BuildContext context) {
    final categories = DummyData.categories;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AddTaskHeader(
                onBack: () => Navigator.pop(context),
              ),
              const SizedBox(height: 26),
              CustomInput(
                label: 'Task Title',
                hintText: 'Enter title...',
                controller: _titleController,
              ),
              const SizedBox(height: 18),
              CustomInput(
                label: 'Description',
                trailingLabel: '(Not Required)',
                hintText: 'Add more details...',
                maxLines: 4,
                controller: _descriptionController,
              ),
              const SizedBox(height: 18),
              ActionTile(
                icon: Icons.calendar_month_rounded,
                title: selectedDate == null
                    ? 'Select Date In Calendar'
                    : _formatDate(selectedDate!),
                onTap: _pickDate,
              ),
              const SizedBox(height: 14),
              ActionTile(
                icon: Icons.attach_file_rounded,
                title: selectedFileName.isEmpty
                    ? 'Additional Files'
                    : selectedFileName,
                onTap: _selectFakeFile,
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
              const SizedBox(height: 28),
              CustomButton(
                text: 'Confirm Adding',
                trailingIcon: Icons.check,
                onPressed: _confirmTask,
              ),
            ],
          ),
        ),
      ),
    );
  }
}