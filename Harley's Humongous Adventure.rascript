// Harley's Humongous Adventure
// #ID = 933


function stage() => byte(0x1C09)
function livesModifier() => byte(0x24B8)
function healthModifier() => byte(0x24BA)
function playerFinishedStage(stg = 0) => stage() == stg && playerHasFinishedStage()
function playerHasFinishedStage() => byte(0x001c3d) >= 0x01 && prev(byte(0x001c3d)) == 0x00
function userIsNotPlayingTheGame() => byte(0x003738) != 0x06

function userIsNotPlayingTheGameOrGameoverScreen() => (byte(0x003738) != 0x06 && byte(0x003738) != 0x09) 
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
function checkpointNum() => byte(0x001bdb)
function playerScore() => dword(0x0024b4)


achievement(title = "Setting Yourself Up for Success", description = "Get 5 hearts and 4 lives while in the lab the first time.", 
    points = 2, id = 653103, badge = "745784", trigger = 
      stage() == 0 && livesModifier() == 4 && healthModifier() == 10 && (prev(healthModifier()) < 10 || prev(livesModifier()) == 3)
)
    
achievement(title = "Bouncy Balls All the Way Down", description = "Rid the playroom of 37 enemies with the tank without dying", 
    points = 5, id = 653099, badge = "747522", trigger = 
    !userIsNotPlayingTheGame() && unless(stage() != 2 || userHasReachedFlagInPlayroom1()) &&
      never(livesModifier() < prev(livesModifier()) || userIsNotPlayingTheGame() || beginningOfPlayroom()) &&
      measured(repeated(37, byte(0x00abdc) > prev(byte(0x00abdc))))
    )
    

achievement(title = "Call the Exterminator", id = 653100, badge = "745371",
 description = "Complete the kitchen, playrooms, and closet before defeating the rat for the first time.",
 points = 5, type = "progression",
 trigger =  once(playerFinishedStage(1)) && cheatModeOff() && 
    once(playerFinishedStage(2)) && 
    once(playerFinishedStage(3)) && 
    once(playerFinishedStage(4)) && 
    never(userIsNotPlayingTheGameOrGameoverScreen()) &&
    stage() == 5 && trigger_when(boss1Died()))
     
achievement(title = "Flawless Act 1",
 description = "Complete the kitchen, playroom, closet, and the first boss without dying",
 points = 25, id = 653108, badge = "745375",
 trigger =  once(playerFinishedStage(1)) &&
    once(playerFinishedStage(2)) && 
    once(playerFinishedStage(3)) && 
    once(playerFinishedStage(4)) && 
    never(livesModifier() < prev(livesModifier())) &&
    never(userIsNotPlayingTheGame()) && cheatModeOff() &&
    stage() == 5 && trigger_when(boss1Died()))


achievement(title = "Pacifist: Bubble Bath", description = "Finish the bathroom without defeating a single enemy", 
    points = 5, id = 653104, badge = "745785", trigger = 
      stage() == 6 && !userIsNotPlayingTheGame() &&
      disable_when(userHasKilledAMonster(), stage() != 6 || userIsNotPlayingTheGame()) && cheatModeOff() &&
      trigger_when(playerHasFinishedStage())
    )

achievement(title = "Bubble Master", description = "Beat the Bathroom only ever entering a single bubble", 
    points = 5, id = 653107, badge = "745786", trigger = 
      stage() == 6 && !userIsNotPlayingTheGame() && cheatModeOff() &&
      disable_when(repeated(2, (bubbleState() == 1 && prev(bubbleState()) != 1)), stage() != 6 || userIsNotPlayingTheGame()) &&
      trigger_when(playerHasFinishedStage())
    )

achievement(title = "Wait... Again?",
 description = "Complete the bathroom, library, and Harley's room before defeating the rat for the second time.",
 points = 5, id = 653101, badge = "745372", type = "progression",
 trigger =  once(playerFinishedStage(6)) && 
    once(playerFinishedStage(7)) && cheatModeOff() && 
    once(playerFinishedStage(8)) && 
    once(playerFinishedStage(9)) && 
    once(playerFinishedStage(10)) && 
    never(userIsNotPlayingTheGameOrGameoverScreen()) &&
    stage() == 11 && trigger_when(boss2Died()))
    
achievement(title = "Flawless Act 2",
 description = "Complete bathroom, library, Harley's room, and the second boss without dying with cheat mode off",
 points = 25, id = 653109, badge = "745376",
 trigger =  once(playerFinishedStage(6)) && 
    once(playerFinishedStage(7)) &&
    once(playerFinishedStage(8)) && 
    once(playerFinishedStage(9)) && 
    once(playerFinishedStage(10)) && 
    never(livesModifier() < prev(livesModifier())) &&
    never(userIsNotPlayingTheGame()) && cheatModeOff() &&
    stage() == 11 && trigger_when(boss2Died()))
    
achievement(title = "Is This Still a Rat?",
 description = "Complete the attic, roof, yard, and lab before defeating the rat for the final time and beating the game.",
 points = 25, id = 653102, badge = "745373", type = "win_condition",
 trigger =  once(playerFinishedStage(12)) && 
    once(playerFinishedStage(13)) && cheatModeOff() && 
    once(playerFinishedStage(14)) && 
    once(playerFinishedStage(15)) && 
    once(playerFinishedStage(16)) && 
    never(userIsNotPlayingTheGameOrGameoverScreen()) &&
    stage() == 17 && trigger_when(boss3Died()))

achievement(title = "Flawless Act 3",
 description = "Complete the attic, roof, yard, lab, and the final boss without dying with cheat mode off.",
 points = 25, id = 653110, badge = "745377",
 trigger =  once(playerFinishedStage(12)) && 
    once(playerFinishedStage(13)) && 
    once(playerFinishedStage(14)) && 
    once(playerFinishedStage(15)) && 
    once(playerFinishedStage(16)) && 
    never(livesModifier() < prev(livesModifier())) &&
    never(userIsNotPlayingTheGame()) && cheatModeOff() &&
    stage() == 17 && trigger_when(boss3Died()))
    


achievement(title = "What Do I Do with All These Lives?", description = "Have 9 lives at any point in the game", 
    points = 5, id = 653105, badge = "745374", trigger = 
      livesModifier() == 9 && prev(livesModifier()) == 8 && !userIsNotPlayingTheGame() && cheatModeOff()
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
            description = format("Beat the level {0} in {1} seconds with cheat mode off.", l.name, l.speedrunTime), 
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
function playerCloseTo(x, y) {

    min_x = 1
    min_y = 1
    
    max_x = x + 0x0020
    max_y = y + 0x0025
    

    if (x > 0x0021) {
        min_x = x - 0x0020  
    }
    if (y > 0x0026) {
        min_y = y - 0x0025  
    }
    px = player_x()
    py = player_y()

    return px > min_x && px < max_x && py > min_y && py < max_y 
}

function playerCloseToWithDelta(x, y) {

    min_x = 1
    min_y = 1
    
    max_x = x + 0x0020
    max_y = y + 0x0025
    

    if (x > 0x0021) {
        min_x = x - 0x0020  
    }
    if (y > 0x0026) {
        min_y = y - 0x0025  
    }
    px = player_x()
    py = player_y()
    ppx = prev(player_x())
    ppy = prev(player_y())
    any_prev = (ppx <= min_x || ppx >= max_x || ppy <= min_y || ppy >= max_y)
    return px > min_x && px < max_x && py > min_y && py < max_y && (any_prev)
}

function lifeUpUnder9lives(xcoord, ycoord) => (livesModifier() > prev(livesModifier()) && playerCloseTo(xcoord, ycoord)) 


function lifeUp9Lives(xcoord, ycoord) => (livesModifier() == 0x09 && playerCloseToWithDelta(xcoord, ycoord))
function doubleLifeup(arr) => arr && never(userIsNotPlayingTheGame()) && never(livesModifier() < prev(livesModifier()))

function slu(level, xcoord, ycoord) => stage() == level && cheatModeOff() && tally(1, [lifeUpUnder9lives(xcoord, ycoord), lifeUp9Lives(xcoord, ycoord)]) && never(userIsNotPlayingTheGame()) 
function dlu(level, xcoord1, ycoord1, xcoord2, ycoord2) {
    return stage() == level && never(userIsNotPlayingTheGame()) && cheatModeOff() &&
        (once(lifeUpUnder9lives(xcoord1, ycoord1)) || once(lifeUp9Lives(xcoord1, ycoord1))) &&
        (once(lifeUpUnder9lives(xcoord2, ycoord2)) || once(lifeUp9Lives(xcoord2, ycoord2)))
}
// reach the bottom of the bathtub

bottom_of_tub_y = 0x09a0
achievement(title = "Gasping for Air", description = "Reach the bottom of the bathtub", points = 1, id=660916, badge = "757931",
    trigger = stage() == 6 && player_y() >= bottom_of_tub_y && prev(player_y()) < bottom_of_tub_y) && cheatModeOff()

// get the life up in the kitchen

kitchen_life_x = 0x00ab
kitchen_life_y = 0x0067
achievement(title = "Searching Through the Pantry", description = "Collect the life in the kitchen", points = 2,  id=660917, badge = "757932",
    trigger = slu(1, kitchen_life_x, kitchen_life_y))

// 47 nuts in the lab

achievement(title = "Come Prepared", description = "Collect all 47 nuts in the lab", points = 5,  id=660918, badge = "757933",
    trigger = stage() == 0 && numNuts() == 0x47 && prev(numNuts()) < 0x47 && cheatModeOff())


// get the 2 life ups in playroom 2

lifeup_1_playroom_2_x = 0x0178
lifeup_1_playroom_2_y = 0x02b0
lifeup_2_playroom_2_x = 0x116e
lifeup_2_playroom_2_y = 0x017e


achievement(title = "Double Up", description = "Collect both lives in playroom 2 without dying", points = 3,  id=660919, badge = "757934",
    trigger = dlu(3, lifeup_1_playroom_2_x, lifeup_1_playroom_2_y, lifeup_2_playroom_2_x, lifeup_2_playroom_2_y))

// get the life up in the bathtub

bathroom_life_x = 0x0279
bathroom_life_y = 0x090e
achievement(title = "Call the Plumber", description = "Collect the life in the bathroom", points = 2,  id=660920, badge = "757935",
    trigger = slu(6, bathroom_life_x, bathroom_life_y))

// get 2 lives in lib1

lifeup_1_lib2_x = 0x0558
lifeup_1_lib2_y = 0x09e7
lifeup_2_lib2_x = 0x057c
lifeup_2_lib2_y = 0x0667
achievement(title = "Who Needs This Many Pencils?", description = "Collect both lives in Library 2 without dying", points = 3,  id=660921, badge = "757936",
    trigger = dlu(7, lifeup_1_lib2_x, lifeup_1_lib2_y, lifeup_2_lib2_x, lifeup_2_lib2_y))

// get the life up in the kids room 1

kids_life_x = 0x235f
kids_life_y = 0x0147
achievement(title = "Betwixt Two Flags", description = "Collect the life in Harley's room 1", points = 2,  id=660922, badge = "757937",
    trigger = slu(9, kids_life_x, kids_life_y))

// get the life in the attic

attic_life_x = 0x071d
attic_life_y = 0x0689
achievement(title = "On Life Support", description = "Collect the life in the attic", points = 3,  id=660923, badge = "757938",
    trigger = slu(12, attic_life_x, attic_life_y))

// get the life in roof 2
roof_2_life_x = 0x0051
roof_2_life_y = 0x0857
achievement(title = "Thanks, Mr. Squirrel", description = "Collect the life on Roof 2", points = 2,  id=660924, badge = "757939",
    trigger = slu(14, roof_2_life_x, roof_2_life_y))

// get 2 lives in lab 2

lifeup_1_lab2_x = 0x057c
lifeup_1_lab2_y = 0x0497
lifeup_2_lab2_x = 0x0180
lifeup_2_lab2_y = 0x0097
achievement(title = "Ready or Not", description = "Collect both lives in Lab 2 without dying", points = 3,  id=660925, badge = "757940",
    trigger = dlu(16, lifeup_1_lab2_x, lifeup_1_lab2_y, lifeup_2_lab2_x, lifeup_2_lab2_y))

// get all 53 nuts in the attic
achievement(title = "A Labyrinth of Pipes", description = "Collect all 53 nuts in the attic", points = 25,  id=660929, badge = "757944",
    trigger = stage() == 12 && numNuts() == 0x53 && prev(numNuts()) < 0x53 && cheatModeOff())

// get 400 nuts in a single run

achievement(title = "My Collection Is Complete Again", description = "Collect 500 nuts in a single playthrough", points = 10,  id=660926, badge = "757941",
    trigger = measured(repeated(500, numNuts() > prev(numNuts())), format="percent") && never(userIsNotPlayingTheGame()) && cheatModeOff())

// beat 350k score in a run
achievement(title = "Not Today, Greg", description = "Beat the game with 350,000, taking the high score", points = 25,  id=660928, badge = "757943",
    trigger = playerScore() >= 0x350000 && boss3Died() && cheatModeOff())

// get every checkpoint
function cp(stg, i) => stage() == stg && checkpointNum() == i && prev(checkpointNum()) == (i - 1)

cps = [
    cp(1, 1),
    cp(1, 2),
    cp(2, 1),
    cp(2, 2),
    cp(3, 1),
    cp(3, 2),
    cp(3, 3),
    cp(4, 1),
    cp(6, 1),
    cp(7, 1),
    cp(7, 2),
    cp(8, 1),
    cp(8, 2),
    cp(8, 3),
    cp(8, 4),
    cp(8, 5),
    cp(9, 1),
    cp(10, 1),
    cp(13, 1),
    cp(13, 2),
    cp(14, 1),
    cp(15, 1),
    cp(15, 2),
    cp(16, 1),
    cp(16, 2)
]

achievement("Check, Please!", description = "Hit every single checkpoint bell in the game without using a continue", points = 10, type = "missable", id=660927, badge = "757942",
    trigger = measured(tally(26, cps)) && never(userIsNotPlayingTheGame()) && cheatModeOff())