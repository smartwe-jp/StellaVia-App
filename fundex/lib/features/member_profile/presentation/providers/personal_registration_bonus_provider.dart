import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../host_miles/presentation/providers/host_miles_providers.dart';
import '../support/mypage_miles_history.dart';
import 'mypage_membership_providers.dart';

final personalRegistrationBonusProvider = FutureProvider.autoDispose<num?>((
  ref,
) async {
  if (ref.watch(myPageMembershipIdentityProvider) == null) return null;
  final page = await ref
      .watch(hostMilesRepositoryProvider)
      .fetchTransactions(bizType: 'EARN_FIRST_IDENTIFY');
  return registrationBonusAmount(page.rows);
});
