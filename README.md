# 021 Trade

A production-ready Flutter mock stock-trading app for the 021 Trading App Assignment. It runs entirely on-device: no API keys, Firebase project, backend, or environment variables are required.

## Run

Prerequisites: Flutter on the stable channel with Dart 3.9 or newer.

```bash
git clone https://github.com/PratapPatil145/trading_application.git
cd trading_application
flutter pub get
flutter run
```

Run the quality suite:

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

## Assignment features

- Multiple persisted watchlists: create, rename, delete, switch, search, add, swipe-remove, and drag-reorder stocks.
- One mock market feed for all 10 required NSE symbols, with configurable frequency and directional 300 ms price flashes.
- Live Buy/Sell ticket with integer quantity validation, current LTP, projected value, wallet and held-quantity checks, execution receipt, and persistent order history.
- Live holdings with quantity, average cost, LTP, value, P&L, aggregate portfolio totals, and dynamic sorting by P&L, symbol, or current value.
- Wallet editing and full demo reset, persisted locally with `shared_preferences`.
- Empty states and watchlist-to-ticket / holdings-to-ticket navigation.

The initial wallet is ₹1,00,000.00. The required symbols are:

`RELIANCE`, `TCS`, `INFY`, `HDFCBANK`, `ICICIBANK`, `SBIN`, `ITC`, `LT`, `BHARTIARTL`, and `AXISBANK`.

## Architecture

The app follows a feature-first structure and keeps business state in BLoCs:

```text
lib/
├── core/
│   ├── money/                 Decimal/paise calculations and INR formatting
│   ├── persistence/           SharedPreferences adapter
│   └── theme/                 Carbon dark design system
├── data/
│   ├── market/                Singleton broadcast mock feed
│   └── stocks/                Canonical 10-stock catalog
└── features/trading/
    ├── data/                  Persistence and atomic order execution
    ├── domain/                Models and portfolio calculations
    └── presentation/
        ├── watchlist/         WatchlistBloc and UI
        ├── portfolio/         PortfolioBloc
        ├── holdings/          Live portfolio UI
        ├── ticket/            Buy/Sell workflow
        ├── orders/            Wallet, history, feed controls
        ├── shell/             Three-tab navigation
        └── widgets/           Fine-grained live-price binders
```

`MarketDataService` is the single source of truth for prices. It maintains prices as integer paise, applies a ±5–50 basis-point random walk, and publishes per-symbol broadcast streams. Each visible price leaf subscribes only to its own symbol, is keyed by symbol during reordering, and is wrapped in a repaint boundary. Inactive navigation tabs unsubscribe through `TickerMode`.

Cross-symbol portfolio totals and live sort order use a separate frame signal capped at 10 updates per second; individual visible prices still receive every tick. This bounds aggregate work during the 200-stock-ticks/second stress preset while retaining responsive cells.

All money, order values, weighted average prices, wallet balances, and P&L values use `Decimal` plus integer-paise boundaries. Only final display formatting converts to a number for `intl`'s Indian grouping.

## Persistence and edge cases

- Watchlists, selected watchlist, holdings, wallet, orders, and tick interval survive restarts.
- Unknown/corrupt persisted symbols and invalid records are filtered on restore; unreadable snapshots fall back to safe defaults.
- Buys are revalidated against the wallet and sells against holdings inside the repository, not only in the UI.
- Execution reads the latest feed price when the BLoC handles submit.
- Selling the final share removes the holding; order history is capped at 500 records.
- Feed work pauses while the app is backgrounded and resumes with a current snapshot.

## Walkthrough recording checklist

Record a short Loom or device screen recording and attach its public URL to the final submission. A concise flow is:

1. Create and rename a watchlist, add two symbols, drag-reorder one, swipe-remove one, then relaunch to show persistence.
2. Show matching live prices for a symbol present in two watchlists and the green/red tick flash.
3. Open Orders & Wallet, select **50 ticks/s** and **Stress 200/s**, then scroll the 10-stock watchlist.
4. Open a Buy ticket, show live estimated value, demonstrate insufficient funds, place a valid buy, and show the execution receipt.
5. Open the new holding, demonstrate oversell validation, place a partial sell, and show order history/wallet changes.
6. Change every holdings sort mode and show live portfolio totals, then sell the remaining quantity to demonstrate automatic removal.

## Test coverage

Tests cover decimal rounding/percentages, exact aggregate portfolio math, default and restored persistence, buy/weighted-average/sell accounting, insufficient-balance and oversell rejection, tick-rate bounds, and a widget-level end-to-end buy flow through confirmation into Holdings.
