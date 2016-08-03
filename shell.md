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
