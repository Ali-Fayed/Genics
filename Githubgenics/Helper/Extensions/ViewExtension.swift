//
//  ViewExtension.swift
//  Githubgenics
//
//  Created by Ali Fayed on 22/02/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit

extension UIView {

    public var width: CGFloat {
        return self.frame.size.width
    }

    public var height: CGFloat {
        return self.frame.size.height
    }

    public var topp: CGFloat {
        return self.frame.origin.y
    }

    public var bottom: CGFloat {
        return self.frame.size.height + self.frame.origin.y
    }

    public var left: CGFloat {
        return self.frame.origin.x
    }

    public var right: CGFloat {
        return self.frame.size.width + self.frame.origin.x
    }

}
