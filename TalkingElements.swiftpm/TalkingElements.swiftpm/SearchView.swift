import SwiftUI
import AVFoundation

struct SearchView: View {
    @State private var searchText = ""
    @EnvironmentObject var favoritesVM: FavoritesViewModel

    @Environment(\.colorScheme) var colorScheme
    @StateObject var speechRecognizer = SpeechRecognizer()
    @State private var isRecording = false

    let screenWidth = UIScreen.main.bounds.width

    var filteredElements: [Element] {
        if searchText.isEmpty {
            return elements
        } else {
            return elements.filter { $0.name.lowercased().contains(searchText.lowercased()) || $0.symbol.lowercased().contains(searchText.lowercased()) }
        }
    }
    
    var body: some View {
        NavigationStack {
            List(filteredElements) { element in
                NavigationLink(destination: DetailView(initialElementNumber: element.number)) {
                    HStack {
                        TileView(element: element)
                        Text(element.name)
                            .font(.title3)
                        Spacer()
                        Image(systemName: favoritesVM.isFavorite(elementNumber: element.number) ? "star.fill" : "star")
                            .foregroundColor(.yellow)
                            .onTapGesture {
                                favoritesVM.toggleFavorite(elementNumber: element.number)
                            }
                    }
                }
            }
            .searchable(text: $searchText, prompt: "Search Elements")
            .navigationTitle("Search Elements")
            
            Button(action: {
                if (isRecording) {
                    // Stop recording
                    AudioServicesPlaySystemSound(1114) // end_record.caf
                    speechRecognizer.stopTranscribing()
                    searchText = speechRecognizer.transcript
                    print(searchText)
                    
                } else {
                    // Start recording
                    AudioServicesPlaySystemSound(1113) // begin_record.caf
                    
                    speechRecognizer.resetTranscript()
                    speechRecognizer.startTranscribing()
                }
                isRecording.toggle()
            }) {
                ZStack {
                    let stokeColor = colorScheme == .dark ? Color.white : Color.gray
                    
                    Circle()
                        .stroke(stokeColor, lineWidth: screenWidth * 0.005)
                        .frame(width: screenWidth * 0.16, height: screenWidth * 0.16)
                    
                    RoundedRectangle(cornerRadius: isRecording ? screenWidth * 0.025 : screenWidth * 0.1)
                        .fill(Color.red)
                        .frame(width: isRecording ? screenWidth * 0.08 : screenWidth * 0.13, height: isRecording ? screenWidth * 0.08 : screenWidth * 0.13)
                        .animation(.easeInOut(duration: 0.2), value: isRecording)
                }
            }
            .padding()
        }
    }
}

