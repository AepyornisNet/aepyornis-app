abstract final class Routes {
  static const main = '/';
  static const home = '/home';
  static const login = '/login';
  static const workouts = '/$workoutRelative';
  static const workoutRelative = 'workout';
  static const workoutCreateRelative = 'new';
  static const workoutCreate = '$workouts/$workoutCreateRelative';
  static String workoutWithId(int id) => '$workouts/$id';
  static String workoutEdit(int id) => '$workouts/$id/edit';
  static const record = '/record';
  static const stats = '/statistics';
  static const statisticRecordRankingRelative = 'records/:workoutType/:label';
  static String statisticRecordRanking(String workoutType, String label) =>
      '$stats/records/$workoutType/${Uri.encodeComponent(label)}';
  static const settings = '/settings';
  static const settingsHealthRelative = 'health';
  static const settingsHealth = '$settings/$settingsHealthRelative';
  static const settingsHealthWorkoutsRelative = 'workouts';
  static const settingsHealthWorkouts =
      '$settingsHealth/$settingsHealthWorkoutsRelative';
  static const settingsGarminRelative = 'garmin';
  static const settingsGarmin = '$settings/$settingsGarminRelative';
  static const settingsGarminWorkoutsRelative = 'workouts';
  static const settingsGarminWorkouts =
      '$settingsGarmin/$settingsGarminWorkoutsRelative';
  static const settingsHammerheadRelative = 'hammerhead';
  static const settingsHammerhead = '$settings/$settingsHammerheadRelative';
  static const settingsProfileRelative = 'profile';
  static const settingsProfile = '$settings/$settingsProfileRelative';
  static const settingsPrivacyRelative = 'privacy';
  static const settingsPrivacy = '$settings/$settingsPrivacyRelative';
  static const settingsFollowersRelative = 'followers';
  static const settingsFollowers = '$settings/$settingsFollowersRelative';
  static const settingsActionsRelative = 'actions';
  static const settingsActions = '$settings/$settingsActionsRelative';
  static const followers = '/followers';
  static const userSearch = '/people/search';
  static String userProfile(String handle) =>
      '/people/profile?handle=${Uri.encodeComponent(handle)}';
  static const userProfileBase = '/people/profile';
  static const measurements = '/measurements';
  static const equipment = '/equipment';
  static const equipmentCreate = '/equipment/create';
  static String equipmentDetail(int id) => '$equipment/$id';
  static String equipmentEdit(int id) => '$equipment/$id/edit';
  static const routeSegments = '/route-segments';
  static String routeSegmentDetail(int id) => '$routeSegments/$id';
  static const notifications = '/notifications';
  static const syncWorkouts = '/sync-workouts';
}
