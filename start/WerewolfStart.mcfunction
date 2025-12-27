function GameSystem/GameSet
# 一応もう一回リセット

# tp処理
# 固定
execute if entity @e[tag=Setting,tag=MapCampSite,tag=SpawnFixation] run tp @a 37 65 3
execute if entity @e[tag=Setting,tag=MapTown,tag=SpawnFixation] run tp @a 61 64 -74
execute if entity @e[tag=Setting,tag=MapAmusement] run spreadplayers 26 -159 1 2 @a 64 
# ランダムスポーン
execute if entity @e[tag=Setting,tag=MapTown,tag=SpawnRandom] run spreadplayers 61 -68 5 35 @a 64
execute if entity @e[tag=Setting,tag=MapCampSite,tag=SpawnRandom] run spreadplayers 51 -1 5 25 @a 65

tag @a add Gaming
# ゲーム中タグ
execute as @a run function GameSystem/NoInventory
# インベントリ使用不可化
execute as @a run function GameSystem/ResetJob
function GameSystem/JobSelect
# 役職抽選
function GameSystem/JobAnnounce
# 役職表示
function GameSystem/PlayerNumber/PlayerNumber
# プレイヤー番号配布
schedule delay add GameSystem/Grave/GraveStart 1 append

# エフェクト
effect @a weakness 5 255 true

gamemode a @a
# ゲームモード変更

give @a[tag=GeneralStore] chocowerewolf:generalstore 1
# 雑貨商トークン配布
execute if entity @e[tag=Scores,tag=!MapAmusement] run give @a chocowerewolf:werewolf_pickaxe 1 0{"can_destroy":{"blocks":["chocowerewolf:ore"]},"item_lock":{"mode":"lock_in_inventory"},"item_lock":{"mode":"lock_in_slot"},"keep_on_death":{}}
execute if entity @e[tag=Scores,tag=!MapAmusement] run give @a chocowerewolf:werewolf_axe 1 0{"can_destroy":{"blocks":["chocowerewolf:wood"]},"item_lock":{"mode":"lock_in_inventory"},"item_lock":{"mode":"lock_in_slot"},"keep_on_death":{}}
# 採掘用ツール配布

# クールタイム
scoreboard players reset @a Cooltime
# リセット

# クールタイム付与
execute if entity @e[tag=Setting,tag=CooltimeSeconds] run scoreboard players add @a Cooltime 400
# 20秒付与
function GameSystem/Cooltime/CooltimeStart
# 日数付与

# HP、空腹度全回復
effect @a instant_health 1 255 true
effect @a saturation 1 255 true

# 視点固定
camera @a clear
camera @a set minecraft:first_person

scoreboard players add §b昼時間 Werewolf 120
scoreboard players set @a SneakCheck 5

# 自滅屋のみクールタイム削除
execute if entity @e[tag=Setting,tag=CooltimeDay] as @a[tag=SelfDestroyer] run scoreboard players add @s Cooltime -1

execute if entity @e[tag=MapAmusement] run clear @a chocowerewolf:werewolf_axe
execute if entity @e[tag=MapAmusement] run clear @a chocowerewolf:werewolf_pickaxe