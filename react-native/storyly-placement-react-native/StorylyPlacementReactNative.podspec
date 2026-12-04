raise Pod::Informative, <<~MSG
  storyly-placement-react-native supports iOS only through Swift Package Manager (React Native >= 0.88, New Architecture).
  Move the app to SwiftPM:
    cd ios && npx react-native spm add --deintegrate
  To stay on CocoaPods, pin storyly-placement-react-native to 1.19.3, the last version with CocoaPods support.
MSG
