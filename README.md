# Puzzles

A personal, ad-free puzzle app for iPhone, built with SwiftUI. It has Sudoku, Solitaire (Klondike, FreeCell and Spider), Nonograms, Checkers and Mahjong, and is set up so more games can be added alongside them.

## Sudoku features

- **Four difficulties.** Easy and Medium need only singles. Hard needs pointing pairs, naked/hidden pairs or triples. Expert needs X-Wing, Y-Wing, XYZ-Wing or Swordfish. Every puzzle has exactly one solution and can be solved by logic alone.
- **Timer** with pause. It pauses automatically when you leave the app.
- **Notes mode** to switch between entering numbers and pencil-mark candidates.
- **Auto candidates** fills in every possible candidate and keeps them up to date as you play.
- **Matching numbers are highlighted** when you select a cell, including matching notes. The cell's row, column and box are shaded too (can be turned off).
- **Undo**, **Erase** and **Restart**.
- **Real-time mistakes.** A wrong number turns red right away, and mistakes are counted (can be turned off).
- **Hints** that name the technique, highlight the pattern on the board and explain it.
- **Training mode** with lessons for Hidden/Naked Singles, Pointing Pairs, Box/Line Reduction, Naked/Hidden Pairs, Naked Triples, X-Wing, Y-Wing, XYZ-Wing and Swordfish. Each lesson explains the idea, then walks through a real board: find it, see the pattern, see the result, apply it. "Another example" loads a new position.
- Your current game is saved automatically.

## Solitaire features

- **Klondike, draw 1 or draw 3**, with unlimited trips through the stock.
- **FreeCell**: every card face up, four free cells, and runs move together when there is room.
- **Spider** with 1, 2 or 4 suits. Finished king-to-ace runs clear themselves.
- **How to play** lessons for FreeCell and Spider. Each one explains an idea, then gives you a small board to try it on, with Show me if you get stuck.
- **Tap or drag.** Tap a card to send it to its best spot, or drag a card or a run anywhere it fits.
- **Undo**, **Hint** and **Restart deal**.
- **Finish** plays out the rest once every card is face up (Klondike) or every column is in order (FreeCell).
- **Timer** with pause, and a move counter.
- Your current game is saved automatically. Deals are random, so some can't be won.

## Nonograms features

- **25 original pictures** in three sizes: 5×5, 10×10 and 15×15. Each one can be solved one line at a time, so there's exactly one answer and no guessing. A solved picture shows on its tile with your best time.
- **Random puzzles** in each size, also guaranteed to need no guessing.
- **Fill and Cross tools.** Tap a square, or drag along a row or column to mark several at once. Dragging back un-marks them.
- **Clues turn grey** when their line matches, and the row and column under your finger are highlighted.
- **Hints** point to a line you can make progress on and show which squares to fill or cross out, with an Apply button. If something is marked wrong, the hint shows that first.
- **Show mistakes as you play** (off by default) marks wrong squares in red and counts them.
- **Lessons**: How to Play, Lines That Add Up, Overlap, Starting From an Edge, How Far a Run Reaches, Finished Lines and Gaps Too Small. Each walks through example rows, plus a practice puzzle.
- **Undo**, **Start over**, a **timer** with pause, and your current puzzle is saved automatically.

## Checkers features

- **Play the computer** on Easy, Medium or Hard, and choose whether you move first. American rules: jumps are required, multiple jumps continue in the same turn, and men reaching the far row are crowned kings.
- **Tap to move.** Tap a piece to see where it can go, then tap the square. For a multiple jump, tap each landing in turn. Pieces that can move get a soft outline (can be turned off).
- **Undo** takes back your move and the computer's reply. **Hint** outlines a good move.
- **Lessons** on moving, capturing, multiple jumps, kings, winning, safe moves and the two-for-one shot. Each one ends with a position to solve on the board.
- **Timer** with pause, and your current game is saved automatically.

## Mahjong features

- **Tile-matching solitaire** with the full 144-tile set: three suits, winds, dragons, flowers and seasons. Remove free tiles in matching pairs; any two flowers match, and so do any two seasons.
- **Three original layouts** shaped for a phone held upright: Garden (72 tiles), Fortress (86) and Pagoda (all 144).
- **Every deal can be cleared.** Deals are built by playing a random game backwards.
- **Hint** shows a free pair (tap again for the next one), **Shuffle** moves the remaining tiles when you're stuck, plus **Undo** and **Restart deal**.
- Blocked tiles are shaded (can be turned off), and the screen tells you how many matches are open.
- Tile art is drawn in code, follows Light/Dark mode, and the tile backs use your theme color.
- **Timer** with pause. Your current game is saved automatically.

## Look and feel

- **Dark mode.** Choose System, Light or Dark from the gear on the home screen or in a game's settings.
- **Colors.** Tint the background (Paper, Sand, Sage, Mint, Sky, Lavender, Blush, or any color with the Color and Strength sliders) and choose the accent used for your numbers, highlights and card backs. Both adjust themselves for dark mode.
- **App icon.** Six icons to choose from (Teal, Forest, Midnight, Paper, Sunset, Mono), from the gear on the home screen. Redraw them with `python3 tools/make_icons.py`.

## Run it on your iPhone

You need a Mac with **Xcode 16 or newer** and a free Apple ID. No paid developer account is needed.

1. **Get the code.** In Terminal:
   ```
   git clone https://github.com/jeffersonbrewer/puzzles-app.git
   open puzzles-app/Puzzles.xcodeproj
   ```
2. **Sign in to Xcode.** Xcode > Settings > Accounts, click **+** and add your Apple ID.
3. **Set the team.** In the left sidebar click the blue **Puzzles** project, select the **Puzzles** target, open **Signing & Capabilities**, keep "Automatically manage signing" checked and pick your name **(Personal Team)** under Team. If Xcode says the bundle identifier is taken, change `com.jeffersonbrewer.Puzzles` to anything unique, like `com.yourname.puzzles`.
4. **Connect your iPhone** with a cable and unlock it. Tap **Trust** if asked.
5. **Turn on Developer Mode** on the phone (first time only): Settings > Privacy & Security > Developer Mode, turn it on and let the phone restart.
6. **Pick your iPhone** in the device menu at the top of Xcode and press **Run** (the ▶ button, or Cmd+R).
7. **Trust the developer** on the phone (first time only): Settings > General > VPN & Device Management, tap your Apple ID and tap **Trust**. Then open Puzzles.

With a free Apple ID, apps you install this way expire after **7 days**. When that happens, connect the phone and press Run again; your saved game stays. (A paid Apple Developer account, $99/year, extends this to a year.)

You can also press Run with an iPhone simulator selected to try it on the Mac.

## Project layout

```
Puzzles.xcodeproj         Xcode project (uses synchronized folders, so new files in Puzzles/ are picked up automatically)
Puzzles/
  PuzzlesApp.swift        App entry point
  Home/HomeView.swift     Game picker. Add new games to the PuzzleGame enum here.
  Shared/Theme.swift      Colors and small helpers shared by all games
  Sudoku/
    SudokuHomeView.swift  Continue, new game, training, settings
    Engine/               Grid geometry, brute-force solver, generator, human-style logic solver
    Game/                 Game state (undo, notes, timer, hints) and the board/game screens
    Training/             Lesson text and lesson screens
  Solitaire/
    SolitaireHomeView.swift  Continue, new games, lessons, settings
    Engine/               Cards and the Klondike, FreeCell and Spider rules, hints, finishing (no UI)
    Game/                 Game state (undo, timer, saving), card drawing and the board/game screens
    Lessons/              FreeCell and Spider lesson text, practice boards and screens
  Nonograms/
    NonogramsHomeView.swift  Continue, picture sets, random puzzles, lessons, settings
    Engine/               Puzzle model, line solver, picture sets (NonogramLibrary.swift is generated)
    Game/                 Game state (marking, undo, hints, timer, saving) and the board/game screens
    Training/             Lesson text and lesson screens
  Checkers/
    CheckersHomeView.swift   Continue, new game, lessons, settings
    Engine/               Board and rules, and the computer opponent (alpha-beta search)
    Game/                 Game state (undo, hints, saving) and the board/game screens
    Lessons/              Lesson text and positions, and the lesson screens
  Mahjong/
    MahjongHomeView.swift    Continue, layouts, settings
    Engine/               Tiles, layouts, matching rules and deal building (no UI)
    Game/                 Game state (undo, hints, shuffle, timer, saving) and the board/game screens
  Assets.xcassets         App icon and accent color
tools/                    Python references of the engines, used to build the Sudoku training bank and the Nonograms pictures; checkers_reference.py checks the checkers lesson positions
```

### Adding another game

1. Create a folder such as `Puzzles/Minesweeper/` with its own views and logic.
2. In `Home/HomeView.swift`, add its case to `PuzzleGame` and return its main view from `destination`.

### Regenerating training examples

`Puzzles/Sudoku/Engine/TrainingBank.swift` holds puzzles known to reach each technique. To make new ones, run `python3 tools/make_training_bank.py` from the `tools` folder and copy the output into that file.

### Adding Nonograms pictures

Draw the picture in `tools/nonogram_art.py` (`#` filled, `.` empty), then run `python3 make_nonograms.py` from the `tools` folder. It checks that each picture can be solved without guessing and rewrites `Puzzles/Nonograms/Engine/NonogramLibrary.swift`.
