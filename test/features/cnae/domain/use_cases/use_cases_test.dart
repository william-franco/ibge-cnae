import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ibge_cnae/src/common/patterns/result_pattern.dart';
import 'package:ibge_cnae/src/features/cnae/data/models/cnae_item_model.dart';
import 'package:ibge_cnae/src/features/cnae/domain/domain.dart';

import '../../cnae_fixtures.dart';

import 'package:ibge_cnae/src/common/services/connection_service.dart';
import 'package:ibge_cnae/src/common/services/http_service.dart';
import 'package:ibge_cnae/src/features/cnae/data/data_sources/cnae_data_source.dart';
import 'package:ibge_cnae/src/features/cnae/domain/repositories/cnae_repository.dart';
import 'package:ibge_cnae/src/features/cnae/domain/use_cases/use_cases.dart';

class MockConnectionService extends Mock implements ConnectionService {}
class MockHttpService extends Mock implements HttpService {}
class MockCnaeDataSource extends Mock implements CnaeDataSource {}
class MockCnaeRepository extends Mock implements CnaeRepository {}
class MockListSecoesUseCase extends Mock implements ListSecoesUseCase {}
class MockListDivisoesUseCase extends Mock implements ListDivisoesUseCase {}
class MockListGruposUseCase extends Mock implements ListGruposUseCase {}
class MockListClassesUseCase extends Mock implements ListClassesUseCase {}
class MockGetClasseDetailUseCase extends Mock implements GetClasseDetailUseCase {}


void main() {
  setUpAll(registerDummies);

  late MockCnaeRepository mockRepository;

  setUp(() {
    mockRepository = MockCnaeRepository();
  });

  group('ListDivisoesUseCase', () {
    late ListDivisoesUseCaseImpl useCase;

    setUp(() {
      useCase = ListDivisoesUseCaseImpl(cnaeRepository: mockRepository);
    });

    test('rejects empty secao id', () async {
      final result = await useCase('  ');

      expect(result, isA<ErrorResult>());
      verifyNever(() => mockRepository.listDivisoes(secaoId: any(named: 'secaoId')));
    });

    test('delegates to repository', () async {
      when(
        () => mockRepository.listDivisoes(secaoId: any(named: 'secaoId')),
      ).thenAnswer(
        (_) async => SuccessResult(
          value: [CnaeItemModel.fromJson(cnaeItemJson())],
        ),
      );

      final result = await useCase('A');

      expect(result, isA<SuccessResult>());
      verify(() => mockRepository.listDivisoes(secaoId: 'A')).called(1);
    });
  });

  group('GetClasseDetailUseCase', () {
    late GetClasseDetailUseCaseImpl useCase;

    setUp(() {
      useCase = GetClasseDetailUseCaseImpl(cnaeRepository: mockRepository);
    });

    test('rejects empty classe id', () async {
      final result = await useCase('');

      expect(result, isA<ErrorResult>());
    });
  });
}