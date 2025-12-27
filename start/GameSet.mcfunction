kill @e[type=chocowerewolf:player_grave]
# 墓kill

tp @a -2 65 -14
# ロビーに全員TP

# タグ削除
tag @e remove Meeting
tag @a remove Gaming
tag @a remove Dead
tag @a remove SelfDestroyerKill
tag @a remove TunaMove
tag @a remove Tagger
tag @a remove RunAway

#ゲームモード変更
gamemode adventure @a
gamemode creative @a[tag=developer]

# オフラインプレイヤー含め全員のscoreboard:Cooltimeをリセット
scoreboard players reset * Cooltime
scoreboard players reset * Cooltime2
scoreboard players reset * vote
scoreboard players reset * voteselect
scoreboard players reset * votekill

# 全員に役職内訳表示
execute as @a run function GameSystem/Result

# 役職リセット
execute as @a run function GameSystem/ResetJob

# Scoreboard全リセット
execute if entity @e[tag=Setting,tag=TurnDay] run scoreboard players reset @e[tag=Scores] StartCount
execute if entity @e[tag=Setting,tag=TurnDay] run scoreboard players reset @e[tag=Scores] DayTick
execute if entity @e[tag=Setting,tag=TurnDay] run scoreboard players reset @e[tag=Scores] NightTick
execute if entity @e[tag=Setting,tag=TurnDay] run scoreboard players reset @e[tag=Scores] Day

scoreboard players reset §b昼時間 Werewolf
scoreboard players reset §b夜時間 Werewolf
scoreboard players reset §b経過日数 Werewolf
scoreboard players reset §p会議時間 Werewolf
scoreboard players reset §b夜時間 Werewolf
scoreboard players reset @e DayTick
scoreboard players reset @e DayTime
scoreboard players reset @e Day
scoreboard players reset @e NightTick
scoreboard players reset @e NightTime
scoreboard players reset * CupidLoversCount

time set noon

scoreboard players add @e[tag=Ore] Cooltime 1200
scoreboard players add @e[tag=Wood] Cooltime 1200

execute as @a run function GameSystem/Winner

effect @a clear

clear @a minecraft:barrier

kill @e[type=minecraft:item]

replaceitem entity @a slot.hotbar 8 chocowerewolf:lobby 1 0 {"item_lock":{"mode":"lock_in_slot"}}
kill @e[type=arrow]

tag @a remove ItemSkill1
tag @a remove ItemSkill2

scoreboard players reset §b昼時間 Werewolf

clear @a

camera @a clear