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
1. Yank content with `y`
2. Press `:` and <C-f> will enter vim command mode
3. Edit command in vim mode press Return

## Show Current Map List
```
:map
:imap
:vmap
```