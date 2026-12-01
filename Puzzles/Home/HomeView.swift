import SwiftUI

/// Every game in the app. To add a new game, add a case here and give it a
/// destination view in its own folder (like Puzzles/Solitaire/).
enum PuzzleGame: String, CaseIterable, Identifiable {
    case sudoku
    case solitaire
    case nonograms
    case checkers
    case mahjong

    var id: String { rawValue }

    var title: String {
        switch self {
        case .sudoku: return "Sudoku"
        case .solitaire: return "Solitaire"
        case .nonograms: return "Nonograms"
        case .checkers: return "Checkers"
        case .mahjong: return "Mahjong"
        }
    }

    var subtitle: String {
        switch self {
        case .sudoku: return "Classic 9x9 with notes, hints and training"
        case .solitaire: return "Klondike, FreeCell and Spider, with lessons"
        case .nonograms: return "Picture logic puzzles with lessons"
        case .checkers: return "Play the computer, with lessons"
        case .mahjong: return "Tile matching solitaire, three layouts"
        }
    }

    var systemImage: String {
        switch self {
        case .sudoku: return "square.grid.3x3.fill"
        case .solitaire: return "suit.spade.fill"
        case .nonograms: return "square.grid.4x3.fill"
        case .checkers: return "circle.grid.2x2.fill"
        case .mahjong: return "square.stack.3d.up.fill"
        }
    }

    @MainActor @ViewBuilder
    var destination: some View {
        switch self {
        case .sudoku: SudokuHomeView()
        case .solitaire: SolitaireHomeView()
        case .nonograms: NonogramsHomeView()
        case .checkers: CheckersHomeView()
        case .mahjong: MahjongHomeView()
        }
    }
}

struct HomeView: View {
    @State private var showSettings = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {
                    ForEach(PuzzleGame.allCases) { game in
                        NavigationLink { game.destination } label: { GameCard(game: game) }
                            .buttonStyle(.plain)
                    }
                    Text("No ads. No tracking. Just puzzles.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .padding(.top, 8)
                }
                .padding()
            }
            .themedBackground()
            .navigationTitle("Puzzles")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "gearshape")
                    }
                    .accessibilityLabel("Settings")
                }
            }
            .sheet(isPresented: $showSettings) {
                ThemedRoot {
                    NavigationStack {
                        Form {
                            Section("Appearance") {
                                AppearancePicker()
                            }
                            Section {
                                NavigationLink {
                                    ThemeSettingsView()
                                } label: {
                                    ThemeColorRow()
                                }
                                NavigationLink {
                                    AppIconPickerView()
                                } label: {
                                    Text("App Icon")
                                }
                            }
                        }
                        .themedBackground()
                        .navigationTitle("Settings")
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar {
                            ToolbarItem(placement: .confirmationAction) {
                                Button("Done") { showSettings = false }
                            }
                        }
                    }
                }
            }
        }
    }
}

private struct GameCard: View {
    @Environment(\.palette) private var palette
    let game: PuzzleGame

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: game.systemImage)
                .font(.system(size: 30, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 64, height: 64)
                .background(palette.accent.gradient, in: RoundedRectangle(cornerRadius: 16))
            VStack(alignment: .leading, spacing: 4) {
                Text(game.title).font(.title3.weight(.semibold))
                Text(game.subtitle).font(.subheadline).foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right").foregroundStyle(.tertiary)
        }
        .padding()
        .background(palette.card, in: RoundedRectangle(cornerRadius: 20))
    }
}
