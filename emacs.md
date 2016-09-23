# Easter Egg
1. Open the finder 
2. Open Applications 
3. Open Utilities 
4. Open Terminal 
5. type "emacs"; click enter 
6. Press ESC + X at the same time 
7. Type "tetris" 
8. Play Tetris! Use the arrow keys to move and rotate the blocks, and press the space to make the blocks fall. 

```
$ ls /usr/share/emacs/22.1/lisp/play
# shows game list
```

# Make iterm2 recognize M- option key
http://xor.lonnen.com/2013/01/04/emacs-on-osx.html

# Customize spacemacs
  
```
(defun dotspacemacs/user-config ()
  (define-key evil-normal-state-map (kbd ", w") 'save-buffer)
  (define-key evil-normal-state-map (kbd "TAB") 'evil-window-next)
  (define-key evil-insert-state-map (kbd "C-c") 'evil-escape)
  )
```