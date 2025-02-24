import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var favoritesVM: FavoritesViewModel
    
    var body: some View {
        NavigationStack {
            List(favoritesVM.favoriteElementNumbers, id: \ .self) { elementNumber in
                NavigationLink(destination: DetailView(initialElementNumber: elementNumber)) {
                    HStack {
                        TileView(element: elements[elementNumber - 1])
                        Text(elements[elementNumber - 1].name)
                            .font(.title3)
                        Spacer()
                        Image(systemName: favoritesVM.isFavorite(elementNumber: elementNumber) ? "star.fill" : "star")
                            .foregroundColor(.yellow)
                            .onTapGesture {
                                favoritesVM.toggleFavorite(elementNumber: elementNumber)
                            }
                    }
                }
            }
            .navigationTitle("Favorites")
        }
    }
}

