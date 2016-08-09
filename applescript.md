## Find all elements of Application
```
set appname to "QQMusic" -------------------------- Set this to the App you want to look at

set winstuff to "defaultval"
set menustuff to "defaultval"

tell application appname
	activate
end tell

tell application "System Events"
	tell process appname
		set winstuff to entire contents of front window
		set menustuff to entire contents of menu bar 1
	end tell
end tell
return winstuff -- comment this out too to get just menustuff
```

## Get all menu item of Application

```
try
	tell application "System Events"
		get properties
		get every process
		tell process "Google Chrome"
			get every menu bar
			tell menu bar 1
				get every menu bar item
				get every menu of every menu bar item
				get every menu item of every menu of every menu bar item
				get every menu of every menu item of every menu of every menu bar item
				get every menu item of every menu of every menu item of every menu of every menu bar item
			end tell
		end tell
		display dialog "The 'Probe Menu Bar' script was executed, it uses UI element scripting to return a list of every menuitem
 of every menu for every application currently running, to see results run it within AppleScript Editor."
	end tell
on error errMsg
	display dialog "Error: " & errMsg
end try
```

## Keystroke two key with command down

```
	tell application "System Events"
		     keystroke "r." using command down
	end tell
```
