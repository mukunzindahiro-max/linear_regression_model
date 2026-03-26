import 'dart:math';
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

  Future<void> _onPredict() async {
    if (!_formKey.currentState!.validate()) return;

    await ref.read(predictionProvider.notifier).predict(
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

    if (!mounted) return;
    final result = ref.read(predictionProvider);
    if (result.predictedBP != null || result.error != null) {
      _showResultSheet(result);
    }
  }

  void _showResultSheet(PredictionState prediction) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (_) => _ResultBottomSheet(prediction: prediction),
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

Color _getStatusColor(String? status) {
  if (status == null) return Colors.white;
  if (status.contains('Crisis')) return const Color(0xFFEF5350);
  if (status.contains('Stage 2')) return const Color(0xFFFF7043);
  if (status.contains('Stage 1')) return const Color(0xFFFFA726);
  if (status.contains('Elevated')) return const Color(0xFFD4A843);
  return const Color(0xFF66BB6A);
}

class _ResultBottomSheet extends StatefulWidget {
  final PredictionState prediction;

  const _ResultBottomSheet({required this.prediction});

  @override
  State<_ResultBottomSheet> createState() => _ResultBottomSheetState();
}

class _ResultBottomSheetState extends State<_ResultBottomSheet>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _gaugeAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    final bp = widget.prediction.predictedBP ?? 0;
    final progress = ((bp - 70) / 130).clamp(0.0, 1.0);
    _gaugeAnimation = Tween<double>(begin: 0, end: progress).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prediction = widget.prediction;
    final hasError = prediction.error != null;
    final statusColor = _getStatusColor(prediction.status);

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF111729),
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          if (hasError) ...[
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.redAccent.withValues(alpha: 0.15),
              ),
              child: const Icon(Icons.error_outline,
                  color: Colors.redAccent, size: 40),
            ),
            const SizedBox(height: 20),
            const Text(
              'Prediction Failed',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                prediction.error!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
          ] else ...[
            AnimatedBuilder(
              animation: _gaugeAnimation,
              builder: (context, child) {
                return CustomPaint(
                  size: const Size(180, 180),
                  painter: _GaugePainter(
                    progress: _gaugeAnimation.value,
                    trackColor: const Color(0xFF1A2340),
                    fillColor: statusColor,
                    glowColor: statusColor,
                  ),
                  child: SizedBox(
                    width: 180,
                    height: 180,
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            prediction.predictedBP!.toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              height: 1,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'mmHg',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withValues(alpha: 0.5),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: statusColor.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Text(
                (prediction.status ?? '').toUpperCase(),
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Predicted Systolic Blood Pressure',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.5),
                fontSize: 13,
              ),
            ),
          ],
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1565C0),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 4,
                shadowColor: const Color(0xFF1565C0).withValues(alpha: 0.4),
              ),
              child: const Text(
                'Dismiss',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double progress;
  final Color trackColor;
  final Color fillColor;
  final Color glowColor;

  _GaugePainter({
    required this.progress,
    required this.trackColor,
    required this.fillColor,
    required this.glowColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 14;
    const strokeWidth = 12.0;
    const startAngle = -pi / 2;
    const sweepFull = 2 * pi;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    if (progress > 0) {
      final glowPaint = Paint()
        ..color = glowColor.withValues(alpha: 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth + 8
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepFull * progress,
        false,
        glowPaint,
      );

      final fillPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..shader = SweepGradient(
          startAngle: startAngle,
          endAngle: startAngle + sweepFull * progress,
          colors: [fillColor.withValues(alpha: 0.6), fillColor],
        ).createShader(Rect.fromCircle(center: center, radius: radius));

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepFull * progress,
        false,
        fillPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GaugePainter oldDelegate) =>
      oldDelegate.progress != progress;
}
