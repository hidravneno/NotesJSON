import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var showingNoteForm = false
    
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            VStack(alignment: .leading) {
                
                // Barra superior con botones
                HStack {
                    Button(action: {
                        print("Settings tapped")
                    }) {
                        Image(systemName: "gearshape")
                            .font(.title2)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 16) {
                        Button(action: {
                            print("Import tapped")
                        }) {
                            Image(systemName: "tray.and.arrow.down")
                                .font(.title2)
                        }
                        
                        Button(action: {
                            print("Export tapped")
                        }) {
                            Image(systemName: "tray.and.arrow.up")
                                .font(.title2)
                        }
                        
                        Button(action: {
                            showingNoteForm = true // abrir NoteDetailView
                        }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.title2)
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)
                
                // Título principal
                Text("Notes + JSON")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.horizontal)
                    .padding(.top, 4)
                
                Spacer()
                
                // Barra de búsqueda
                HStack {
                    Image(systemName: "magnifyingglass")
                    TextField("Search title or content", text: $searchText)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                .padding()
                .background(Color(.systemGray5).opacity(0.2))
                .cornerRadius(12)
                .padding(.horizontal)
                .padding(.bottom)
            }
            .background(Color.black.ignoresSafeArea())
            .foregroundColor(.white)
            // Aquí se agrega la presentación de NoteDetailView
            .sheet(isPresented: $showingNoteForm) {
                NoteDetailView()
                    .environment(\.managedObjectContext, viewContext)
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
