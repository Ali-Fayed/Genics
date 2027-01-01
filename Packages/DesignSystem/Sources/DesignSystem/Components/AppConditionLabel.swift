//
//  AppConditionLabel.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

#if canImport(UIKit)
import UIKit

/// Centred message shown when a list is empty or before a search starts.
public final class AppConditionLabel: UILabel {
    /// Creates a styled, hidden condition label.
    public init() {
        super.init(frame: .zero)
        configure()
    }

    /// Creates a styled condition label from a storyboard or XIB.
    public override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    /// Creates a styled condition label when decoded.
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        configure()
    }

    /// Places the label centred inside the given container.
    public func placeCentered(in container: UIView) {
        let width = container.bounds.width / 2
        let height = AppDimensions.conditionLabelHeight
        frame = CGRect(
            x: (container.bounds.width - width) / 2,
            y: (container.bounds.height - height) / 2,
            width: width,
            height: height
        )
    }

    private func configure() {
        textAlignment = .center
        font = AppFonts.conditionMessage
        textColor = AppColors.uiColor(.textPrimary)
        isHidden = true
    }
}
#endif
