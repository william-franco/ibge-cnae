import 'package:ibge_cnae/src/common/patterns/result_pattern.dart';
import 'package:ibge_cnae/src/features/settings/data/data.dart';
import 'package:ibge_cnae/src/features/settings/domain/domain.dart';
import 'package:mocktail/mocktail.dart';

void registerSettingsDummies() {
  const error = SettingException('dummy');
  registerFallbackValue(
    const ErrorResult<SettingEntity, SettingException>(error: error),
  );
  registerFallbackValue(
    const ErrorResult<void, SettingException>(error: error),
  );
  registerFallbackValue(
    const ErrorResult<SettingModel, SettingException>(error: error),
  );
  registerFallbackValue(
    const ErrorResult<void, SettingException>(error: error),
  );
}
