# Install
[http://brew.sh/](http://brew.sh/)

```
ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
```

# Change mirror
[解决 brew 慢的问题](http://bumaociyuan.github.io/mac/2015/11/05/fixed-brew-slow-problem.html)

# 升级vim
http://stackoverflow.com/a/17103753/2480488

```
brew install vim --override-system-vim
brew upgrade vim
brew switch vim 7.4.1952
```

# upgrade git
```
brew install git --override-system-git
brew upgrade git
brew switch git 2.9.0
```

# clean old version
```
brew cleanup vim
```