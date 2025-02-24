import SwiftUI
import AVFoundation

struct PeriodicTableView: View {
    @State private var selectedElementalGroup: eElementalGroup = eElementalGroup.None
    @Environment(\.colorScheme) var colorScheme
    @StateObject var speechRecognizer = SpeechRecognizer()
    @State private var isRecording = false
    @State private var selectedElementNumber: Int? = nil
    @State private var navigate = false

    let screenWidth = UIScreen.main.bounds.width

    var body: some View {
        let tileSize = UIScreen.main.bounds.width / tileSizeFactor
        let spacing = tileSize * 0.15
        
        NavigationView {
            VStack {
                // Scrollable Grid
                ScrollView([.horizontal, .vertical]) {
                    LazyVStack(spacing: spacing) {
                        LazyHStack(spacing: spacing) {
                            // Group
                            ForEach(0..<periodicTableLayout.first!.count + 1, id: \.self) { idx in
                                if idx == 0 {
                                    Text("")
                                        .frame(width: tileSize * 0.5, height: tileSize * 0.5)
                                } else {
                                    Text("\(idx)")
                                        .frame(width: tileSize, height: tileSize * 0.5)
                                }
                            }
                        }
                        ForEach(0..<periodicTableLayout.count, id: \.self) { rowIndex in
                            let row = periodicTableLayout[rowIndex]
                            LazyHStack(spacing: spacing) {
                                
                                // Period
                                Text("\(rowIndex > 6 ? rowIndex - 1 : rowIndex + 1)")
                                    .frame(width: tileSize * 0.5, height: tileSize)
                                
                                ForEach(Array(row.enumerated()), id: \ .offset) { _, elementNumber in
                                    let elementIndex = elementNumber - 1
                                    if elementIndex > -1 {
                                        NavigationLink(destination: DetailView(initialElementNumber: elementNumber)) {
                                            TileView(element: elements[elementIndex])
                                        }
                                    }
                                    else {
                                        // Dummy tile
                                        RoundedRectangle(cornerRadius: tileSize * 0.125)
                                            .fill(Color.white.opacity(0))
                                            .frame(width: tileSize, height: tileSize)
                                    }
                                }
                            }
                        }
                    } // LazyVStack
                } // ScrollView
                
                Button(action: {
                    if (isRecording) {
                        // Stop recording
                        AudioServicesPlaySystemSound(1114) // end_record.caf
                        speechRecognizer.stopTranscribing()
                        executeCommand(transcript: speechRecognizer.transcript)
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
                
                NavigationLink(destination: DetailView(initialElementNumber: selectedElementNumber ?? 1), isActive: $navigate) {
                    EmptyView()
                }
            } // VStack
            .navigationTitle("Periodic Table")
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
    
    private func executeCommand(transcript: String) {
        if transcript.isEmpty { return }
        print(transcript)
        let elementName = transcript.split(separator: " ").first!.lowercased()
        if elementName.isEmpty { return }
        let searchedElements = elements.filter { $0.name.lowercased().contains(elementName) || $0.symbol.lowercased().contains(elementName) }
        if searchedElements.isEmpty { return }
        self.selectedElementNumber = searchedElements.first!.number
        self.navigate = true
    }
}
