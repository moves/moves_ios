 platform :ios, '14.0'

target 'Moves' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for
pod 'SDWebImage', '~> 5.0'
pod 'DPOTPView'
pod 'PhoneNumberKit', '~> 3.7'
pod 'Toast-Swift', '~> 5.1.1'
pod 'FirebaseFunctions'
pod 'FirebaseAuth'
pod 'FirebaseFirestore'
pod 'FirebaseStorage'
pod 'FirebaseDatabase'
pod 'FirebaseAnalytics'
pod 'GoogleSignIn'
pod 'FacebookCore'
pod 'FacebookLogin'
pod 'FacebookShare'
pod 'FirebaseMessaging'
pod 'SVProgressHUD'
pod 'SwiftVideoGenerator'
pod 'GSPlayer'
pod "NextLevel", "~> 0.16.3"
pod 'YPImagePicker'
pod 'GoogleMaps'
pod 'GooglePlaces'
pod 'QCropper'
pod 'GrowingTextView', '0.7.2'
pod 'GTProgressBar'
pod 'CoreAnimator'
pod 'SnapKit'
pod 'SkeletonView'
pod 'TextFieldFormatter'
pod 'BadgeControl'
pod 'MarqueeLabel'
pod 'EFInternetIndicator'
pod 'JXSegmentedView'
pod 'Alamofire'
pod 'MJRefresh'
pod 'DZNEmptyDataSet'
pod 'ZFPlayer'
pod 'KTVHTTPCache'
pod 'ZFPlayer/ControlView'
pod 'PryntTrimmerView'
pod 'ZoomingTransition'
pod 'SwiftyStoreKit'
pod 'AgoraRtcEngine_iOS'
pod 'Firebase'
pod 'lottie-ios'

  target 'MovesTests' do
    inherit! :search_paths
  end

end

# Xcode 16+/26 fixes for pods pinned in Podfile.lock. Pods/ is committed with these
# edits applied; this re-applies them whenever `pod install` regenerates the sources.
def patch_pod_source(path, from, to)
  return unless File.exist?(path)
  text = File.read(path)
  return unless text.include?(from)
  File.chmod(0644, path)
  File.write(path, text.sub(from, to))
end

post_install do |installer|
  # ZFPlayer 4.1.4: private header no longer importable from outside its module.
  patch_pod_source('Pods/ZFPlayer/ZFPlayer/Classes/Core/ZFReachabilityManager.m',
                   "#import <netinet6/in6.h>\n", '')
  # SteviaLayout 5.1.2: Swift 6 compiler resolves the unqualified call to the instance method.
  patch_pod_source('Pods/SteviaLayout/Sources/Stevia/Stevia+Center.swift',
                   '            alignCenter(self, with: spv)', '            Stevia.alignCenter(self, with: spv)')

  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '12.0'
      # OR
      config.build_settings.delete 'IPHONEOS_DEPLOYMENT_TARGET'
      if target.name == 'BoringSSL-GRPC'
        target.source_build_phase.files.each do |file|
          if file.settings && file.settings['COMPILER_FLAGS']
            flags = file.settings['COMPILER_FLAGS'].split
            flags.reject! { |flag| flag == '-GCC_WARN_INHIBIT_ALL_WARNINGS' }
            file.settings['COMPILER_FLAGS'] = flags.join(' ')
          end
        end
      end
    end
  end
end

# ZFPlayer 4.1.4's podspec excludes arm64 for the simulator (pod + app xcconfigs), but the app
# target builds arm64, so on Apple Silicon (incl. GitHub macos-latest) ZFPlayer links as
# x86_64 only and the app fails with undefined ZFPlayer symbols. ZFPlayer is plain ObjC
# source and builds for arm64 fine, so drop the exclusion after CocoaPods writes the xcconfigs.
post_integrate do |installer|
  Dir.glob(File.join(installer.sandbox.root, 'Target Support Files', '**', '*.xcconfig')).each do |path|
    text = File.read(path)
    fixed = text.gsub(/^EXCLUDED_ARCHS\[sdk=iphonesimulator\*\] = arm64\n/, '')
    File.write(path, fixed) unless fixed == text
  end
end
