# storyly-placement-react-native

React-native package for Storyly Placement

## Installation


```sh
npm install storyly-placement-react-native
```


## Usage


```js
import { StorylyPlacementReactNativeView } from "storyly-placement-react-native";

// ...

<StorylyPlacementReactNativeView color="tomato" />
```


### Logging

Storyly Placement logs are off by default. To opt in, set a log level once at app startup. The level applies to both the React Native wrapper and the native Storyly Placement SDK.

```js
import { StorylyLog } from "storyly-placement-react-native";

StorylyLog.setLogLevel("debug"); // "debug" | "warning" | "error" | "off"
```

## Contributing

- [Development workflow](CONTRIBUTING.md#development-workflow)
- [Sending a pull request](CONTRIBUTING.md#sending-a-pull-request)
- [Code of conduct](CODE_OF_CONDUCT.md)

## License

MIT

---

Made with [create-react-native-library](https://github.com/callstack/react-native-builder-bob)
