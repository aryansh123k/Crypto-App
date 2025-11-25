//
//  XMarkButton.swift
//  Crypto -SwiftUI
//
//  Created by Macmini-54 on 08/08/25.
//

import SwiftUI

struct XMarkButton: View {
    
    var onClose: () -> Void
    
    var body: some View {
        Button {
            onClose()
        } label: {
            Image(systemName: "xmark")
                .font(.headline)
        }
    }
}

#Preview {
    XMarkButton(onClose: {})
}
