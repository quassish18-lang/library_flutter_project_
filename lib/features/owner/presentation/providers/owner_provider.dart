import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_provider.dart';
import '../../data/owner_repository.dart';

final ownerRepositoryProvider = Provider<OwnerRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return OwnerRepository(dio);
});
