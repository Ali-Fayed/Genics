//
//  HapticsManger.swift
//  Githubgenics
//
//  Created by Ali Fayed on 12/02/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit

@MainActor
final class HapticsManger {
    static let shared = HapticsManger()
    private init () {
    }

    public func selectionVibrate() {
        let selectionHapticFeedbackGenerator = UISelectionFeedbackGenerator()
        selectionHapticFeedbackGenerator.prepare()
        selectionHapticFeedbackGenerator.selectionChanged()
    }

    public func selectionVibrate(for type: UIImpactFeedbackGenerator.FeedbackStyle) {
        let notifcationFeedbackGenrator = UIImpactFeedbackGenerator(style: .medium)
        notifcationFeedbackGenrator.impactOccurred()
        notifcationFeedbackGenrator.prepare()
    }
}
