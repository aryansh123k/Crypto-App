//
//  CoinImageView.swift
//  Crypto -SwiftUI
//
//  Created by Macmini-54 on 03/07/25.
//

import SwiftUI

struct CoinImageView: View {
    
    @StateObject private var vm: CoinImageViewModel
    
    init(coin: CoinModel) {
        _vm = StateObject(wrappedValue: .init(coin: coin))
    }
    
    var body: some View {
        ZStack {
            if let image = vm.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
            } else if vm.isLoading {
                ProgressView()
            } else {
                Image(systemName: "questionmark")
                    .foregroundStyle(Color.theme.secondandaryTextColor)
            }
        }
    }
}

#Preview() {
    CoinImageView(coin: DeveloperPreview.instance.coin)
        .padding()
}
