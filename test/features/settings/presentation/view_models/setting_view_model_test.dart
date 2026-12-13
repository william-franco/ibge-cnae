import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ibge_cnae/src/common/patterns/result_pattern.dart';
import 'package:ibge_cnae/src/features/settings/data/data.dart';
import 'package:ibge_cnae/src/features/settings/domain/domain.dart';
import 'package:ibge_cnae/src/features/settings/presentation/view_models/setting_view_model.dart';

import 'package:ibge_cnae/src/common/services/storage_service.dart';
import 'package:ibge_cnae/src/common/services/url_launcher_service.dart';
import 'package:ibge_cnae/src/features/settings/data/data_sources/setting_data_source.dart';

class MockStorageService extends Mock implements StorageService {}
class MockUrlLauncherService extends Mock implements UrlLauncherService {}
class MockSettingDataSource extends Mock implements SettingDataSource {}
class MockSettingRepository extends Mock implements SettingRepository {}
class MockReadThemeUseCase extends Mock implements ReadThemeUseCase {}
class MockUpdateThemeUseCase extends Mock implements UpdateThemeUseCase {}
class MockOpenUrlUseCase extends Mock implements OpenUrlUseCase {}



void main() {
  group('SettingViewModelImpl', () {
    late MockReadThemeUseCase mockReadThemeUseCase;
    late MockUpdateThemeUseCase mockUpdateThemeUseCase;
    late MockOpenUrlUseCase mockOpenUrlUseCase;
    late SettingViewModelImpl viewModel;

    setUpAll(() {
      registerFallbackValue(Uri.parse('https://example.com'));
      registerFallbackValue(
        SuccessResult<SettingModel, SettingException>(
          value: SettingModel(isDarkTheme: false),
        ),
      );
      registerFallbackValue(
        const ErrorResult<SettingModel, SettingException>(
          error: SettingException('dummy'),
        ),
      );
      registerFallbackValue(
        const SuccessResult<void, SettingException>(value: null),
      );
      registerFallbackValue(
        const ErrorResult<void, SettingException>(
          error: SettingException('dummy'),
        ),
      );
    });

    setUp(() {
      mockReadThemeUseCase = MockReadThemeUseCase();
      mockUpdateThemeUseCase = MockUpdateThemeUseCase();
      mockOpenUrlUseCase = MockOpenUrlUseCase();
      viewModel = SettingViewModelImpl(
        readThemeUseCase: mockReadThemeUseCase,
        updateThemeUseCase: mockUpdateThemeUseCase,
        openUrlUseCase: mockOpenUrlUseCase,
      );
    });

    tearDown(() => viewModel.dispose());

    test('starts with default SettingUiModel', () {
      expect(viewModel.state.isDarkTheme, isFalse);
    });

    test('getTheme updates model on success', () async {
      when(() => mockReadThemeUseCase.call()).thenAnswer(
        (_) async => SuccessResult(value: SettingModel(isDarkTheme: true)),
      );

      await viewModel.getTheme();

      expect(viewModel.state.isDarkTheme, isTrue);
    });

    test('changeTheme updates model on success', () async {
      when(() => mockUpdateThemeUseCase.call(isDarkTheme: any(named: 'isDarkTheme')))
          .thenAnswer((_) async => const SuccessResult(value: null));

      await viewModel.changeTheme(isDarkTheme: true);

      expect(viewModel.state.isDarkTheme, isTrue);
    });

    test('openUrl delegates to use case', () async {
      final url = Uri.parse('https://github.com/william-franco');
      when(() => mockOpenUrlUseCase.call(url: any(named: 'url')))
          .thenAnswer((_) async {});

      await viewModel.openUrl(url: url);

      verify(() => mockOpenUrlUseCase.call(url: url)).called(1);
    });
  });
}