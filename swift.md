### Debug autolayout
[How to trap on UIViewAlertForUnsatisfiableConstraints?](http://stackoverflow.com/a/34855001/2480488)

### Diff `try`, `try?` and `try!`
* try
* try?
* try!

```
// try?
if let data = try? NSData(contentsOfURL: url, options: []) {
	let json = JSON(data: data)
	//TODO: do some thing
} else {
	showError()
}

// try! 
let items = try! NSFileManager.defaultManager().contentsOfDirectoryAtPath(path)
```

### Convert NSMutableArray to swift array

```
let swiftArray = JSONModel.arrayOfDictionariesFromModels(result_list) as NSArray as! [AISearchServiceModel]
```

### Convert swift dic to ns dic

```
let dic = ["key": "value"] as NSMutableDictionary
```


### Swift framework make a universal version

[gist](https://gist.github.com/bumaociyuan/171a05a0f0f20e8da4b52d6eab5a4408)

### swift swizzle function

```swift
extension UINavigationController {
    
    class func swizzlingMethod(clzz: AnyClass, oldSelector: Selector, newSelector: Selector) {
        let oldMethod = class_getInstanceMethod(clzz, oldSelector)
        let newMethod = class_getInstanceMethod(clzz, newSelector)
        method_exchangeImplementations(oldMethod, newMethod)
    }
    
	class func swizzleInit() {
		swizzlingMethod(UINavigationController.self, oldSelector: #selector(UINavigationController.init(rootViewController:)), newSelector: #selector(UINavigationController.init(hackRootViewController:)))
	}
	
	convenience init(hackRootViewController: UIViewController) {
        self.init(navigationBarClass: CustomizedNavigationBar.self, toolbarClass: nil)
        viewControllers = [hackRootViewController]
	}
	
	public override class func initialize() {
		struct Static {
			static var token: dispatch_once_t = 0
		}
		
		if self !== UINavigationController.self {
			return
		}
		
		dispatch_once(&Static.token) {
			swizzleInit()
		}
	}
}
```


### oc cannot find swift static func declaration

declared class in swift must inherit from `NSObject`

else in oc class cannot call funcs in that class

### loop enum value

```
enum CurrencySymbol: Int {
    case CNY 
    case USD 
    case JPY 
    case HKD 
    case EUR 
    case GBP
}

        var rawValue = 0
        repeat {
            let symbol = CurrencySymbol(rawValue: rawValue)
            rawValue++
        } while CurrencySymbol(rawValue: rawValue) != nil
```

### Masonry on mac os x

```
label.mas_makeConstraints({ (make) -> Void in
                make.leading.equalTo()(self.view)
                make.trailing.equalTo()(self.view)
            })
```

### guard keyword
http://www.jianshu.com/p/3a8e45af7fdd

### available检查

```
if #available(iOS 8, *) {
    // iOS 8或更高版本
    let queryItem = NSURLQueryItem()
    
} else {
    // iOS8之前的版本
    
}
```

### unowned and weak
http://stackoverflow.com/questions/24011575/what-is-the-difference-between-a-weak-reference-and-an-unowned-reference

> Use a weak reference whenever it is valid for that reference to become nil at some point during its lifetime. Conversely, use an unowned reference when you know that the reference will never be nil once it has been set during initialization.

简单来说

unowned 你确定它 不会为nil

weak    它 有可能为nil


### Binary operator '|' cannot be applied to two UIViewAutoresizing operands
http://stackoverflow.com/questions/30867325/binary-operator-cannot-be-applied-to-two-uiviewautoresizing-operands

```
//The OptionSetType has an updated syntax in Swift 2
view.autoresizingMask = [.FlexibleWidth, .FlexibleHeight]
```

### Swift access target action ,private func crash
http://stackoverflow.com/questions/26074181/private-action-methods-in-swift-crashes

### `didSet` not called in init func
http://stackoverflow.com/questions/25230780/is-it-possible-to-allow-didset-to-be-called-during-initialization-in-swift



### Calling Type Methods Within An Instance Method
```
var staticRet:String = self.dynamicType.staticMethod()
```

### Class function vc Static function

```
extension UIViewController {
    class func initFromNib() -> Self {
        let name = NSStringFromClass(self.dynamicType).componentsSeparatedByString(".").last!
        return self.init(nibName: name, bundle: nil)
    }
}
```
`static` and `class` both associate a method with a class, rather than an instance of a class. The difference is that subclasses can override `class` methods; they cannot override `static` methods.

### ViewControler init from Nib 

iOS 9 以下不支持 `ViewController()` 从Nib初始化VC，只能用`ViewController(nibName: "ViewController", bundle: nil)`初始化VC [可能是这个原因](http://stackoverflow.com/questions/25150992/all-iboutlets-become-nil-after-switching-to-xcode-6-beta-5)

### lazy initialization

```
lazy var personalizedGreeting: String = {
        [unowned self] in
        return "Hello, \(self.name)!"
        }()
```


### Swift Optional Protocol Methods
http://useyourloaf.com/blog/swift-optional-protocol-methods/
```
guard let shouldUpdate = delegate?.shouldUpdateTask?(self) 
      where shouldUpdate else {
  return
}

// do something
```

### Return instancetype in swift extension
http://stackoverflow.com/questions/31165535/using-self-in-class-extension-functions-in-swift
```
extension UIViewController {
	class func instantiateFromStoryboard(storyboardName: String, storyboardId: String) -> Self
	{
		return instantiateFromStoryboardHelper(storyboardName, storyboardId: storyboardId)
	}
	
	private class func instantiateFromStoryboardHelper<T>(storyboardName: String, storyboardId: String) -> T
	{
		let storyboard = UIStoryboard(name: storyboardName, bundle: nil)
		let controller = storyboard.instantiateViewControllerWithIdentifier(storyboardId) as! T
		return controller
	}
}
```
