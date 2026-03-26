import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

class PredictionState {
  final bool isLoading;
  final double? predictedBP;
  final String? status;
  final String? error;

  const PredictionState({
    this.isLoading = false,
    this.predictedBP,
    this.status,
    this.error,
  });

  PredictionState copyWith({
    bool? isLoading,
    double? predictedBP,
    String? status,
    String? error,
    bool clearResult = false,
  }) {
    return PredictionState(
      isLoading: isLoading ?? this.isLoading,
      predictedBP: clearResult ? null : (predictedBP ?? this.predictedBP),
      status: clearResult ? null : (status ?? this.status),
      error: clearResult ? null : (error ?? this.error),
    );
  }
}

class PredictionNotifier extends StateNotifier<PredictionState> {
  PredictionNotifier() : super(const PredictionState());

  static const String _baseUrl = 'https://hypertension-bp-api.onrender.com';

  Future<void> predict({
    required double age,
    required int sex,
    required int residence,
    required double bmi,
    required int familyHistoryHypertension,
    required int diabetes,
    required int smoking,
    required int alcoholHeavy,
    required int physicallyActive,
    required int highSaltDiet,
    required int hypertensionStatus,
    required double totalCholesterol,
    required double ldl,
    required double hdl,
    required double creatinine,
  }) async {
    state = const PredictionState(isLoading: true);

    try {
      final body = jsonEncode({
        'age': age,
        'sex': sex,
        'residence': residence,
        'bmi': bmi,
        'family_history_hypertension': familyHistoryHypertension,
        'diabetes': diabetes,
        'smoking': smoking,
        'alcohol_heavy': alcoholHeavy,
        'physically_active': physicallyActive,
        'high_salt_diet': highSaltDiet,
        'hypertension_status': hypertensionStatus,
        'total_cholesterol_mg_dl': totalCholesterol,
        'ldl_mg_dl': ldl,
        'hdl_mg_dl': hdl,
        'creatinine_mg_dl': creatinine,
      });

      final response = await http.post(
        Uri.parse('$_baseUrl/predict'),
        headers: {'Content-Type': 'application/json'},
        body: body,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        state = PredictionState(
          predictedBP: (data['predicted_systolic_blood_pressure_mmHg'] as num).toDouble(),
          status: data['status'] as String,
        );
      } else if (response.statusCode == 422) {
        final data = jsonDecode(response.body);
        final detail = data['detail'];
        String msg = 'Validation error';
        if (detail is List && detail.isNotEmpty) {
          msg = detail.map((e) => '${e['loc']?.last}: ${e['msg']}').join('\n');
        }
        state = PredictionState(error: msg);
      } else {
        state = PredictionState(
          error: 'Server error (${response.statusCode}): ${response.body}',
        );
      }
    } catch (e) {
      state = PredictionState(error: 'Connection failed: $e');
    }
  }

  void clearResult() {
    state = const PredictionState();
  }
}

final predictionProvider =
    StateNotifierProvider<PredictionNotifier, PredictionState>(
  (ref) => PredictionNotifier(),
);
