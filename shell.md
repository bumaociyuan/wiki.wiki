## ls sort by date
```shell
ls -tr
ls -trl
```
## Record terminal screencast
```shell
asciinema rec
```

**emmbed in html**

```
<script type="text/javascript" src="https://asciinema.org/a/7iui08u2d0db9ytdzuh0zd3ae.js" id="asciicast-7iui08u2d0db9ytdzuh0zd3ae" async></script>
```


## curl execute shellscript from internet 

```shell
curl -sL url-of-shell-script | sh
```
## Empty string detect

```
if [[ -z $1 ]]
then
echo 'no params'
fi
```

## Not empty

```
if [[ ! -z $1 ]]
then
echo 'no params'
fi
```
