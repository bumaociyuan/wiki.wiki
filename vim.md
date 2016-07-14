
```
<CR> " Return key or <Return> or <Enter>
<Space> 
<Del> " Delete key
<S-?> " Shift ? key, like <S-h> (or just H) is Capital H, <S-CR> is Shift Return
<C-?> " Control ? key, line <C-h> is Control h
<BS> " Backspace
<ESC> " Esc
<Tab>

<Up>		cursor-up			*cursor-up* *cursor_up*
<Down>		cursor-down			*cursor-down* *cursor_down*
<Left>		cursor-left			*cursor-left* *cursor_left*
<Right>		cursor-right			*cursor-right* *cursor_right*
<S-Up>		shift-cursor-up
<S-Down>	shift-cursor-down
<S-Left>	shift-cursor-left
<S-Right>	shift-cursor-right
<C-Left>	control-cursor-left
<C-Right>	control-cursor-right

```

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
