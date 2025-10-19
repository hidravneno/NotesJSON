//
//  ContentView.swift
//  NotesJSON
//
//  Created by francisco eduardo aramburo reyes on 14/10/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            VStack(alignment: .leading) {
                
                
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
                            print("Add note tapped")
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
                
                //  Barra inferior de búsqueda
                HStack {
                    Image(systemName: "magnifyingglass")
                    TextField("Search title or content", text: .constant(""))
                }
                .padding()
                .background(Color(.systemGray5).opacity(0.2))
                .cornerRadius(12)
                .padding(.horizontal)
                .padding(.bottom)
            }
            .background(Color.black.ignoresSafeArea())
            .foregroundColor(.white)
        }
    }
}

#Preview {
    ContentView()
}
