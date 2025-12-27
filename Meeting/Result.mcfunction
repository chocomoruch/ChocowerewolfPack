

execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=8},tag=VoteSkip] run tag @e[tag=Scores] add VoteSkipped
execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=8},tag=VoteSkip] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] as @a[scores={vote=8}] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] run execute as @e[tag=votekill] run scoreboard players add @e[tag=Scores] votekill 1

execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=7},tag=VoteSkip] run tag @e[tag=Scores] add VoteSkipped
execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=7},tag=VoteSkip] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] as @a[scores={vote=7}] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] run execute as @e[tag=votekill] run scoreboard players add @e[tag=Scores] votekill 1

execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=6},tag=VoteSkip] run tag @e[tag=Scores] add VoteSkipped
execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=6},tag=VoteSkip] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] as @a[scores={vote=6}] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] run execute as @e[tag=votekill] run scoreboard players add @e[tag=Scores] votekill 1

execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=5},tag=VoteSkip] run tag @e[tag=Scores] add VoteSkipped
execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=5},tag=VoteSkip] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] as @a[scores={vote=5}] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] run execute as @e[tag=votekill] run scoreboard players add @e[tag=Scores] votekill 1

execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=4},tag=VoteSkip] run tag @e[tag=Scores] add VoteSkipped
execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=4},tag=VoteSkip] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] as @a[scores={vote=4}] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] run execute as @e[tag=votekill] run scoreboard players add @e[tag=Scores] votekill 1

execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=3},tag=VoteSkip] run tag @e[tag=Scores] add VoteSkipped
execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=3},tag=VoteSkip] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] as @a[scores={vote=3}] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] run execute as @e[tag=votekill] run scoreboard players add @e[tag=Scores] votekill 1

execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=2},tag=VoteSkip] run tag @e[tag=Scores] add VoteSkipped
execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=2},tag=VoteSkip] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] as @a[scores={vote=2}] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] run execute as @e[tag=votekill] run scoreboard players add @e[tag=Scores] votekill 1

execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=1},tag=VoteSkip] run tag @e[tag=Scores] add VoteSkipped
execute if entity @e[tag=Scores,scores={votekill=0}] as @e[scores={vote=1},tag=VoteSkip] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] as @a[scores={vote=1}] run tag @s add votekill
execute if entity @e[tag=Scores,scores={votekill=0}] run execute as @e[tag=votekill] run scoreboard players add @e[tag=Scores] votekill 1


execute if entity @a[tag=Number1,tag=!Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number1]"},{"text":":"},{"score":{"name":"@a[tag=Number1]","objective":"vote"}},{"text":"票\n"}]}
execute if entity @a[tag=Number1,tag=Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number1]"},{"text":":§c死亡"}]}
execute if entity @a[tag=Number2,tag=!Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number2]"},{"text":":"},{"score":{"name":"@a[tag=Number2]","objective":"vote"}},{"text":"票\n"}]}
execute if entity @a[tag=Number2,tag=Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number2]"},{"text":":§c死亡"}]}
execute if entity @a[tag=Number3,tag=!Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number3]"},{"text":":"},{"score":{"name":"@a[tag=Number3]","objective":"vote"}},{"text":"票\n"}]}
execute if entity @a[tag=Number3,tag=Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number3]"},{"text":":§c死亡"}]}
execute if entity @a[tag=Number4,tag=!Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number4]"},{"text":":"},{"score":{"name":"@a[tag=Number4]","objective":"vote"}},{"text":"票\n"}]}
execute if entity @a[tag=Number4,tag=Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number4]"},{"text":":§c死亡"}]}
execute if entity @a[tag=Number5,tag=!Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number5]"},{"text":":"},{"score":{"name":"@a[tag=Number5]","objective":"vote"}},{"text":"票\n"}]}
execute if entity @a[tag=Number5,tag=Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number5]"},{"text":":§c死亡"}]}
execute if entity @a[tag=Number6,tag=!Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number6]"},{"text":":"},{"score":{"name":"@a[tag=Number6]","objective":"vote"}},{"text":"票\n"}]}
execute if entity @a[tag=Number6,tag=Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number6]"},{"text":":§c死亡"}]}
execute if entity @a[tag=Number7,tag=!Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number7]"},{"text":":"},{"score":{"name":"@a[tag=Number7]","objective":"vote"}},{"text":"票\n"}]}
execute if entity @a[tag=Number7,tag=Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number7]"},{"text":":§c死亡"}]}
execute if entity @a[tag=Number8,tag=!Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number8]"},{"text":":"},{"score":{"name":"@a[tag=Number8]","objective":"vote"}},{"text":"票\n"}]}
execute if entity @a[tag=Number8,tag=Dead] run tellraw @a {"rawtext":[{"selector":"@a[tag=Number8]"},{"text":":§c死亡"}]}
tellraw @a {"rawtext":[{"text":"投票スキップ:"},{"score":{"name":"@e[tag=VoteSkip]","objective":"vote"}},{"text":"票\n"}]}
execute as @e[tag=Scores,scores={votekill=2..}] run tellraw @a {"rawtext":[{"text":"同数投票のため、誰も追放されませんでした。"}]}
execute as @e[tag=Scores,scores={votekill=2..}] run tag @a remove votekill
execute as @e[tag=Scores,tag=VoteSkipped,scores={votekill=1}] run tellraw @a {"rawtext":[{"text":"投票スキップのため、誰も追放されませんでした。"}]}
execute as @e[tag=Scores,tag=!VoteSkipped,scores={votekill=1}] run tellraw @a {"rawtext":[{"selector":"@a[tag=votekill]"},{"text":"が追放されました。"}]}

scoreboard players reset @e[tag=Scores] votekill
scoreboard players reset @a vote
scoreboard players reset @e[tag=Scores] vote
scoreboard players reset @a voteselect
scoreboard players reset §p会議時間 Werewolf
scoreboard players set @e[tag=Scores] voted 0
scoreboard players reset §p投票済み Werewolf
scoreboard players reset @e[tag=Scores] votekill
kill @a[tag=votekill]
tag @e[tag=Scores] remove Meeting
tag @a remove voted
# @aだから防具立てはキルされない

tag @e remove votekill
tag @e remove VoteSkipped

execute if entity @e[tag=Setting,tag=MapCampSite,tag=SpawnFixation] run tp @a 37 65 3
execute if entity @e[tag=Setting,tag=MapTown,tag=SpawnFixation] run tp @a 61 64 -74
execute if entity @e[tag=Setting,tag=MapAmusement] run spreadplayers 26 -159 1 2 @a 64
execute if entity @e[tag=Setting,tag=MapTown,tag=SpawnRandom] run spreadplayers 61 -68 5 35 @a 64
execute if entity @e[tag=Setting,tag=MapCampSite,tag=SpawnRandom] run spreadplayers 51 -1 5 25 @a 65