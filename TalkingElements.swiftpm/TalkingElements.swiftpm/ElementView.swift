import SwiftUI
import AVFoundation

struct TileView: View {
    let element: Element
    
    var body: some View {
        let tileSize = UIScreen.main.bounds.width / tileSizeFactor
        let group = elementalGroups[element.group]
        let color = group?.color ?? Color.black
        RoundedRectangle(cornerRadius: tileSize * 0.125)
            .fill(
                LinearGradient(gradient: Gradient(colors: [color.opacity(0.6), color.opacity(1.0)]), startPoint: .topLeading, endPoint: .bottomTrailing)
            )
            .frame(width: tileSize, height: tileSize)
            .overlay(
                VStack {
                    Text("\(element.number)")
                        .font(.system(size: tileSize * 0.2))
                        .foregroundColor(.white)
                    Text(element.symbol)
                        .font(.system(size: tileSize * 0.3))
                        .bold()
                        .foregroundColor(.white)
                    Text(element.name)
                        .font(.system(size: tileSize * 0.13))
                        .foregroundColor(.white)
                }
            )
    }
}

struct DetailView: View {
    @EnvironmentObject var favoritesVM: FavoritesViewModel
    
    @State private var currentElementIndex: Int
    @State private var dragOffset: CGFloat = 0

    let speechSynthesizer = AVSpeechSynthesizer()

    init(initialElementNumber: Int) {
        // Convert to zero-based index
        _currentElementIndex = State(initialValue: initialElementNumber - 1)
    }
    
    var body: some View {
        let element = elements[currentElementIndex]
        ZStack(alignment: .topTrailing) {
            VStack() {
                Text(element.symbol)
                    .font(.system(size: UIScreen.main.bounds.width * 0.2))
                    .fontWeight(.bold)
                    .foregroundColor(elementalGroups[element.group]!.color)
                        .onTapGesture {
                            speakElement(element: element)
                        }
                Text(element.name)
                    .font(.title)
                    .fontWeight(.bold)
                Text(elementalGroups[element.group]!.name)
                    .font(.body)
                Text("Atomic Number: \(element.number)")
                    .font(.headline)
                // Atomic model
                AtomicModelView(element: element)
                    .padding()
                // Description
                Text(element.desc)
                    .font(.body)
            }
            .frame(width: UIScreen.main.bounds.width * 0.8, height: UIScreen.main.bounds.height * 0.8)
            
            Image(systemName: favoritesVM.isFavorite(elementNumber: element.number) ? "star.fill" : "star")
                .font(.largeTitle)
                .foregroundColor(.yellow)
                .onTapGesture {
                    favoritesVM.toggleFavorite(elementNumber: element.number)
                }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(UIColor.systemBackground))
        .offset(x: dragOffset)
        .gesture(
            DragGesture()
                .onChanged { value in
                    dragOffset = value.translation.width // Move with finger
                }
                .onEnded { value in
                    let swipeThreshold: CGFloat = 100
                    if value.translation.width < -swipeThreshold {
                        goToNextElement()
                    } else if value.translation.width > swipeThreshold {
                        goToPreviousElement()
                    } else {
                        withAnimation(.spring()) {
                            dragOffset = 0 // Reset if not far enough
                        }
                    }
                }
        )
        .onAppear() {
            speakElement(element: element)
        }
    }
    
    func goToNextElement() {
        // Adjust index
        if currentElementIndex < elements.count - 1 {
            currentElementIndex += 1
        } else {
            currentElementIndex = 0
        }
        
        withAnimation(.spring()) {
            dragOffset = -500 // Continue left
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            dragOffset = 500 // Move off-screen right instantly
            withAnimation(.spring()) {
                dragOffset = 0 // Slide in from right
            }
        }
    }

    func goToPreviousElement() {
        // Adjust index
        if currentElementIndex > 0 {
            currentElementIndex -= 1
        } else {
            currentElementIndex = elements.count - 1
        }
        
        withAnimation(.spring()) {
            dragOffset = 500 // Continue right
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            dragOffset = -500 // Move off-screen left instantly
            withAnimation(.spring()) {
                dragOffset = 0 // Slide in from left
            }
        }
    }
    
    func speakElement(element: Element) {
        let message = "\(element.name), atomic number: \(element.number), symbol: \(element.symbol.uppercased()), \(element.desc)"
        
        let utterance = AVSpeechUtterance(string: message)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        speechSynthesizer.speak(utterance)
    }
}

struct AtomicModelView: View {
    let element: Element
    
    var body: some View {
        ZStack {
            // Protons + Neutrons
            Circle()
                .frame(width: 40, height: 40)
                .foregroundColor(.gray)
            Text(String(element.protons) + "/" + String(element.neutrons))
                .foregroundColor(.white)
                .font(.caption2)

            // Electron orbit
            ForEach(0..<element.electronConfig.count, id: \..self) { shell in
                Circle()
                    .stroke(Color.gray, lineWidth: 2)
                    .frame(width: CGFloat(100 + shell * 40), height: CGFloat(100 + shell * 40))
            }
            // Electrons
            ForEach(0..<element.electronConfig.count, id: \..self) { shell in
                let numElectrons = element.electronConfig[shell]
                ForEach(0..<numElectrons, id: \..self) { index in
                    Circle()
                        .fill(Color.blue)
                        .frame(width: 10, height: 10)
                        .offset(x: CGFloat(50 + shell * 20) * cos(CGFloat(index) * 2 * .pi / CGFloat(numElectrons)),
                                y: CGFloat(50 + shell * 20) * sin(CGFloat(index) * 2 * .pi / CGFloat(numElectrons)))
                }
            }
        }
    }
}


