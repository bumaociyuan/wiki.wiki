#Install
https://nodejs.org/en/

#Change sources
http://bumaociyuan.github.io/ruby/2014/06/17/ruby-change-source.html
```
$ gem sources --remove https://rubygems.org/
$ gem sources -a https://ruby.taobao.org/
$ gem sources -l
*** CURRENT SOURCES ***

https://ruby.taobao.org
# 请确保只有 ruby.taobao.org
$ gem install rails
```

~~#cnpm~~
~~http://npm.taobao.org/~~
```
~~$ npm install -g cnpm --registry=https://registry.npm.taobao.org~~
```
# 源管理
[nrm](https://github.com/Pana/nrm)

# Fixing npm permissions
https://docs.npmjs.com/getting-started/fixing-npm-permissions
```
$ _prefix=$(npm config get prefix)
$ sudo chown -R `whoami` $_prefix
```

# Debug
* [nodemon](https://github.com/remy/nodemon)
* [node-inspector](https://github.com/node-inspector/node-inspector)

# Interesting repo
* [js-beautify](https://github.com/beautify-web/js-beautify)
* [pm2](https://github.com/Unitech/pm2)
* [cnpm](http://npm.taobao.org/)
* [nrm](https://github.com/Pana/nrm)
* pageres
