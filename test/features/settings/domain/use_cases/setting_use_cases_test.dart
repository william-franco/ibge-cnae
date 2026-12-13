import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ibge_cnae/src/common/patterns/result_pattern.dart';
import 'package:ibge_cnae/src/features/settings/data/data.dart';
import 'package:ibge_cnae/src/features/settings/domain/domain.dart';

import '../../settings_fixtures.dart';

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
  setUpAll(registerSettingsDummies);

  late MockSettingRepository mockRepository;

  setUp(() {
    mockRepository = MockSettingRepository();
  });

  group('ReadThemeUseCase', () {
    test('delegates to repository', () async {
      when(() => mockRepository.readTheme()).thenAnswer(
        (_) async => SuccessResult(value: SettingModel(isDarkTheme: false)),
      );
      final useCase = ReadThemeUseCaseImpl(settingRepository: mockRepository);

      await useCase();

      verify(() => mockRepository.readTheme()).called(1);
    });
  });

  group('UpdateThemeUseCase', () {
    test('delegates to repository', () async {
      when(
        () => mockRepository.updateTheme(isDarkTheme: any(named: 'isDarkTheme')),
      ).thenAnswer((_) async => const SuccessResult(value: null));
      final useCase = UpdateThemeUseCaseImpl(settingRepository: mockRepository);

      await useCase(isDarkTheme: true);

      verify(() => mockRepository.updateTheme(isDarkTheme: true)).called(1);
    });
  });

  group('OpenUrlUseCase', () {
    test('delegates to repository', () async {
      final url = Uri.parse('https://github.com/william-franco');
      when(() => mockRepository.openUrl(url: url)).thenAnswer((_) async {});
      final useCase = OpenUrlUseCaseImpl(settingRepository: mockRepository);

      await useCase(url: url);

      verify(() => mockRepository.openUrl(url: url)).called(1);
    });
  });
}