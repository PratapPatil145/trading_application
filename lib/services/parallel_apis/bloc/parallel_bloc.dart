import 'package:bloc_project/services/parallel_apis/models/parallel_model.dart';
import 'package:bloc_project/services/parallel_apis/repo/parallel_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
part 'parallel_bloc.freezed.dart';

@freezed
class ParallelState with _$ParallelState {
  const factory ParallelState.initial() = _Initial;
  const factory ParallelState.loading() = _Loading;
  const factory ParallelState.error(String message) = _Error;
  // Pass your model here
  const factory ParallelState.success(List<ParallelModel> model) = _Success;
}

@freezed
class ParallelEvent with _$ParallelEvent {
  const factory ParallelEvent.getData() = _GetData;
}

@lazySingleton@lazySingleton
class ParallelBloc extends Bloc<ParallelEvent, ParallelState> {
  ParallelBloc() : super(const ParallelState.initial()) {
    on<ParallelEvent>((event, emit) async {
      await event.when(
        getData: () async {
          try {
            emit(const ParallelState.loading());

            // Fetch the generated list straight from the repository
            List<ParallelModel> postsList = await ParallelRepo().getData();
print("List of ${postsList.length}");
            // Deliver the direct list to the state
            emit(ParallelState.success(postsList));
          } catch (e) {
            print("paralle bloc Error ${e.toString()}");
            emit(ParallelState.error(e.toString()));
          }
        },
      );
    });
  }
}
