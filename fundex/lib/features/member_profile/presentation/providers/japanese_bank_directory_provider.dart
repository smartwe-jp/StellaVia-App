import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/config/environment_provider.dart';
import '../../data/datasources/japanese_bank_directory_source.dart';
import '../../domain/entities/japanese_bank_directory.dart';

final japaneseBankDirectoryProvider = FutureProvider<JapaneseBankDirectory>((
  ref,
) {
  return loadJapaneseBankDirectory(Uri.parse(ref.watch(oaApiBaseUrlProvider)));
});
