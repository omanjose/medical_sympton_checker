import 'package:get/get.dart';

import '../constants/app_constants.dart';
import '../models/diagnosis_model.dart';

class MLService extends GetxService {

  Future<List<DiagnosisResultModel>> analyzeSymptoms(List<String> symptoms) async {
    await Future.delayed(const Duration(seconds: 2));

    final results = <DiagnosisResultModel>[];
    final symptomSet = symptoms.map((s) => s.toLowerCase()).toSet();

    if (symptomSet.contains('fever') && symptomSet.contains('cough')) {
      if (symptomSet.contains('body aches')) {
        results.add(DiagnosisResultModel(
          conditionName: 'Influenza (Flu)',
          confidence: 0.85,
          urgency: AppConstants.urgencyMedium,
          description: 'Viral infection causing respiratory illness with systemic symptoms including fever, cough, and body aches.',
          recommendedAction: 'Rest, stay hydrated, and consult a doctor within 48 hours. Antiviral medications may be prescribed if caught early.',
        ));
      }

      results.add(DiagnosisResultModel(
        conditionName: 'Common Cold',
        confidence: 0.68,
        urgency: AppConstants.urgencyLow,
        description: 'Viral infection of the upper respiratory tract causing mild illness.',
        recommendedAction: 'Rest, fluids, and over-the-counter medications. Should resolve in 7-10 days. See doctor if symptoms worsen.',
      ));
    }

    if (symptomSet.contains('nausea') && (symptomSet.contains('vomiting') || symptomSet.contains('diarrhea'))) {
      results.add(DiagnosisResultModel(
        conditionName: 'Gastroenteritis',
        confidence: 0.78,
        urgency: AppConstants.urgencyMedium,
        description: 'Inflammation of the digestive tract causing stomach upset and intestinal symptoms.',
        recommendedAction: 'Stay hydrated with electrolyte solutions. Seek medical attention if severe dehydration or symptoms persist beyond 48 hours.',
      ));
    }

    if (symptomSet.contains('headache') && symptomSet.contains('fatigue')) {
      results.add(DiagnosisResultModel(
        conditionName: 'Tension Headache',
        confidence: 0.72,
        urgency: AppConstants.urgencyLow,
        description: 'Common type of headache often related to stress, tension, or fatigue.',
        recommendedAction: 'Rest in a quiet, dark room. Over-the-counter pain relievers may help. Practice stress management. Consult doctor if frequent.',
      ));
    }

    if (symptomSet.contains('chest pain') || symptomSet.contains('shortness of breath')) {
      results.add(DiagnosisResultModel(
        conditionName: 'Requires Immediate Medical Attention',
        confidence: 0.95,
        urgency: AppConstants.urgencyHigh,
        description: 'Chest pain and breathing difficulties can indicate serious conditions requiring immediate evaluation.',
        recommendedAction: 'SEEK EMERGENCY MEDICAL CARE IMMEDIATELY. Call emergency services or go to the nearest emergency room.',
      ));
    }

    if (symptomSet.contains('cough') && (symptomSet.contains('chest pain') || symptomSet.contains('fatigue'))) {
      results.add(DiagnosisResultModel(
        conditionName: 'Acute Bronchitis',
        confidence: 0.70,
        urgency: AppConstants.urgencyMedium,
        description: 'Inflammation of bronchial tubes, usually following a respiratory infection.',
        recommendedAction: 'Rest, fluids, use humidifier. See doctor if symptoms persist beyond 3 weeks or breathing becomes difficult.',
      ));
    }

    if (results.isEmpty) {
      results.add(DiagnosisResultModel(
        conditionName: 'General Symptoms',
        confidence: 0.60,
        urgency: AppConstants.urgencyLow,
        description: 'Non-specific symptoms that may indicate various conditions or general malaise.',
        recommendedAction: 'Monitor symptoms closely. Rest and stay hydrated. Consult healthcare provider if symptoms persist or worsen.',
      ));
    }

    results.sort((a, b) => b.confidence.compareTo(a.confidence));

    return results.take(3).toList();
  }

  String determineRiskLevel(List<DiagnosisResultModel> results) {
    if (results.isEmpty) return AppConstants.urgencyLow;

    final urgencies = results.map((r) => r.urgency).toList();

    if (urgencies.contains(AppConstants.urgencyHigh)) {
      return AppConstants.urgencyHigh;
    } else if (urgencies.contains(AppConstants.urgencyMedium)) {
      return AppConstants.urgencyMedium;
    }

    return AppConstants.urgencyLow;
  }
}