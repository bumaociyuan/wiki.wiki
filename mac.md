## Txt Chinese

[如何让mac能够读取txt中文？](https://www.zhihu.com/question/20353626)

## ssh login mac remotely with icloud back to my mac


```
# script find remote domain
echo show Setup:/Network/BackToMyMac | scutil | sed -n 's/.* : *\(.*\).$/\1/p'

# ssh login 
ssh user@computername.domain
```
