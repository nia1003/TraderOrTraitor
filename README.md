# Top Trader! — A Turn-Based Stock Trading Game in C++

Final project for **Programming Design** (IM 1003), Department of Information Management, National Taiwan University (Fall 2024). Team project; see [Team](#team).

Players buy and sell ten stocks over ten rounds while market events move prices, and compete against computer-controlled traders that follow different strategies. Each round announces three news events (for example, a product launch, a trade agreement, or a pandemic outbreak) that shift the prices of the affected stocks. Players can also use character abilities, such as peeking at upcoming events or hedging a position. The player with the highest total asset value at the end wins.

## Object-oriented design

The game is built around small class hierarchies that share interfaces through inheritance and polymorphism:

| Hierarchy | Classes | Role |
|---|---|---|
| `Character` (abstract) | `Player` → `Retail`, `Rich`; `Robot` → `ShortTerm`, `LongTerm`, `Defensive`, `Insider` | Every trader implements `takeAction(Stage&, const Round&)`. Human players read commands from the console; each robot type implements its own trading strategy (short-term, long-term, defensive, or insider-informed). |
| `Skill` (abstract) | `Foresight`, `AssetGrowth`, `Hedge`, `InsideScoop`, `Gamble`, `Peek` | Character abilities that share `activate(Stage&, Character&)` and `showInfo()`. |
| `Event` | — | A news event with an impact on a weighted set of stocks. |
| `Stock`, `Stage`, `Round` | — | Stock prices and descriptions, the ten-round stage controller, and the events applied in each round. |

```
Trader/
├── Character.h/.cpp   Players and computer-controlled traders
├── Skill.h/.cpp       Character abilities
├── Event.h/.cpp       Market events and price impacts
├── Stock.h/.cpp       Stocks and price updates
├── Stage.h/.cpp       Round progression and results
├── RandomInt.h/.cpp   Random-number helper
└── test_round.cpp     Entry point: defines the stocks and the 30 events of the 10 rounds
gui-prototype/         Unfinished SFML graphical interface (not required to play)
```

## Build and run

Requires a C++17 compiler.

```bash
make
./trader
```

or, without `make`:

```bash
g++ -std=c++17 Trader/*.cpp -o trader
./trader
```

On Windows, the program switches the console to UTF-8 automatically. On macOS and Linux, use a UTF-8 terminal. In-game text is in Traditional Chinese.

## GUI prototype

`gui-prototype/` contains an early SFML 2.5 interface that was not completed. It needs SFML installed (`gui-prototype/setup.sh` downloads it) and does not build as-is. The console game in `Trader/` is the complete version.

## Team

Developed by a four-person team. GitHub contributors: @Frank474747, @nia1003 (also committed as hithereimnia), and Maurice. Liang-Chieh (Nia) Lee implemented the trading logic, character abilities, computer-controlled traders, and round progression.
