import 'package:decimal/decimal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../data/market/market_data_service.dart';
import '../../data/trading_repository.dart';
import '../../domain/models/trading_models.dart';

part 'portfolio_bloc.freezed.dart';

@freezed
abstract class PortfolioEvent with _$PortfolioEvent {
  const factory PortfolioEvent.started() = _Started;
  const factory PortfolioEvent.placeOrder({
    required String symbol,
    required OrderSide side,
    required int qty,
  }) = _PlaceOrder;
  const factory PortfolioEvent.setWallet(Decimal amount) = _SetWallet;
  const factory PortfolioEvent.resetDemo() = _ResetDemo;
  const factory PortfolioEvent.setSort(HoldingsSort sort) = _SetSort;
  const factory PortfolioEvent.clearMessage() = _ClearMessage;
}

@freezed
abstract class PortfolioState with _$PortfolioState {
  const factory PortfolioState({
    required Decimal wallet,
    @Default([]) List<Holding> holdings,
    @Default([]) List<TradeOrder> orders,
    @Default(HoldingsSort.pnlDesc) HoldingsSort sort,
    @Default(false) bool loaded,
    String? flashMessage,
    String? errorMessage,
  }) = _PortfolioState;
}

class PortfolioBloc extends Bloc<PortfolioEvent, PortfolioState> {
  PortfolioBloc({TradingRepository? repository})
    : _repository = repository ?? TradingRepository(),
      super(PortfolioState(wallet: TradingRepository.defaultWallet)) {
    on<PortfolioEvent>((event, emit) async {
      await event.when(
        started: () async {
          final snap = _repository.loadPortfolio();
          emit(
            state.copyWith(
              wallet: snap.wallet,
              holdings: snap.holdings,
              orders: snap.orders,
              loaded: true,
              errorMessage: null,
            ),
          );
        },
        placeOrder: (symbol, side, qty) async {
          try {
            final tick = MarketDataService.instance.latest(symbol);
            if (tick == null) {
              throw OrderRejected('A live market price is not available.');
            }
            final next = await _repository.placeOrder(
              current: _snapshot,
              symbol: symbol,
              side: side,
              qty: qty,
              ltp: tick.ltp,
            );
            final verb = side == OrderSide.buy ? 'Bought' : 'Sold';
            emit(
              state.copyWith(
                wallet: next.wallet,
                holdings: next.holdings,
                orders: next.orders,
                flashMessage: '$verb $qty $symbol',
                errorMessage: null,
              ),
            );
          } on OrderRejected catch (e) {
            emit(state.copyWith(errorMessage: e.message, flashMessage: null));
          }
        },
        setWallet: (amount) async {
          try {
            final next = await _repository.setWallet(_snapshot, amount);
            emit(
              state.copyWith(
                wallet: next.wallet,
                flashMessage: 'Wallet updated',
                errorMessage: null,
              ),
            );
          } on OrderRejected catch (e) {
            emit(state.copyWith(errorMessage: e.message));
          }
        },
        resetDemo: () async {
          final next = await _repository.resetDemo(_snapshot);
          emit(
            state.copyWith(
              wallet: next.wallet,
              holdings: next.holdings,
              orders: next.orders,
              flashMessage: 'Demo data reset to ₹1,00,000',
              errorMessage: null,
            ),
          );
        },
        setSort: (sort) async {
          emit(state.copyWith(sort: sort));
        },
        clearMessage: () async {
          emit(state.copyWith(flashMessage: null, errorMessage: null));
        },
      );
    });
  }

  final TradingRepository _repository;

  PortfolioSnapshot get _snapshot => PortfolioSnapshot(
    wallet: state.wallet,
    holdings: state.holdings,
    orders: state.orders,
  );

  int heldQty(String symbol) {
    final match = state.holdings.where((h) => h.symbol == symbol);
    return match.isEmpty ? 0 : match.first.qty;
  }
}
