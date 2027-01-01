platform :ios, '17.0'

target 'Githubgenics' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for Githubgenics

  pod 'SkeletonView'
  pod 'Alamofire', '~> 5.2'
  pod 'Kingfisher', '~> 5.15.8'
  pod 'IQKeyboardManagerSwift'
  pod 'lottie-ios'
  pod 'SwiftyJSON', '~> 4.0'
  pod 'JGProgressHUD'
  pod 'SnapKit', '~> 5.0.0'
#  pod 'SwiftLint'
  pod 'RxSwift', '6.2.0'
  pod 'RxCocoa', '6.2.0'

  target 'GithubgenicsTests' do
    inherit! :search_paths
  end
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '17.0'
    end
  end
end
