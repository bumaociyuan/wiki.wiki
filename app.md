
## Deco
```
# hold key and repeat
$ defaults write com.decosoftware.deco ApplePressAndHoldEnabled -bool false
```

## karabiner 

https://github.com/tekezo/Karabiner 

* recordit http://recordit.co/


## Paw

### Make own plugin
[Create a code generator](https://luckymarmot.com/paw/doc/extensions/create-code-generator)

### Cookies with paw
[link](http://stackoverflow.com/questions/27580196/add-cookie-for-xdebug-in-paw)

## iTunes

[iTunes crash every time](https://discussions.apple.com/thread/7456437?tstart=0)

## Charles

### 手机调试

1. [http://www.charlesproxy.com/getssl](http://www.charlesproxy.com/getssl) 手机打开安装证书
2. 设置wifi 代理到 mac的ip port是8888
3. 打开 Proxy->Proxy Setting->Enable transparent HTTP proxying

### HTTPS 调试

1. 解压cer.zip 安装charles-proxy-ssl-proxying-certificate.crt 到电脑，安装ca.pem 到电脑
2. 打开Charles 选择Proxy->macOS Proxy 开启电脑调试，Proxy->SSL Proxying Setting...->SSL Proxying->Add 添加Host 和Port(Host可以填* Port填443)

### Chrome 调试

[Proxy SwitchyOmega](https://chrome.google.com/webstore/detail/proxy-switchyomega/padekgcemlokbadohgkifijomclgjgif/related?utm_source=chrome-ntp-icon)

### Breakpoint

1. 选中需要断点的请求，点击Enable Breakpoints
2. 断点停止时修改请求
3. 点击excute两次，完成修改:)
