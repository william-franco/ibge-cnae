import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ibge_cnae/src/common/patterns/result_pattern.dart';
import 'package:ibge_cnae/src/common/patterns/state_pattern.dart';
import 'package:ibge_cnae/src/features/cnae/domain/domain.dart';
import 'package:ibge_cnae/src/features/cnae/presentation/view_models/cnae_detail_view_model.dart';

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

  late MockGetClasseDetailUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetClasseDetailUseCase();
  });

  test('loadDetail emits success', () async {
    when(() => mockUseCase(any())).thenAnswer(
      (_) async => SuccessResult(value: cnaeClasseEntity()),
    );
    final viewModel = CnaeDetailViewModelImpl(
      getClasseDetailUseCase: mockUseCase,
    );

    await viewModel.loadDetail('01113');

    expect(
      viewModel.state,
      isA<SuccessState<CnaeClasseEntity, CnaeException>>(),
    );
  });
}