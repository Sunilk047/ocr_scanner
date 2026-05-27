import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/repositories/scan_repositoy.dart';
import '../models/bank_details.dart';
import '../parsers/passbook_parser.dart';

part 'passbook_scanner_event.dart';

part 'passbook_scanner_state.dart';

part 'passbook_scanner_bloc.freezed.dart';

class PassbookScannerBloc extends Bloc<PassbookScannerEvent, PassbookScannerState> {
  final ScanRepository _scanRepository;

  PassbookScannerBloc({required ScanRepository scanRepository}) : _scanRepository = scanRepository, super(const PassbookScannerState()) {
    on<_ScanFromCamera>(_onScanFromCamera);
    on<_ScanFromGallery>(_onScanFromGallery);
    on<_Reset>(_onReset);
  }

  Future<void> _onScanFromCamera(_ScanFromCamera event, Emitter<PassbookScannerState> emit) async {
    emit(const PassbookScannerState(status: PassbookScanStatus.loading));
    try {
      final result = await _scanRepository.scanFromCamera();
      if (result == null) {
        emit(PassbookScannerState(status: PassbookScanStatus.error, error: AppConstants.noImageSelected));
        return;
      }
      _processResult(result.file, result.text, emit);
    } catch (e) {
      emit(PassbookScannerState(status: PassbookScanStatus.error, error: 'Scan failed: ${e.toString()}'));
    }
  }

  Future<void> _onScanFromGallery(_ScanFromGallery event, Emitter<PassbookScannerState> emit) async {
    emit(const PassbookScannerState(status: PassbookScanStatus.loading));
    try {
      final result = await _scanRepository.scanFromGallery();
      if (result == null) {
        emit(PassbookScannerState(status: PassbookScanStatus.error, error: AppConstants.noImageSelected));
        return;
      }
      _processResult(result.file, result.text, emit);
    } catch (e) {
      emit(PassbookScannerState(status: PassbookScanStatus.error, error: 'Scan failed: ${e.toString()}'));
    }
  }

  void _processResult(File file, String rawText, Emitter<PassbookScannerState> emit) {
    if (rawText.trim().isEmpty) {
      emit(PassbookScannerState(status: PassbookScanStatus.error, scannedImage: file, error: AppConstants.invalidScan));
      return;
    }

    final details = parsePassbook(rawText);
    final hasData =
        (details.accountHolderName?.isNotEmpty ?? false) || (details.accountNumber?.isNotEmpty ?? false) || (details.ifscCode?.isNotEmpty ?? false);

    if (!hasData) {
      emit(PassbookScannerState(status: PassbookScanStatus.error, scannedImage: file, error: AppConstants.noPassbookData));
    } else {
      emit(PassbookScannerState(status: PassbookScanStatus.success, bankDetails: details, scannedImage: file));
    }
  }

  void _onReset(_Reset event, Emitter<PassbookScannerState> emit) {
    emit(const PassbookScannerState());
  }
}
