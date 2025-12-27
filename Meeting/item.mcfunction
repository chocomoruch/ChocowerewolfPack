execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak] run titleraw @s[tag=!Sneak] actionbar {"rawtext":[{"text":" "}]}

execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=0}] run scoreboard players add @e[tag=VoteSkip] vote 1
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=0}] run tellraw @s {"rawtext":[{"text":"投票をスキップしました。"}]} 
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=0}] run tag @s add voted

execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=1}] run scoreboard players add @a[tag=Number1] vote 1
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=1}] run tellraw @s {"rawtext":[{"selector":"@a[tag=Number1]"},{"text":"(1)に投票しました。"}]} 
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=1}] run tag @s add voted
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=2}] run scoreboard players add @a[tag=Number2] vote 1
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=2}] run tellraw @s {"rawtext":[{"selector":"@a[tag=Number2]"},{"text":"(2)に投票しました。"}]}
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=2}] run tag @s add voted
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=3}] run scoreboard players add @a[tag=Number3] vote 1
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=3}] run tellraw @s {"rawtext":[{"selector":"@a[tag=Number3]"},{"text":"(3)に投票しました。"}]}
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=3}] run tag @s add voted
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=4}] run scoreboard players add @a[tag=Number4] vote 1
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=4}] run tellraw @s {"rawtext":[{"selector":"@a[tag=Number4]"},{"text":"(4)に投票しました。"}]}
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=4}] run tag @s add voted
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=5}] run scoreboard players add @a[tag=Number5] vote 1
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=5}] run tellraw @s {"rawtext":[{"selector":"@a[tag=Number5]"},{"text":"(5)に投票しました。"}]}
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=5}] run tag @s add voted
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=6}] run scoreboard players add @a[tag=Number6] vote 1
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=6}] run tellraw @s {"rawtext":[{"selector":"@a[tag=Number6]"},{"text":"(6)に投票しました。"}]}
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=6}] run tag @s add voted
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=7}] run scoreboard players add @a[tag=Number7] vote 1
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=7}] run tellraw @s {"rawtext":[{"selector":"@a[tag=Number7]"},{"text":"(7)に投票しました。"}]}
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=7}] run tag @s add voted
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=8}] run scoreboard players add @a[tag=Number8] vote 1
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=8}] run tellraw @s {"rawtext":[{"selector":"@a[tag=Number8]"},{"text":"(8)に投票しました。"}]}
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},tag=Sneak,scores={voteselect=8}] run tag @s add voted

tag @s[tag=!Sneak] add VoteSelect
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=0},tag=VoteSelect] run function GameSystem/Meeting/Select
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=1},tag=VoteSelect] if entity @a[tag=Number2,tag=!Dead] run function GameSystem/Meeting/Select
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=1},tag=VoteSelect] unless entity @a[tag=Number2] run scoreboard players set @s voteselect 0

execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=2},tag=VoteSelect] if entity @a[tag=Number3,tag=!Dead] run function GameSystem/Meeting/Select
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=2},tag=VoteSelect] unless entity @a[tag=Number3] run scoreboard players set @s voteselect 0

execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=3},tag=VoteSelect] if entity @a[tag=Number4,tag=!Dead] run function GameSystem/Meeting/Select
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=3},tag=VoteSelect] unless entity @a[tag=Number4] run scoreboard players set @s voteselect 0

execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=4},tag=VoteSelect] if entity @a[tag=Number5,tag=!Dead] run function GameSystem/Meeting/Select
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=4},tag=VoteSelect] unless entity @a[tag=Number5] run scoreboard players set @s voteselect 0

execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=5},tag=VoteSelect] if entity @a[tag=Number6,tag=!Dead] run function GameSystem/Meeting/Select
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=5},tag=VoteSelect] unless entity @a[tag=Number6] run scoreboard players set @s voteselect 0

execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=6},tag=VoteSelect] if entity @a[tag=Number7,tag=!Dead] run function GameSystem/Meeting/Select
execute as @s[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=6},tag=VoteSelect] unless entity @a[tag=Number7] run scoreboard players set @s voteselect 0
