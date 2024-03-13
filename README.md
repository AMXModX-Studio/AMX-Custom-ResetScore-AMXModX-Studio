# [AMX] Custom ResetScore **[AmxModX Studio](https://github.com/AMXModX-Studio)**
![](https://img.shields.io/badge/AmxModX-1.9-blue)
![](https://img.shields.io/badge/ReAPI-red)
![Logo](https://sun9-5.userapi.com/impf/La_mReF-841oH0rOhQzmOlPV0Yf-TVy6b34RbA/UPLS7VJqX-I.jpg?size=1920x768&quality=95&crop=0,0,1920,767&sign=ba2e47bab5ec069fb0f883bebeee90cd&type=cover_group)
+ **Developer**: [NightMira](https://github.com/NightMira)
+ **Cost**: 200
+ **Name**: ResetScore 
+ **Client**: [Mr Exclusive](https://vk.com/exclusive1stkz)

## Technical Task
***Description (Clent)*** 
> нужно, чтобы у игрока со счетом 0-1 счет обнулялся автоматически с соответствующим уведомлением об этом

> DHUD уведомлением об этом. Плюс когда люди пишут /rs в чат, чтобы сама надпись /rs в чате не появлялось, а у игрока было просто уведомление в чате "Ваш счет успешно обнулен"

> Я хочу, чтобы когда у игрока счёт 0-0, его убивают и его счёт становится 0-1, чтобы в этот момент у него обнулялся счёт автоматически и было DHUD (именно DHUD, ведь его убили и счёт стал 0-1) "Ваш счёт автоматически обнулен"
Там ещё в этом плагине есть звук, когда игрок пишет команду /rs, он пусть останется.

> О том, что счёт обнулен автоматически, достаточно только DHUD
Уведомление Ваш счёт успешно обнулен при вводе команды /rs достаточно только в чат

## ***Check List***
- [X] Load **referens**
- [X] Add `Kill` Event
- [X] Change clcmd `resetscore`
- [X] Add `reset` function
- [X] Add `DHUD`
- [X] Change `notification` in chat

## Change Log
+ **0.1 - Git Init**
+ **0.2 - Load Ref & Add Check List**
+ **0.3 - Add Kill Event**
+ **0.3.1 - fix Hook**
+ **0.4 - Change clcmd resetscore**
+ **0.4.1 - Update Check List**
+ **0.5 - Add DHUD**
+ **0.5.1 - Add Effects for DHUD**
+ **1.0 - Release**
