tag @e[tag=Scores] add Meeting
tag @a remove voted
spreadplayers 95 7 1 3 @a 64
scoreboard players set §p会議時間 Werewolf 120
scoreboard players set @e[tag=Scores] MeetingTick 0
scoreboard players set @e[tag=Scores] MeetingTime 0
scoreboard players set @e[tag=Scores] votekill 0
scoreboard players set @a voteselect 0
scoreboard players set @e[tag=VoteSkip] vote 0
scoreboard players set @a vote 0

schedule delay add GameSystem/Meeting/playsound 1 append