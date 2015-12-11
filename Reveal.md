#Integrating Reveal: Load Reveal Without Changing Your Xcode Project
http://support.revealapp.com/kb/getting-started/integrating-reveal-load-reveal-without-changing-your-xcode-project

* Open your iOS or tvOS project in `Xcode`, and select `View` → `Navigators` → `Show Breakpoint Navigator`.
* In the bottom left of the pane, click the + button and select `Add Symbolic Breakpoint`.
* Enter `UIApplicationMain` into the `Symbol` field.
* Click the `Add Action` button, and ensure that `Action` is set to `Debugger Command`.
* Copy and paste the following text into the field below:

For iOS targets:
```
expr (Class)NSClassFromString(@"IBARevealLoader") == nil ? (void *)dlopen("/Applications/Reveal.app/Contents/SharedSupport/iOS-Libraries/libReveal.dylib", 0x2) : ((void*)0)
```

For tvOS targets:
```
expr (Class)NSClassFromString(@"IBARevealLoader") == nil ? (void *)dlopen("/Applications/Reveal.app/Contents/SharedSupport/tvOS-Libraries/libReveal-tvOS.dylib", 0x2) : ((void*)0)
```

* Check `Automatically continue after evaluating actions`.
* Right click the newly created breakpoint and select `Move Breakpoint To` → `User`.

> You can enable and disable the breakpoint as you would any other. User breakpoints are available across all Xcode projects.