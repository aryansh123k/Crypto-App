//
//  String.swift
//  Crypto -SwiftUI
//
//  Created by Macmini-54 on 17/11/25.
//

import Foundation

extension String {
    
    var removingHTMLOccurrences: String {
        return self.replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression, range: nil)
    }
}
