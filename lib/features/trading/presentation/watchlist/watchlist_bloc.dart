import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../data/trading_repository.dart';
import '../../domain/models/trading_models.dart';

part 'watchlist_bloc.freezed.dart';

@freezed
abstract class WatchlistEvent with _$WatchlistEvent {
  const factory WatchlistEvent.started() = _Started;
  const factory WatchlistEvent.selectTab(int index) = _SelectTab;
  const factory WatchlistEvent.create(String name) = _Create;
  const factory WatchlistEvent.rename({
    required String id,
    required String name,
  }) = _Rename;
  const factory WatchlistEvent.delete(String id) = _Delete;
  const factory WatchlistEvent.addSymbol(String symbol) = _AddSymbol;
  const factory WatchlistEvent.removeSymbol(String symbol) = _RemoveSymbol;
  const factory WatchlistEvent.reorder({
    required int oldIndex,
    required int newIndex,
  }) = _Reorder;
}

@freezed
abstract class WatchlistState with _$WatchlistState {
  const WatchlistState._();

  const factory WatchlistState({
    @Default([]) List<Watchlist> lists,
    @Default(0) int selectedIndex,
    @Default(false) bool loaded,
  }) = _WatchlistState;

  Watchlist? get current {
    if (lists.isEmpty) return null;
    final i = selectedIndex.clamp(0, lists.length - 1);
    return lists[i];
  }
}

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc({TradingRepository? repository})
    : _repository = repository ?? TradingRepository(),
      super(const WatchlistState()) {
    on<WatchlistEvent>((event, emit) async {
      await event.when(
        started: () async {
          final snap = _repository.loadWatchlists();
          emit(
            WatchlistState(
              lists: snap.lists,
              selectedIndex: snap.selectedIndex.clamp(0, snap.lists.length - 1),
              loaded: true,
            ),
          );
        },
        selectTab: (index) async {
          final next = state.copyWith(selectedIndex: index);
          emit(next);
          await _persist(next);
        },
        create: (name) async {
          final trimmed = name.trim();
          if (trimmed.isEmpty) return;
          final list = Watchlist(
            id: const Uuid().v4(),
            name: trimmed,
            symbols: const [],
          );
          final lists = [...state.lists, list];
          final next = state.copyWith(
            lists: lists,
            selectedIndex: lists.length - 1,
          );
          emit(next);
          await _persist(next);
        },
        rename: (id, name) async {
          final trimmed = name.trim();
          if (trimmed.isEmpty) return;
          final lists = [
            for (final list in state.lists)
              list.id == id ? list.copyWith(name: trimmed) : list,
          ];
          final next = state.copyWith(lists: lists);
          emit(next);
          await _persist(next);
        },
        delete: (id) async {
          if (state.lists.length <= 1) return;
          final lists = state.lists.where((l) => l.id != id).toList();
          var selected = state.selectedIndex;
          if (selected >= lists.length) selected = lists.length - 1;
          final next = state.copyWith(lists: lists, selectedIndex: selected);
          emit(next);
          await _persist(next);
        },
        addSymbol: (symbol) async {
          final current = state.current;
          if (current == null || current.symbols.contains(symbol)) return;
          final lists = [
            for (final list in state.lists)
              list.id == current.id
                  ? list.copyWith(symbols: [...list.symbols, symbol])
                  : list,
          ];
          final next = state.copyWith(lists: lists);
          emit(next);
          await _persist(next);
        },
        removeSymbol: (symbol) async {
          final current = state.current;
          if (current == null) return;
          final lists = [
            for (final list in state.lists)
              list.id == current.id
                  ? list.copyWith(
                      symbols: list.symbols.where((s) => s != symbol).toList(),
                    )
                  : list,
          ];
          final next = state.copyWith(lists: lists);
          emit(next);
          await _persist(next);
        },
        reorder: (oldIndex, newIndex) async {
          final current = state.current;
          if (current == null) return;
          var dest = newIndex;
          if (dest > oldIndex) dest -= 1;
          final symbols = [...current.symbols];
          final item = symbols.removeAt(oldIndex);
          symbols.insert(dest, item);
          final lists = [
            for (final list in state.lists)
              list.id == current.id ? list.copyWith(symbols: symbols) : list,
          ];
          final next = state.copyWith(lists: lists);
          emit(next);
          await _persist(next);
        },
      );
    });
  }

  final TradingRepository _repository;

  Future<void> _persist(WatchlistState state) {
    return _repository.saveWatchlists(
      WatchlistsSnapshot(
        lists: state.lists,
        selectedIndex: state.selectedIndex,
      ),
    );
  }
}
