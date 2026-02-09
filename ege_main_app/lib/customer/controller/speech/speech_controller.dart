import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:speech_to_text/speech_to_text.dart';

class SpeechController extends GetxController {
  final SpeechToText _speechToText = SpeechToText();
  
  RxBool isListening = false.obs;
  RxBool isAvailable = false.obs;
  RxString voiceText = ''.obs;
  RxString lastRecognizedWords = ''.obs;
  
  VoidCallback? onSpeechResult;
  Function(String)? onFinalResult;
  
  @override
  void onInit() {
    super.onInit();
    _initSpeechRecognition();
  }
  
  @override
  void onClose() {
    _speechToText.stop();
    super.onClose();
  }
  
  Future<void> _initSpeechRecognition() async {
    try {
      isAvailable.value = await _speechToText.initialize(
        onStatus: (status) {
          isListening.value = status == ApiParams.listening;
          onSpeechResult?.call();
        },
        onError: (error) {
          isListening.value = false;
          Constant().showCommonSnackBar(message: error.errorMsg,isError: true);
        },
      );
    } catch (e) {
      isAvailable.value = false;
      Constant().showCommonSnackBar(message: AppTexts.speechRecognitionInitializationFailed,isError: true);
    }
  }
  
  Future<void> startVoiceSearch() async {
    if (!isAvailable.value) {
      await _initSpeechRecognition();
      return;
    }
    
    if (!isListening.value) {
      try {
        await _speechToText.listen(
          onResult: (result) {
            voiceText.value = result.recognizedWords;
            
            if (result.finalResult) {
              lastRecognizedWords.value = result.recognizedWords;
              onFinalResult?.call(result.recognizedWords);
              stopVoiceSearch();
            }
          },
          listenFor: const Duration(seconds: 10),
          pauseFor: const Duration(seconds: 3),
          partialResults: true,
          localeId: 'en_US',
        );
      } catch (e) {
        Constant().showCommonSnackBar(message: AppTexts.failedToStartSpeechRecognition,isError: true);
      }
    } else {
      stopVoiceSearch();
    }
  }
  
  void stopVoiceSearch() {
    _speechToText.stop();
    isListening.value = false;
  }
  
  void clearVoiceText() {
    voiceText.value = '';
    lastRecognizedWords.value = '';
  }
  
  void setCallbacks({
    VoidCallback? onSpeechResult,
    Function(String)? onFinalResult,
  }) {
    this.onSpeechResult = onSpeechResult;
    this.onFinalResult = onFinalResult;
  }
}
