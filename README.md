# moves_ios

## Building

- Open `Moves.xcworkspace` (not the `.xcodeproj`), scheme `Moves`.
- `Pods/` is committed. Run `pod install` only after changing the `Podfile`; its
  `post_install` re-applies two small Xcode 26 fixes to ZFPlayer and SteviaLayout.
- Build settings per configuration live in `Config/` (`Debug.xcconfig`, `Release.xcconfig`,
  shared values in `Shared.xcconfig`). The API host is `MOVES_API_HOST`; read config in
  code through `AppConfig.current` (`Moves/API/AppConfig.swift`), never hardcode hosts or keys.
- Keys are not committed: `cp Config/Secrets.example.xcconfig Config/Secrets.xcconfig` and fill
  in `MOVES_API_KEY` and `GOOGLE_MAPS_API_KEY` (values from the private env.conf repo).
  Without it the app builds but API calls and Maps will be rejected.

```bash
xcodebuild test -workspace Moves.xcworkspace -scheme Moves \
  -destination 'platform=iOS Simulator,name=iPhone 17' CODE_SIGNING_ALLOWED=NO
```

CI: `.github/workflows/ios-ci.yml` runs the same build + unit tests on every pull request.
