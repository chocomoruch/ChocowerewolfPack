function GameSystem/Meeting/tick
function Map/GetEmerald/GetEmerald
function Map/EmergencyButton
function GameSystem/StartCount
execute if entity @e[tag=Scores,tag=!Meeting] run function GameSystem/Day/Time
function GameSystem/Dead
function GameSystem/Grave/GraveTick
function GameSystem/CheckJob
function GameSystem/Shop/token
function GameSystem/VictoryCondition
function GameSystem/Cooltime/CooltimeCount
function Impostor/Items/visual_jammer_tick
function Map/WaterSlider
function GameSystem/Shop/invisibilityTick
function GameSystem/Cooltime/CooltimeItem
function SkillTick

execute as @a[m=a] at @s run ride @s start_riding @e[type=minecart,c=1,r=1]
execute as @a[m=a] at @s run ride @s start_riding @e[type=boat,c=1,r=1]

clear @a[tag=Gaming] bamboo_raft
clear @a[tag=Gaming] minecart
clear @a[tag=Gaming] leather
clear @a[tag=Gaming] redstone_torch
clear @a[tag=Gaming] armor_stand
clear @a[tag=Gaming] skeleton_skull

function TheThird/TheBlind/Blind
function TheThird/Tuna/Skill

clear @a[tag=!ImpostorFaction,tag=Gaming] chocowerewolf:blackout
clear @a[tag=!ImpostorFaction,tag=Gaming] chocowerewolf:visual_jammer
