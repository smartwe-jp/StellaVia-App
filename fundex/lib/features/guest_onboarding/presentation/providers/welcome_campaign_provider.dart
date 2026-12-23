import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/config/environment_provider.dart';
import '../../data/welcome_campaign.dart';

final welcomeCampaignProvider = FutureProvider.autoDispose<WelcomeCampaign?>(
  (ref) => loadWelcomeCampaign(ref.watch(oaApiBaseUrlProvider)),
);
