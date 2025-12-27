# シェリフキル
# アドオン検知方法
execute as @a[tag=Sheriff] at @a[tag=Sheriff] if entity @s[scores={Cooltime=..0}] run execute unless entity @s[hasitem={item=chocowerewolf:cleanerkill,location=slot.hotbar,slot=8}] unless entity @s[hasitem={item=chocowerewolf:cooltime,location=slot.hotbar,slot=8}] run execute if entity @p[tag=!CrewmateFaction,tag=!Sheriff,r=2,m=a] run tag @p[r=2,tag=!Sheriff,m=a] add SheriffKill
execute as @a[tag=Sheriff] at @a[tag=Sheriff] if entity @s[scores={Cooltime=..0}] run execute unless entity @s[hasitem={item=chocowerewolf:cleanerkill,location=slot.hotbar,slot=8}] unless entity @s[hasitem={item=chocowerewolf:cooltime,location=slot.hotbar,slot=8}] run execute if entity @p[tag=CrewmateFaction,tag=!Sheriff,r=2,m=a] run tellraw @a[tag=Dead] {"rawtext":[{"text":"§e"},{"selector":"@p[tag=!ImpostorFaction,tag=!Sheriff,r=2]"},{"text":"§fに§e"},{"selector":"@s"},{"text":"(シェリフ)§fが特攻したが、人外ではなかった..."}]}
execute as @a[tag=Sheriff] at @a[tag=Sheriff] if entity @s[scores={Cooltime=..0}] run execute unless entity @s[hasitem={item=chocowerewolf:cleanerkill,location=slot.hotbar,slot=8}] unless entity @s[hasitem={item=chocowerewolf:cooltime,location=slot.hotbar,slot=8}] run execute if entity @p[tag=CrewmateFaction,tag=!Sheriff,r=2,m=a] run tellraw @s {"rawtext":[{"text":"§e"},{"selector":"@p[tag=!ImpostorFaction,tag=!Sheriff,r=2]"},{"text":"§fは人外ではなかった..."}]}
execute as @a[tag=Sheriff] at @a[tag=Sheriff] if entity @s[scores={Cooltime=..0}] run execute unless entity @s[hasitem={item=chocowerewolf:cleanerkill,location=slot.hotbar,slot=8}] unless entity @s[hasitem={item=chocowerewolf:cooltime,location=slot.hotbar,slot=8}] run execute if entity @p[tag=CrewmateFaction,tag=!Sheriff,r=2,m=a] run damage @s 100 entity_attack entity @s

execute as @a[tag=Sheriff] at @a[tag=Sheriff] if entity @s[scores={Cooltime=..0}] run execute unless entity @s[hasitem={item=chocowerewolf:cleanerkill,location=slot.hotbar,slot=8}] unless entity @s[hasitem={item=chocowerewolf:cooltime,location=slot.hotbar,slot=8}] run execute if entity @p[tag=KillerClownV,tag=!Sheriff,r=2,m=a] run tellraw @a[tag=Dead] {"rawtext":[{"text":"§e"},{"selector":"@p[tag=KillerClownV,tag=!Sheriff,r=2]"},{"text":"§fに§e"},{"selector":"@s"},{"text":"(シェリフ)§fが特攻したが、殺人ピエロだった！"}]}
execute as @a[tag=Sheriff] at @a[tag=Sheriff] if entity @s[scores={Cooltime=..0}] run execute unless entity @s[hasitem={item=chocowerewolf:cleanerkill,location=slot.hotbar,slot=8}] unless entity @s[hasitem={item=chocowerewolf:cooltime,location=slot.hotbar,slot=8}] run execute if entity @p[tag=KillerClownV,tag=!Sheriff,r=2,m=a] run tellraw @s {"rawtext":[{"text":"§e"},{"selector":"@p[tag=KillerClownV,tag=!Sheriff,r=2]"},{"text":"§fは殺人ピエロだった！"}]}
execute as @a[tag=Sheriff] at @a[tag=Sheriff] if entity @s[scores={Cooltime=..0}] run execute unless entity @s[hasitem={item=chocowerewolf:cleanerkill,location=slot.hotbar,slot=8}] unless entity @s[hasitem={item=chocowerewolf:cooltime,location=slot.hotbar,slot=8}] run execute if entity @p[tag=KillerClownV,tag=!Sheriff,r=2,m=a] run damage @s 100 entity_attack entity @s

# particle
execute at @a[tag=Sheriff] as @a[tag=Sheriff] run execute if entity @s[scores={Cooltime=..0}] run execute unless entity @s[hasitem={item=chocowerewolf:cleanerkill,location=slot.hotbar,slot=8}] unless entity @s[hasitem={item=chocowerewolf:Cooltime,location=slot.hotbar,slot=8}] run playsound Crewmate.gunshot @s

# もしCleanerKillが存在している場合、Funciton Cleaner/KillParticleをCleanerタグが付いている一番近いプレイヤーに実行させる

execute if entity @a[tag=SheriffKill] run tellraw @a[tag=Dead] {"rawtext":[{"text":"§e"},{"selector":"@p[tag=SheriffKill]"},{"text":"は"},{"selector":"@p[tag=Sheriff]"},{"text":"(シェリフ)§fに倒された"}]}
execute at @p[tag=SheriffKill] as @p[tag=SheriffKill] run tellraw @s {"rawtext":[{"text":"§e"},{"selector":"@p[tag=Sheriff]"},{"text":"(シェリフ)§fに倒された"}]}

# damage
execute as @e[tag=SheriffKill] at @e[tag=SheriffKill] run damage @s 100 entity_attack entity @p[tag=SheriffKill,r=2]
# もしInpostorKillが存在している場合、CleanerHookから見てCleanerKillが付いているエンティティに,一番近くのインポスターから100ダメージ与えさせる

# クールタイム
execute if entity @e[tag=Setting,tag=CooltimeSeconds] as @a[tag=Sheriff] at @a[tag=Sheriff] if entity @a[tag=SheriffKill] run scoreboard players add @s Cooltime 401
execute if entity @e[tag=Setting,tag=CooltimeDay] as @a[tag=Sheriff] at @a[tag=Sheriff] if entity @a[tag=SheriffKill] run scoreboard players add @s Cooltime 2

# タグ削除
execute at @a[tag=SheriffKill] as @a[tag=SheriffKill] run tag @s remove SheriffKill