// Harley's Humongous Adventure
// #ID = 933


function stage() => byte(0x1C09)
function livesModifier() => byte(0x24B8)
function healthModifier() => byte(0x24BA)
function playerFinishedStage(stg = 0) => stage() == stg && playerHasFinishedStage()
function playerHasFinishedStage() => byte(0x001c3d) >= 0x01 && prev(byte(0x001c3d)) == 0x00
function userIsNotPlayingTheGame() => byte(0x003738) != 0x06
function cheatModeOff() => byte(0x1BD3) == 0
function userHasKilledAMonster() => byte(0x00abdc) > 0
function bubbleState() => byte(0x004a54)
function userHasReachedFlagInPlayroom1() => player_x() >= 0x2de6 && prev(player_x()) < 0x2de6
function beginningOfPlayroom() => player_x() <= 0x00de && stage() == 2

function player_x() => word(0x00ab1a)
function player_y() => word(0x00ab1c)

function beginningOfStage1() => stage() == 1 && player_x() < 0x0200
function beginningOfStage6() => stage() == 6 && player_x() > 0x0500
function beginningOfStage12() => stage() == 12 && player_y() < 0x0100 && player_x() > 0x0950

function boss1Died() => byte(0x001c65) == 0xff && byte(0x001c67) == 0xff && (prev(byte(0x001c65)) < 0xff || prev(byte(0x001c67)) < 0xff)
function boss2Died() => byte(0x001c63) == 0xff && byte(0x001c69) == 0xff && (prev(byte(0x001c63)) < 0xff || prev(byte(0x001c69)) < 0xff)
function boss3Died() => byte(0x001c61) == 0xff && prev(byte(0x001c61)) < 0xff

function numNuts() => byte(0x24AC)




achievement(title = "Setting Yourself Up for Success", description = "Finish the Lab with 5 hearts and 4 lives.", 
    points = 2, id = 653103, badge = "745784", trigger = 
      stage() == 0 && livesModifier() == 4 && healthModifier() == 10 && (prev(healthModifier()) < 10 || prev(livesModifier()) == 3)
)
    
achievement(title = "Bouncy Balls All the Way Down", description = "Pop every bouncy ball in Playroom 1 before hitting the flag, without dying", 
    points = 5, id = 653099, badge = "747522", trigger = 
    !userIsNotPlayingTheGame() &&
      never(livesModifier() < prev(livesModifier()) || userIsNotPlayingTheGame() || userHasReachedFlagInPlayroom1()) &&
      measured(repeated(37, byte(0x00abdc) > prev(byte(0x00abdc))), stage() == 2 && player_x() <= 0x2de6)
    )
    

achievement(title = "Call the Exterminator", id = 653100, badge = "745371",
 description = "Complete the kitchen, playrooms, and closet before defeating the rat for the first time.",
 points = 5, type = "progression",
 trigger =  once(playerFinishedStage(1)) && 
    once(playerFinishedStage(2)) && 
    once(playerFinishedStage(3)) && 
    once(playerFinishedStage(4)) && 
    never(userIsNotPlayingTheGame()) && 
    stage() == 5 && trigger_when(boss1Died()))
     
achievement(title = "Flawless Act 1",
 description = "Complete the kitchen, playroom, closet, and the first boss without dying.",
 points = 25, id = 653108, badge = "745375",
 trigger =  once(playerFinishedStage(1)) &&
    once(playerFinishedStage(2)) && 
    once(playerFinishedStage(3)) && 
    once(playerFinishedStage(4)) && 
    never(livesModifier() < prev(livesModifier())) &&
    never(userIsNotPlayingTheGame()) &&
    stage() == 5 && trigger_when(boss1Died()))


achievement(title = "Pacifist: Bubble Bath", description = "Finish the bathroom without defeating a single enemy", 
    points = 5, id = 653104, badge = "745785", trigger = 
      stage() == 6 && !userIsNotPlayingTheGame() &&
      disable_when(userHasKilledAMonster(), stage() != 6 || userIsNotPlayingTheGame()) &&
      trigger_when(playerHasFinishedStage())
    )

achievement(title = "Bubble Master", description = "Beat the Bathroom only ever entering a single bubble", 
    points = 5, id = 653107, badge = "745786", trigger = 
      stage() == 6 && !userIsNotPlayingTheGame() &&
      disable_when(repeated(2, (bubbleState() == 1 && prev(bubbleState()) != 1)), stage() != 6 || userIsNotPlayingTheGame()) &&
      trigger_when(playerHasFinishedStage())
    )

achievement(title = "Wait... Again?",
 description = "Complete the bathroom, library, and Harley's room before defeating the rat for the second time.",
 points = 5, id = 653101, badge = "745372", type = "progression",
 trigger =  once(playerFinishedStage(6)) && 
    once(playerFinishedStage(7)) && 
    once(playerFinishedStage(8)) && 
    once(playerFinishedStage(9)) && 
    once(playerFinishedStage(10)) && 
    never(userIsNotPlayingTheGame()) &&
    stage() == 11 && trigger_when(boss2Died()))
    
achievement(title = "Flawless Act 2",
 description = "Complete bathroom, library, Harley's room, and the second boss without dying.",
 points = 25, id = 653109, badge = "745376",
 trigger =  once(playerFinishedStage(6)) && 
    once(playerFinishedStage(7)) && 
    once(playerFinishedStage(8)) && 
    once(playerFinishedStage(9)) && 
    once(playerFinishedStage(10)) && 
    never(livesModifier() < prev(livesModifier())) &&
    never(userIsNotPlayingTheGame()) &&
    stage() == 11 && trigger_when(boss2Died()))
    
achievement(title = "Is This Still a Rat?",
 description = "Complete the attic, roof, yard, and lab before defeating the rat for the final time and beating the game.",
 points = 25, id = 653102, badge = "745373", type = "win_condition",
 trigger =  once(playerFinishedStage(12)) && 
    once(playerFinishedStage(13)) && 
    once(playerFinishedStage(14)) && 
    once(playerFinishedStage(15)) && 
    once(playerFinishedStage(16)) && 
    never(userIsNotPlayingTheGame()) &&
    stage() == 17 && trigger_when(boss3Died()))

achievement(title = "Flawless Act 3",
 description = "Complete the attic, roof, yard, lab, and the final boss without dying.",
 points = 25, id = 653110, badge = "745377",
 trigger =  once(playerFinishedStage(12)) && 
    once(playerFinishedStage(13)) && 
    once(playerFinishedStage(14)) && 
    once(playerFinishedStage(15)) && 
    once(playerFinishedStage(16)) && 
    never(livesModifier() < prev(livesModifier())) &&
    never(userIsNotPlayingTheGame()) &&
    stage() == 17 && trigger_when(boss3Died()))
    


achievement(title = "What Do I Do with All These Lives?", description = "Have 9 lives at any point in the game", 
    points = 5, id = 653105, badge = "745374", trigger = 
      livesModifier() == 9 && prev(livesModifier()) == 8 && !userIsNotPlayingTheGame()
    )

achievement(title = "I Am the Exterminator", description = "Beat the game with 9 lives", 
    points = 10, id = 653106, badge = "745397", trigger = 
      stage() == 16 && livesModifier() == 9 && cheatModeOff() && trigger_when(boss3Died())
    )
    

class Level {
    name = ""
    speedrunTime = 0
    speedrunTitle = ""
    stageNum = 0
    id = 0
    badge = ""
    hasSpeedrunCheevo = true
        
}
levels = [
    Level("Laboratory 1", hasSpeedrunCheevo = false),
    Level("Kitchen",        60, "Campbell's on the Loose",        1, 653082, "745380"),
    Level("Playroom 1", hasSpeedrunCheevo = false),
    Level("Playroom 2",     75, "Platforming in the Old Days",    3, 653083, "745381"),
    Level("Closet",         45, "Well It Does Say Up",            4, 653084, "745382"),
    Level("Rat 1", hasSpeedrunCheevo = false),
    Level("Bathroom", hasSpeedrunCheevo = false),
    Level("Library 1",      75, "Watch Your Fingers",             7, 653085, "745383"),
    Level("Library 2",      75, "Long Way Down",                  8, 653086, "745384"),
    Level("Harley's Room 1",100, "Cows and Ducks",                9, 653087, "745385"),
    Level("Harley's Room 2", 70, "Harley's Castle",              10, 653088, "745386"),
    Level("Rat 2", hasSpeedrunCheevo = false),
    Level("Attic",          45, "A-Maze-Ing!",                   12, 653089, "745387"),
    Level("Roof 1",        100, "Don't Get Zapped!",             13, 653090, "745388"),
    Level("Roof 2",        110, "Long Way down Part 2",          14, 653091, "745389"),
    Level("Backyard",       50, "A Center for Ants",             15, 653092, "745390"),
    Level("Lab",            65, "This Place Looks Familiar",     16, 653093, "745391"),
    Level("Rat 3", hasSpeedrunCheevo = false)
]


for l in levels {
    if (l.hasSpeedrunCheevo) {
        achievement(
            title = l.speedrunTitle, 
            description = format("Beat the level {0} in {1} seconds with cheat mode off", l.name, l.speedrunTime), 
            id = l.id,
            badge = l.badge,
            points = 10, 
            trigger = stage() == l.stageNum
                && !userIsNotPlayingTheGame()
                && cheatModeOff()
                && disable_when(
                    tally(60 * l.speedrunTime, always_true()), 
                    prev(stage()) != stage() || userIsNotPlayingTheGame()) 
                && trigger_when(playerHasFinishedStage()) 
        )
    }
    
}

class Weapon {
    name = ""
    memory = 0x00
    title = ""
    id = 0
    badge = ""
}

weapons = [
    Weapon("nails", byte(0xAB54), "Nails for Days", 653094, "745392"),
    Weapon("thumb tacks", byte(0xAB56), "Watch Your Step!", 653095, "745393"),
    Weapon("marbles", byte(0xAB58), "Do Marbles Bounce?", 653096, "745394"),
    Weapon("rubber bands", byte(0xAB5A), "Everyone's Office Drawer", 653097, "745395"),
    Weapon("firecrackers", byte(0xAB5C), "Cuz I'm T.N.T.", 653098, "745396"),
]

for w in weapons {
        achievement(
            title = w.title, 
            description = format("Have 99 {0} at once.", w.name), 
            id = w.id,
            badge = w.badge,
            points = 3, 
            trigger = w.memory == 0x99 && prev(w.memory) < 0x99 && !userIsNotPlayingTheGame()
        )
}

function player_close_to(x, y) {
    max_x = x + 0x0015
    max_y = y + 0x0025
    min_x = x - 0x0015
    min_y = y - 0x0025
    px = player_x()
    py = player_y()
    return px > min_x && px < max_x && py > min_y && py < max_y
}

function lifeUp(level, xcoord, ycoord) => stage() == level &&  livesModifier() > prev(livesModifier()) && player_close_to(xcoord, ycoord)


// reach the bottom of the bathtub

bottom_of_tub_y = 0x09a0
achievement(title = "B1", description = "Reach the bottom of the bathtub", points = 1, 
    trigger = stage() == 6 && player_y() >= bottom_of_tub_y && prev(player_y()) < bottom_of_tub_y)

// get the life up in the kitchen

kitchen_life_x = 0x00ab
kitchen_life_y = 0x0067
achievement(title = "B2", description = "Collect the life in the kitchen", points = 2, 
    trigger = lifeUp(1, kitchen_life_x, kitchen_life_y))

// 47 nuts in the lab

achievement(title = "B3", description = "Collect all 47 nuts in the lab", points = 5, 
    trigger = stage() == 0 && numNuts() >= 0x47 && prev(numNuts()) < 0x47)


// get the 2 life ups in playroom 2

lifeup_1_playroom_2_x = 0x01
lifeup_1_playroom_2_y = 0x02
lifeup_2_playroom_2_x = 0x03
lifeup_2_playroom_2_y = 0x04

// playroom_lives = [lifeUp(3, lifeup_1_playroom_2_x, lifeup_1_playroom_2_y), lifeUp(3, lifeup_2_playroom_2_x, lifeup_2_playroom_2_y)]
playroom_lives = [stage() == 3 &&  livesModifier() > prev(livesModifier()) && player_close_to(0x04, 0x05), player_close_to(0x38, 0x47)]

achievement(title = "B4", description = "Collect both lives in playroom 2 without dying", points = 3, 
    trigger = tally(2, playroom_lives) && unless(userIsNotPlayingTheGame()))

// get the life up in the bathtub

bathroom_life_x = 0x00
bathroom_life_y = 0x00
achievement(title = "B29", description = "Collect the life in the bathroom", points = 2, 
    trigger = lifeUp(6, bathroom_life_x, bathroom_life_y))

// get 2 lives in lib1

lifeup_1_lib1_x = 0x00
lifeup_1_lib1_y = 0x00
lifeup_2_lib1_x = 0x00
lifeup_2_lib1_y = 0x00
achievement(title = "B41", description = "Collect both lives in Library 1 without dying", points = 3, 
    trigger = repeated(2, (
        lifeUp(7, lifeup_1_lib1_x, lifeup_1_lib1_y)) || lifeUp(7, lifeup_2_lib1_x, lifeup_2_lib1_y)
    ) && unless(livesModifier() < prev(livesModifier())) && unless(userIsNotPlayingTheGame()))

// get the life up in the kids room 1

kids_life_x = 0x00
kids_life_y = 0x00
achievement(title = "B22", description = "Collect the life in Harley's room 1", points = 2, 
    trigger = lifeUp(9, kids_life_x, kids_life_y))

// get the life in the attic

attic_life_x = 0x00
attic_life_y = 0x00
achievement(title = "B23", description = "Collect the life in the attic", points = 2, 
    trigger = lifeUp(12, attic_life_x, attic_life_y))

// get the life in roof 1
roof_1_life_x = 0x00
roof_1_life_y = 0x00
achievement(title = "B24", description = "Collect the life on Roof 1", points = 2, 
    trigger = lifeUp(13, roof_1_life_x, roof_1_life_y))

// get the life in roof 2
roof_2_life_x = 0x00
roof_2_life_y = 0x00
achievement(title = "B25", description = "Collect the life on Roof 2", points = 2, 
    trigger = lifeUp(14, roof_2_life_x, roof_2_life_y))

// get 2 lives in lab 2

lifeup_1_lab2_x = 0x00
lifeup_1_lab2_y = 0x00
lifeup_2_lab2_x = 0x00
lifeup_2_lab2_y = 0x00
achievement(title = "B46", description = "Collect both lives in Lab 2 without dying", points = 3, 
    trigger = repeated(2, (
        lifeUp(16, lifeup_1_lab2_x, lifeup_1_lab2_y)) || lifeUp(16, lifeup_2_lab2_x, lifeup_2_lab2_y)
    ) && unless(livesModifier() < prev(livesModifier())) && unless(userIsNotPlayingTheGame()))

// get all 53 nuts in the attic
achievement(title = "B37", description = "Collect all 47 nuts in the lab", points = 5, 
    trigger = stage() == 12 && numNuts() >= 53 && prev(numNuts()) < 53)

// get 400 nuts in a single run

achievement(title = "B47", description = "Collect 400 nuts in a single playthrough", points = 25, 
    trigger = measured(repeated(400, numNuts() == prev(numNuts()) + 1), format="percent") && unless(userIsNotPlayingTheGame()))

// beat 350k score in a run

