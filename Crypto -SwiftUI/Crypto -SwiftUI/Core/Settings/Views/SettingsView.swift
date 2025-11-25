//
//  SettingsView.swift
//  Crypto -SwiftUI
//
//  Created by Macmini-54 on 17/11/25.
//

import SwiftUI

struct SettingsView: View {
    
    @Environment(\.dismiss) var dismiss
    let defaultURl = URL(string: "https://www.google.com")!
    let youtubeURL = URL(string: "https://www.youtube.com")!
    let coingeckoURL = URL(string: "https://www.coingecko.com")!
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.theme.backgroundColor
                    .ignoresSafeArea()
                
                List {
                    settingsContentSection
                        .listRowBackground(Color.theme.backgroundColor.opacity(0.5))
                    coinGeckoSection
                        .listRowBackground(Color.theme.backgroundColor.opacity(0.5))
                    applicationsection
                        .listRowBackground(Color.theme.backgroundColor.opacity(0.5))
                }
                .font(.headline)
                .tint(Color.blue)
                .listStyle(GroupedListStyle())
                .navigationTitle("Settings")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        XMarkButton {
                            dismiss()
                        }
                    }
                }
            }
        }
    }
}

extension SettingsView {
    
    private var settingsContentSection: some View {
        Section {
            VStack(alignment: .leading) {
                Image("logo")
                    .resizable()
                    .frame(width: 100, height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                Text("This is a Swift ui app which uses MVVm, Combine and Coredata")
                    .font(.callout)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.theme.accentColor)
            }
            .padding(.vertical)
            
            Link("Subscribe on youtube", destination: youtubeURL)
            Link("See us on google", destination: defaultURl)
            
        } header: {
            Text("Swiftful Thinking")
        }
    }
    
    private var coinGeckoSection: some View {
        Section {
            VStack(alignment: .leading) {
                Image("coingecko")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                Text("This is a Swift ui app which uses MVVm, Combine and Coredata")
                    .font(.callout)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.theme.accentColor)
            }
            .padding(.vertical)
            
            Link("Subscribe on youtube", destination: youtubeURL)
            Link("See us on google", destination: defaultURl)
            
        } header: {
            Text("CoinGecko")
        }
    }
    
    private var applicationsection: some View {
        Section {
            Link("Terms of Service", destination: defaultURl)
            Link("Privacy Policy", destination: defaultURl)
            Link("Company Website", destination: defaultURl)
            Link("Learn More", destination: defaultURl)
        } header: {
            Text("Application")
        }

    }
}

#Preview {
    SettingsView()
}
