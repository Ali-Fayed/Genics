//
//  AppDimensions.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import CoreGraphics

/// Spacing and sizes used across the app, in points.
public enum AppDimensions {
    /// Small spacing between related elements.
    public static let spacingSmall: CGFloat = 8
    /// Standard leading and trailing inset.
    public static let spacingMedium: CGFloat = 15
    /// Large spacing between groups.
    public static let spacingLarge: CGFloat = 24
    /// Height of a table section header.
    public static let sectionHeaderHeight: CGFloat = 40
    /// Top inset of the title inside a section header.
    public static let sectionHeaderTitleTop: CGFloat = 5
    /// Height of a centred empty-state message.
    public static let conditionLabelHeight: CGFloat = 200
}
