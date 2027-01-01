//
//  SplashViewController.swift
//  Githubgenics
//
//  Created by Ali Fayed on 13/01/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit
import Lottie

class SplashViewController: CommonViews {

    let animationView = LottieAnimationView()
    static let animation = "loadingspinner"
    private var transitionTask: Task<Void, Never>?

    deinit {
        transitionTask?.cancel()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        startAnimation()
        handleAnimation()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.isNavigationBarHidden = true
    }

    private func startAnimation() {
        animationView.animation = LottieAnimation.named(SplashViewController.animation)
        animationView.frame = CGRect(x: 0, y: 0, width: 150, height: 150)
        animationView.center = view.center
        animationView.contentMode = .scaleAspectFit
        animationView.loopMode = .loop
        animationView.play()
        view.addSubview(animationView)
    }

    func handleAnimation() {
        transitionTask?.cancel()
        transitionTask = Task { @MainActor [weak self] in
            try? await Task.sleep(for: .seconds(2))
            guard !Task.isCancelled, let self else { return }
            if self.isLoggedIn {
                let tabBarView = TabBarViewController.instaintiate(on: .tabBarView)
                self.navigationController?.pushViewController(tabBarView, animated: true)
            } else {
                let loginView = LoginViewController.instaintiate(on: .loginView)
                self.navigationController?.pushViewController(loginView, animated: true)
            }
        }
    }
}
