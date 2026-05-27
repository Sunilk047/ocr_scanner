import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/repositories/scan_repositoy.dart';
import '../models/card_details.dart';
import '../parsers/card_parser.dart';

part 'card_scanner_event.dart';
part 'card_scanner_state.dart';
part 'card_scanner_bloc.freezed.dart';

class CardScannerBloc extends Bloc<CardScannerEvent, CardScannerState> {
  final ScanRepository _scanRepository;

  CardScannerBloc({required ScanRepository scanRepository}) : _scanRepository = scanRepository, super(const CardScannerState()) {
    on<_ScanFromCamera>(_onScanFromCamera);
    on<_ScanFromGallery>(_onScanFromGallery);
    on<_Reset>(_onReset);
  }

  Future<void> _onScanFromCamera(_ScanFromCamera event, Emitter<CardScannerState> emit) async {
    emit(const CardScannerState(status: CardScanStatus.loading));
    try {
      final result = await _scanRepository.scanFromCamera();
      if (result == null) {
        emit(CardScannerState(status: CardScanStatus.error, error: AppConstants.noImageSelected));
        return;
      }
      _processResult(result.file, result.text, emit);
    } catch (e) {
      emit(CardScannerState(status: CardScanStatus.error, error: 'Scan failed: ${e.toString()}'));
    }
  }

  Future<void> _onScanFromGallery(_ScanFromGallery event, Emitter<CardScannerState> emit) async {
    emit(const CardScannerState(status: CardScanStatus.loading));
    try {
      final result = await _scanRepository.scanFromGallery();
      if (result == null) {
        emit(CardScannerState(status: CardScanStatus.error, error: AppConstants.noImageSelected));
        return;
      }
      _processResult(result.file, result.text, emit);
    } catch (e) {
      emit(CardScannerState(status: CardScanStatus.error, error: 'Scan failed: ${e.toString()}'));
    }
  }

  void _processResult(File file, String rawText, Emitter<CardScannerState> emit) {
    if (rawText.trim().isEmpty) {
      emit(CardScannerState(status: CardScanStatus.error, scannedImage: file, error: AppConstants.invalidScan));
      return;
    }

    final details = parseCard(rawText);

    if (details.cardNumber.isEmpty) {
      emit(CardScannerState(status: CardScanStatus.error, scannedImage: file, error: AppConstants.noCardData));
    } else {
      emit(CardScannerState(status: CardScanStatus.success, cardDetails: details, scannedImage: file));
    }
  }

  void _onReset(_Reset event, Emitter<CardScannerState> emit) {
    emit(const CardScannerState());
  }
}
