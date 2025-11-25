//
//  HapticManager.swift
//  Crypto -SwiftUI
//
//  Created by Macmini-54 on 08/09/25.
//

import Foundation
import SwiftUI

class HapticManager {
    
    static private let generator = UINotificationFeedbackGenerator()
    
    static func notification(type: UINotificationFeedbackGenerator.FeedbackType) {
        generator.notificationOccurred(type)
    }
    
    
    
}
