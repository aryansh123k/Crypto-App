//
//  ContentView.swift
//  Crypto -SwiftUI
//
//  Created by Macmini-54 on 26/06/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
     ZStack{
         Color.theme.backgroundColor
             .ignoresSafeArea()
         
         VStack{
             Text("Accent Color")
                 .foregroundStyle(Color.theme.accentColor)
             
             Text("SecondaryText Color")
                 .foregroundStyle(Color.theme.secondandaryTextColor)
             
             Text("Red Color")
                 .foregroundStyle(Color.theme.redColor)
             
             Text("Green Color")
                 .foregroundStyle(Color.theme.greenColor)
         }
        }
    }
}

#Preview {
    ContentView()
}
