//
//  UIApplication.swift
//  Crypto -SwiftUI
//
//  Created by Macmini-54 on 21/07/25.
//

import Foundation
import SwiftUI

extension UIApplication {
    
    func endEditing() {
        sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
