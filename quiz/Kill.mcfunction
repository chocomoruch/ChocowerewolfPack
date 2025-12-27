# 人狼キル
# itemtag
tag @p[r=2,tag=!ImpostorFaction,m=a] add ImpostorKill

# クールタイム
execute if entity @e[tag=Setting,tag=CooltimeSeconds] as @a[tag=Impostor] if entity @e[tag=ImpostorKill] run scoreboard players add @s Cooltime 401
execute if entity @e[tag=Setting,tag=CooltimeDay] as @a[tag=Impostor] if entity @e[tag=ImpostorKill] run scoreboard players add @s Cooltime 2

function GameSystem/DisableKill

# particle
execute as @e[tag=ImpostorKill] run execute at @p[tag=Impostor,r=1.9] as @p[tag=Impostor,r=1.9] run function Impostor/Impostor/KillSound
# もしImpostorKillが存在している場合、Funciton Impostor/KillParticleをImpostorタグが付いている一番近いプレイヤーに実行させる

execute if entity @e[tag=ImpostorKill] run tellraw @a[tag=Dead] {"rawtext":[{"text":"§c"},{"selector":"@p[tag=ImpostorKill]"},{"text":"は"},{"selector":"@p[tag=Impostor]"},{"text":"(人狼)§fに倒された"}]}
execute as @e[tag=ImpostorKill] run tellraw @s {"rawtext":[{"text":"§c"},{"selector":"@p[tag=Impostor]"},{"text":"(人狼)§fに倒された"}]}

# damage
execute as @e[tag=ImpostorKill] run damage @s 100 entity_attack entity @p[tag=Impostor,r=2]
# もしInpostorKillが存在している場合、ImpostorHookから見てImpostorKillが付いているエンティティに,一番近くのインポスターから100ダメージ与えさせる 

# タグ削除
execute as @e[tag=ImpostorKill] at @s run tag @s remove ImpostorKill