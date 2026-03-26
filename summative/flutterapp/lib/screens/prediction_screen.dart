import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/prediction_provider.dart';

class PredictionScreen extends ConsumerStatefulWidget {
  const PredictionScreen({super.key});

  @override
  ConsumerState<PredictionScreen> createState() => _PredictionScreenState();
}

class _PredictionScreenState extends ConsumerState<PredictionScreen> {
  final _formKey = GlobalKey<FormState>();

  final _ageController = TextEditingController();
  final _bmiController = TextEditingController();
  final _cholesterolController = TextEditingController();
  final _ldlController = TextEditingController();
  final _hdlController = TextEditingController();
  final _creatinineController = TextEditingController();

  int _sex = 0;
  int _residence = 0;
  int _familyHistory = 0;
  int _diabetes = 0;
  int _smoking = 0;
  int _alcoholHeavy = 0;
  int _physicallyActive = 0;
  int _highSaltDiet = 0;
  int _hypertensionStatus = 1;

  @override
  void dispose() {
    _ageController.dispose();
    _bmiController.dispose();
    _cholesterolController.dispose();
    _ldlController.dispose();
    _hdlController.dispose();
    _creatinineController.dispose();
    super.dispose();
  }

  void _onPredict() {
    if (!_formKey.currentState!.validate()) return;

    ref.read(predictionProvider.notifier).predict(
          age: double.parse(_ageController.text.trim()),
          sex: _sex,
          residence: _residence,
          bmi: double.parse(_bmiController.text.trim()),
          familyHistoryHypertension: _familyHistory,
          diabetes: _diabetes,
          smoking: _smoking,
          alcoholHeavy: _alcoholHeavy,
          physicallyActive: _physicallyActive,
          highSaltDiet: _highSaltDiet,
          hypertensionStatus: _hypertensionStatus,
          totalCholesterol: double.parse(_cholesterolController.text.trim()),
          ldl: double.parse(_ldlController.text.trim()),
          hdl: double.parse(_hdlController.text.trim()),
          creatinine: double.parse(_creatinineController.text.trim()),
        );
  }

  @override
  Widget build(BuildContext context) {
    final prediction = ref.watch(predictionProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0B0E1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF111729),
        elevation: 0,
        title: const Text(
          'BP Prediction',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _SectionHeader(title: 'Patient Info', icon: Icons.person),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _ageController,
                label: 'Age (years)',
                hint: '1 – 120',
                validator: (v) => _validateRange(v, 1, 120, 'Age'),
              ),
              const SizedBox(height: 14),
              _buildDropdown(
                label: 'Sex',
                value: _sex,
                items: const {0: 'Female', 1: 'Male'},
                onChanged: (v) => setState(() => _sex = v!),
              ),
              const SizedBox(height: 14),
              _buildDropdown(
                label: 'Residence',
                value: _residence,
                items: const {0: 'Rural', 1: 'Urban'},
                onChanged: (v) => setState(() => _residence = v!),
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _bmiController,
                label: 'BMI',
                hint: '10.0 – 60.0',
                validator: (v) => _validateRange(v, 10, 60, 'BMI'),
              ),
              const SizedBox(height: 24),
              const _SectionHeader(
                  title: 'Medical History', icon: Icons.medical_services),
              const SizedBox(height: 12),
              _buildDropdown(
                label: 'Family History of Hypertension',
                value: _familyHistory,
                items: const {0: 'No', 1: 'Yes'},
                onChanged: (v) => setState(() => _familyHistory = v!),
              ),
              const SizedBox(height: 14),
              _buildDropdown(
                label: 'Diabetes',
                value: _diabetes,
                items: const {0: 'No', 1: 'Yes'},
                onChanged: (v) => setState(() => _diabetes = v!),
              ),
              const SizedBox(height: 14),
              _buildDropdown(
                label: 'Hypertension Status',
                value: _hypertensionStatus,
                items: const {0: 'Hypertensive', 1: 'Normal'},
                onChanged: (v) => setState(() => _hypertensionStatus = v!),
              ),
              const SizedBox(height: 24),
              const _SectionHeader(
                  title: 'Lifestyle', icon: Icons.fitness_center),
              const SizedBox(height: 12),
              _buildDropdown(
                label: 'Smoking',
                value: _smoking,
                items: const {0: 'No', 1: 'Yes'},
                onChanged: (v) => setState(() => _smoking = v!),
              ),
              const SizedBox(height: 14),
              _buildDropdown(
                label: 'Heavy Alcohol Use',
                value: _alcoholHeavy,
                items: const {0: 'No', 1: 'Yes'},
                onChanged: (v) => setState(() => _alcoholHeavy = v!),
              ),
              const SizedBox(height: 14),
              _buildDropdown(
                label: 'Physically Active',
                value: _physicallyActive,
                items: const {0: 'No', 1: 'Yes'},
                onChanged: (v) => setState(() => _physicallyActive = v!),
              ),
              const SizedBox(height: 14),
              _buildDropdown(
                label: 'High Salt Diet',
                value: _highSaltDiet,
                items: const {0: 'No', 1: 'Yes'},
                onChanged: (v) => setState(() => _highSaltDiet = v!),
              ),
              const SizedBox(height: 24),
              const _SectionHeader(title: 'Lab Results', icon: Icons.science),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _cholesterolController,
                label: 'Total Cholesterol (mg/dL)',
                hint: '50 – 400',
                validator: (v) =>
                    _validateRange(v, 50, 400, 'Total Cholesterol'),
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _ldlController,
                label: 'LDL (mg/dL)',
                hint: '20 – 300',
                validator: (v) => _validateRange(v, 20, 300, 'LDL'),
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _hdlController,
                label: 'HDL (mg/dL)',
                hint: '10 – 100',
                validator: (v) => _validateRange(v, 10, 100, 'HDL'),
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _creatinineController,
                label: 'Creatinine (mg/dL)',
                hint: '0.1 – 15.0',
                validator: (v) => _validateRange(v, 0.1, 15, 'Creatinine'),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: prediction.isLoading ? null : _onPredict,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    disabledBackgroundColor:
                        const Color(0xFF1565C0).withValues(alpha: 0.5),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 6,
                    shadowColor: const Color(0xFF1565C0).withValues(alpha: 0.4),
                  ),
                  child: prediction.isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : const Text(
                          'Predict',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 24),
              _buildResultCard(prediction),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      validator: validator,
      style: const TextStyle(color: Colors.white, fontSize: 15),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
        hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.3)),
        filled: true,
        fillColor: const Color(0xFF141C2E),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF1565C0), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required int value,
    required Map<int, String> items,
    required void Function(int?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF141C2E),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              value: value,
              isExpanded: true,
              dropdownColor: const Color(0xFF1A2340),
              style: const TextStyle(color: Colors.white, fontSize: 15),
              icon: const Icon(Icons.keyboard_arrow_down,
                  color: Color(0xFFD4A843)),
              items: items.entries
                  .map(
                    (e) => DropdownMenuItem(value: e.key, child: Text(e.value)),
                  )
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultCard(PredictionState prediction) {
    if (prediction.isLoading ||
        (prediction.predictedBP == null && prediction.error == null)) {
      return const SizedBox.shrink();
    }

    final hasError = prediction.error != null;
    final statusColor = _getStatusColor(prediction.status);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF141C2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: hasError
              ? Colors.redAccent.withValues(alpha: 0.5)
              : statusColor.withValues(alpha: 0.5),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: (hasError ? Colors.redAccent : statusColor).withValues(alpha: 0.1),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: hasError
          ? Column(
              children: [
                const Icon(Icons.error_outline,
                    color: Colors.redAccent, size: 36),
                const SizedBox(height: 12),
                Text(
                  prediction.error!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.redAccent, fontSize: 14),
                ),
              ],
            )
          : Column(
              children: [
                const Text(
                  'Predicted Systolic BP',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${prediction.predictedBP!.toStringAsFixed(1)} mmHg',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    prediction.status ?? '',
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Color _getStatusColor(String? status) {
    if (status == null) return Colors.white;
    if (status.contains('Crisis')) return const Color(0xFFEF5350);
    if (status.contains('Stage 2')) return const Color(0xFFFF7043);
    if (status.contains('Stage 1')) return const Color(0xFFFFA726);
    if (status.contains('Elevated')) return const Color(0xFFD4A843);
    return const Color(0xFF66BB6A);
  }

  String? _validateRange(
      String? value, double min, double max, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    final n = double.tryParse(value.trim());
    if (n == null) return 'Enter a valid number';
    if (n < min || n > max) return '$fieldName must be between $min and $max';
    return null;
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;

  const _SectionHeader({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFFD4A843), size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFFD4A843),
            fontSize: 17,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}
