## Search and Replace
```
:%s/word-to-search/word-to-replace 
```
## Surround Words
```
one, two, three
one, two, three
one, two, three
...
```

* Select all lines with <S-V> and type in `:ys3W"⏎` or `:ys$"⏎`

## Range
* `help range`
* [http://vim.wikia.com/wiki/Ranges](http://vim.wikia.com/wiki/Ranges)

## Copy Content Using in Command Mode
1. Set `set clipboard=unnamed` in .vimrc

## Show Current Map List
```
:map
:imap
:vmap
```