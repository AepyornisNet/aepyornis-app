import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/auth/auth_repository.dart';
import '../data/repositories/auth/auth_repository_remote.dart';
import '../data/repositories/equipment/equipment_repository.dart';
import '../data/repositories/equipment/equipment_repository_remote.dart';
import '../data/repositories/measurement/measurement_repository.dart';
import '../data/repositories/measurement/measurement_repository_remote.dart';
import '../data/repositories/workout/workout_repository.dart';
import '../data/repositories/workout/workout_repository_remote.dart';
import '../data/services/api/api_client.dart';
import '../data/services/auth_storage_service.dart';
import '../data/services/background_sync_service.dart';
import '../data/services/garmin/garmin_connect_service.dart';
import '../data/services/garmin/garmin_storage_service.dart';
import '../data/services/health_connect/health_connect_service.dart';
import '../data/services/measurement_sync_service.dart';
import '../data/services/oauth_service.dart';
import '../data/services/share_intent_service.dart';
import '../data/services/shared_preferences_service.dart';
import '../data/services/workout_sync_inbox_service.dart';
import '../ui/home/view_models/home_viewmodel.dart';
import '../ui/route_segments/view_models/route_segments_map_viewmodel.dart';
import '../ui/workout/list/view_models/workout_list_viewmodel.dart';

import '../data/repositories/notification/notification_repository.dart';
import '../data/repositories/notification/notification_repository_remote.dart';
import '../data/repositories/statistics/statistics_repository.dart';
import '../data/repositories/statistics/statistics_repository_remote.dart';
import '../ui/statistic/heatmap/view_models/heatmap_viewmodel.dart';
import '../ui/statistic/overview/view_models/statistic_overview_viewmodel.dart';

/// Configure dependencies for remote data.
/// This dependency list uses repositories that connect to a remote server.
List<SingleChildWidget> get providersRemote {
  return [
    Provider(create: (context) => ApiClient()),
    Provider(create: (context) => SharedPreferencesService()),
    Provider(create: (context) => AuthStorageService()),
    Provider(
      create: (context) => OAuthService(storage: context.read()),
    ),
    Provider(create: (context) => GarminStorageService()),
    Provider(
      create: (context) => GarminConnectService(storage: context.read()),
    ),
    Provider(create: (context) => HealthConnectService()),
    ChangeNotifierProvider(create: (context) => ShareIntentService()),
    ChangeNotifierProvider(
        create: (context) => AuthRepositoryRemote(
              apiClient: context.read(),
              oauthService: context.read(),
              authStorageService: context.read(),
            ) as AuthRepository),
    Provider(
        create: (context) =>
            EquipmentRepositoryRemote(apiClient: context.read())
                as EquipmentRepository),
    Provider(
        create: (context) =>
            MeasurementRepositoryRemote(apiClient: context.read())
                as MeasurementRepository),
    Provider(
        create: (context) => MeasurementSyncService(
              measurementRepository: context.read(),
              healthConnectService: context.read(),
              garminService: context.read(),
              sharedPreferencesService: context.read(),
            )),
    Provider(
        create: (context) => BackgroundSyncService(
              sharedPreferencesService: context.read(),
            )),
    Provider(
        create: (context) => WorkoutRepositoryRemote(apiClient: context.read())
            as WorkoutRepository),
    Provider(
        create: (context) => WorkoutSyncInboxService(
              healthConnectService: context.read(),
              garminService: context.read(),
              garminStorage: context.read(),
              workoutRepository: context.read(),
              sharedPreferencesService: context.read(),
              apiClient: context.read(),
            )),
    Provider(
        create: (context) =>
            StatisticsRepositoryRemote(apiClient: context.read())
                as StatisticsRepository),
    Provider(
        create: (context) =>
            NotificationRepositoryRemote(apiClient: context.read())
                as NotificationRepository),
    ChangeNotifierProvider(
        create: (context) => WorkoutListViewModel(
              workoutRepository: context.read(),
              authRepository: context.read(),
            )),
    ChangeNotifierProvider(
        create: (context) => HomeViewModel(
              authRepository: context.read(),
              measurementRepository: context.read(),
              sharedPreferencesService: context.read(),
              healthConnectService: context.read(),
              workoutRepository: context.read(),
              apiClient: context.read(),
              workoutSyncInboxService: context.read(),
            )),
    ChangeNotifierProvider(
        create: (context) => StatisticOverviewViewModel(
              statisticsRepository: context.read(),
              measurementRepository: context.read(),
            )),
    ChangeNotifierProvider(
        create: (context) => HeatmapViewModel(
              statisticsRepository: context.read(),
            )),
    ChangeNotifierProvider(
        create: (context) => RouteSegmentsMapViewModel(
              apiClient: context.read(),
            )),
  ];
}
