import '../../core/Providers/FB Firestore/fbfirestore_repo.dart';
import '../Model/Patient/goal.dart';

class GoalRepo extends FirestoreRepo<Goal> {
  GoalRepo() : super('Goals');

  @override
  Goal? toModel(Map<String, dynamic>? item) => Goal.fromMap(item ?? {});

  @override
  Map<String, dynamic>? fromModel(Goal? item) => item?.toMap() ?? {};
}
