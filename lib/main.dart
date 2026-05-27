import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/repositories/ocr_repository.dart';
import 'core/repositories/scan_repositoy.dart';
import 'core/services/image_source_service.dart';
import 'core/services/mlkit_text_recognition_service.dart';
import 'core/theme/app_theme.dart';
import 'features/card_scanner/bloc/card_scanner_bloc.dart';
import 'features/home/home_page.dart';
import 'features/passbook_scanner/bloc/passbook_scanner_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  runApp(const OcrScannerApp());
}

class OcrScannerApp extends StatelessWidget {
  const OcrScannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Build the dependency graph once at the root
    final scanRepository = ScanRepository(
      ocrRepository: OcrRepository(service: MlKitTextRecognitionService()),
      imageSourceService: ImageSourceService(),
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CardScannerBloc(scanRepository: scanRepository)),
        BlocProvider(create: (_) => PassbookScannerBloc(scanRepository: scanRepository)),
      ],
      child: MaterialApp(title: 'OCR Scanner', debugShowCheckedModeBanner: false, theme: AppTheme.light, home: const HomePage()),
    );
  }
}
