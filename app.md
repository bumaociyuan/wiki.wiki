## Sublime
```
# 中文乱码
cd ~/Library/Application\ Support/Sublime\ Text\ 3/Packages
git clone git@github.com:seanliang/ConvertToUTF8.git
git clone -b osx git@github.com:seanliang/Codecs33.git
```
## Deco
```
# hold key and repeat
$ defaults write com.decosoftware.deco ApplePressAndHoldEnabled -bool false
```
## graph-easy

```
git clone git@github.com:bumaociyuan/Graph-Easy.git
cd Graph-Easy
perl Makefile.PL
# if 报错没有Install 模块
cpan Module::Install
make test # 有中文补丁，可能不能通过，无所谓
sudo make install
PATH=$PATH:/usr/local/Cellar/perl/5.24.1/bin/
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

* [官方文档](https://www.charlesproxy.com/documentation/configuration/browser-and-system-configuration/)

1. [http://www.charlesproxy.com/getssl](http://www.charlesproxy.com/getssl) 手机打开安装证书
2. 设置wifi 代理到 mac的ip port是8888
3. 打开 Proxy->Proxy Setting->Enable transparent HTTP proxying

### HTTPS 调试

1. [Charles ssl proxying](https://www.charlesproxy.com/documentation/additional/legacy-ssl-proxying/)
2. [pem](http://www.charlesproxy.com/getssl) 电脑打开安装证书
3. [cer](https://www.charlesproxy.com/assets/legacy-ssl/charles.crt)
3. 解压cer.zip 安装charles-proxy-ssl-proxying-certificate.crt 到电脑，安装ca.pem 到电脑
4. 打开Charles 选择Proxy->macOS Proxy 开启电脑调试，Proxy->SSL Proxying Setting...->SSL Proxying->Add 添加Host 和Port(Host可以填* Port填443)

### Chrome 调试

[Proxy SwitchyOmega](https://chrome.google.com/webstore/detail/proxy-switchyomega/padekgcemlokbadohgkifijomclgjgif/related?utm_source=chrome-ntp-icon)

### Breakpoint

1. 选中需要断点的请求，点击Enable Breakpoints
2. 断点停止时修改请求
3. 点击excute两次，完成修改:)


