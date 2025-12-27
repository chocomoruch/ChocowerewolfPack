execute if entity @e[tag=Scores,scores={MeetingTick=1}] run function GameSystem/Meeting/VotedCheck
execute as @a[tag=voted] run scoreboard players reset @e voted
execute as @a[tag=voted] run scoreboard players add @e[tag=Scores] voted 1
execute as @a[tag=voted] run scoreboard players reset §p投票済み Werewolf
execute as @a[tag=voted] run scoreboard players add §p投票済み Werewolf 1


execute if entity @e[tag=Scores,tag=Meeting] run scoreboard players add @e[tag=Scores] MeetingTick 1

# 秒数表示
execute if entity @e[tag=Scores,scores={MeetingTick=20..}] run scoreboard players add @e[tag=Scores] MeetingTime 1
execute if entity @e[tag=Scores,scores={MeetingTick=20..}] run scoreboard players add §p会議時間 Werewolf -1
execute if entity @e[tag=Scores,scores={MeetingTick=20..}] run scoreboard players reset @e[tag=Scores] MeetingTick

execute if entity @e[tag=Scores,scores={MeetingTime=119..}] run camera @a fade time 0.1 1.3 0.1 color 0 0 0
execute if entity @e[tag=Scores,scores={MeetingTime=119..}] run effect @a[tag=!Dead] slowness 1 255 true
execute if entity @e[tag=Scores,scores={MeetingTime=119..}] run tellraw @a {"rawtext":[{"text":"§a-=投票の結果=-"}]}
execute if entity @e[tag=Scores,scores={MeetingTime=121..}] run schedule delay add GameSystem/Meeting/Result 20
execute if entity @e[tag=Scores,scores={MeetingTime=121..}] run scoreboard players reset @e[tag=Scores] MeetingTime

execute if entity @e[tag=Meeting] as @a[tag=!Dead,tag=!voted] run replaceitem entity @s slot.hotbar 8 chocowerewolf:vote 1 0 {"item_lock":{"mode":"lock_in_slot"},"keep_on_death":{}}
execute if entity @e[tag=Meeting] as @a[tag=!Dead,tag=voted] run replaceitem entity @s slot.hotbar 8 chocowerewolf:voted 1 0 {"item_lock":{"mode":"lock_in_slot"},"keep_on_death":{}}



execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=0}] run titleraw @s[tag=!Sneak] actionbar {"rawtext":[{"text":"投票スキップを選択中"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=1}] run titleraw @s[tag=!Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number1]"},{"text":"(1)を選択中"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=2}] run titleraw @s[tag=!Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number2]"},{"text":"(2)を選択中"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=3}] run titleraw @s[tag=!Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number3]"},{"text":"(3)を選択中"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=4}] run titleraw @s[tag=!Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number4]"},{"text":"(4)を選択中"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=5}] run titleraw @s[tag=!Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number5]"},{"text":"(5)を選択中"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=6}] run titleraw @s[tag=!Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number6]"},{"text":"(6)を選択中"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=7}] run titleraw @s[tag=!Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number7]"},{"text":"(7)を選択中"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=8}] run titleraw @s[tag=!Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number8]"},{"text":"(8)を選択中"}]}

execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=0}] run titleraw @s[tag=Sneak] actionbar {"rawtext":[{"text":"投票をスキップする"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=1}] run titleraw @s[tag=Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number1]"},{"text":"(1)に投票する"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=2}] run titleraw @s[tag=Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number2]"},{"text":"(2)に投票する"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=3}] run titleraw @s[tag=Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number3]"},{"text":"(3)に投票する"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=4}] run titleraw @s[tag=Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number4]"},{"text":"(4)に投票する"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=5}] run titleraw @s[tag=Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number5]"},{"text":"(5)に投票する"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=6}] run titleraw @s[tag=Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number6]"},{"text":"(6)に投票する"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=7}] run titleraw @s[tag=Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number7]"},{"text":"(7)に投票する"}]}
execute as @a[hasitem={item=chocowerewolf:vote,location=slot.weapon.mainhand},scores={voteselect=8}] run titleraw @s[tag=Sneak] actionbar {"rawtext":[{"selector":"@a[tag=Number8]"},{"text":"(8)に投票する"}]}
