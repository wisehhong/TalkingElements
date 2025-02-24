import SwiftUI
import AVFoundation

class FavoritesViewModel: ObservableObject {
    @Published var favoriteElementNumbers: [Int] = [] {
        didSet {
            saveFavorites()
        }
    }
    
    init() {
        loadFavorites()
    }
        
    func toggleFavorite(elementNumber: Int) {
        if let index = favoriteElementNumbers.firstIndex(of: elementNumber) {
            favoriteElementNumbers.remove(at: index)
        } else {
            favoriteElementNumbers.append(elementNumber)
        }
    }
    
    func isFavorite(elementNumber: Int) -> Bool {
        favoriteElementNumbers.contains(elementNumber)
    }
    
    private func saveFavorites() {
        UserDefaults.standard.set(favoriteElementNumbers, forKey: "favoriteElements")
    }
    
    private func loadFavorites() {
        favoriteElementNumbers = UserDefaults.standard.array(forKey: "favoriteElements") as? [Int] ?? []
    }
}

struct SplashScreen: View {
    @Environment(\.colorScheme) var colorScheme
    @State private var isActive = false

    let speechSynthesizer = AVSpeechSynthesizer()

    var body: some View {
        ZStack {
            if self.isActive {
                MainView()
            } else {
                colorScheme == .dark ? Color.white.edgesIgnoringSafeArea(.all) : Color.black.edgesIgnoringSafeArea(.all)
                Text("Talking Elements")
                    .font(.system(size: UIScreen.main.bounds.width * 0.15))
                    .fontWeight(.bold)
                    .foregroundColor(colorScheme == .dark ? .black :.white)
                    .onAppear {
                        let message = "Talking Elements! Search for an element with your voice!"
                        
                        let utterance = AVSpeechUtterance(string: message)
                        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
                        speechSynthesizer.speak(utterance)
                    }
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                withAnimation {
                    isActive = true
                }
            }
        }
    }
}

struct MainView: View {
    @StateObject var favoritesVM = FavoritesViewModel()
    
    var body: some View {
        TabView {
            PeriodicTableView()
                .tabItem {
                    Image(systemName: "square.grid.2x2")
                }
            SearchView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                }
            FavoritesView()
                .tabItem {
                    Image(systemName: "star.fill")
                }
        }
        .environmentObject(favoritesVM)
    }
}
