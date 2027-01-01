//
//  AppSectionHeader.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

#if canImport(UIKit)
import UIKit

/// Header of a table section, used on Home and Explore.
public final class AppSectionHeader: UIView {
    private let titleLabel = UILabel()

    /// The section title shown in the header.
    public var title: String? {
        get { titleLabel.text }
        set { titleLabel.text = newValue }
    }

    /// Creates a section header for the given width and title.
    public convenience init(width: CGFloat, title: String?) {
        self.init(frame: CGRect(x: 0, y: 0, width: width, height: AppDimensions.sectionHeaderHeight))
        self.title = title
    }

    /// Creates a section header from a frame.
    public override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    /// Creates a section header when decoded.
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        configure()
    }

    /// Lays out the title when the header's width changes.
    public override func layoutSubviews() {
        super.layoutSubviews()
        titleLabel.frame = CGRect(
            x: AppDimensions.spacingMedium,
            y: AppDimensions.sectionHeaderTitleTop,
            width: max(0, bounds.width - AppDimensions.spacingMedium),
            height: bounds.height - 10
        )
    }

    private func configure() {
        backgroundColor = .clear
        titleLabel.font = AppFonts.sectionHeader
        titleLabel.textColor = AppColors.uiColor(.textPrimary)
        titleLabel.autoresizingMask = [.flexibleWidth]
        addSubview(titleLabel)
    }
}
#endif
