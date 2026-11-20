// Harley's Humongous Adventure
// #ID = 933

// $1BD3: Cheat on-off Modifier
function cheatOnoffModifier() => byte(0x1BD3)

// $1BD5: Timing marker 'milliseconds' (not in game timer)
function timingMarkerMilliseconds() => byte(0x1BD5)

// $1BD6: Timing marker 'seconds' (not in game timer)
function timingMarkerSeconds() => byte(0x1BD6)

// $1BD9: Stage select (cheat menu)
function stageSelect() => byte(0x1BD9)

// $1C07: Lives modifier - player 1
function livesModifierPlayer1() => byte(0x1C07)

// $1C09: Stage
function stage() => byte(0x1C09)

// $24B8: Lives Modifier;
function livesModifier() => byte(0x24B8)

// $24BA: Health Modifier
function healthModifier() => byte(0x24BA)

function playerFinishedStage(stg = 0) => stage() == stg && playerHasFinishedStage()

function playerHasFinishedStage() => byte(0x001c3d) == 0x01 && prev(byte(0x001c3d)) == 0x00
function userIsNotPlayingTheGame() => byte(0x003738) != 0x06
function cheatModeOff() => byte(0x1BD3) == 0
function userHasKilledAMonster() => byte(0x00abdc) > 0
function bossHasDied() => byte(0x001c68) == 0xff && prev(byte(0x001c68)) != 0xff
function bubbleState() => byte(0x004a54)

achievement(title = "Call the Exterminator", id = 653100, badge = "745371",
 description = "Complete the first 5 stages, culminating in defeating the rat for the first time.",
 points = 10,
 trigger =  once(playerFinishedStage(1)) && 
    once(playerFinishedStage(2)) && 
    once(playerFinishedStage(3)) && 
    once(playerFinishedStage(4)) && 
    never(userIsNotPlayingTheGame()) && 
    stage() == 5 && trigger_when(bossHasDied()))
     
achievement(title = "Flawless Act 1",
 description = "Complete the first 5 stages without dying.",
 points = 10,
 trigger =  once(playerFinishedStage(1)) && never(healthModifier() < 1) && unless(stage() == 1) &&
    once(playerFinishedStage(2)) && 
    once(playerFinishedStage(3)) && 
    once(playerFinishedStage(4)) && 
    never(userIsNotPlayingTheGame()) &&
    stage() == 5 && trigger_when(bossHasDied()))
    
achievement(title = "Flawless Act 2",
 description = "Complete the first 5 stages without dying.",
 points = 10,
 trigger =  once(playerFinishedStage(6)) && never(healthModifier() < 1) && unless(stage() == 6) &&
    once(playerFinishedStage(7)) && 
    once(playerFinishedStage(8)) && 
    once(playerFinishedStage(9)) && 
    once(playerFinishedStage(10)) && 
    never(userIsNotPlayingTheGame()) &&
    stage() == 11 && trigger_when(bossHasDied()))
    
achievement(title = "Flawless Act 3",
 description = "Complete the first 5 stages without dying.",
 points = 10,
 trigger =  once(playerFinishedStage(12)) && never(healthModifier() < 1) && unless(stage() == 12) &&
    once(playerFinishedStage(13)) && 
    once(playerFinishedStage(14)) && 
    once(playerFinishedStage(15)) && 
    once(playerFinishedStage(16)) && 
    stage() == 17 && trigger_when(bossHasDied()))

achievement(title = "Wait... Again?",
 description = "Complete stages 6-10, culminating in defeating the rat for the second time.",
 points = 10,
 trigger =  once(playerFinishedStage(6)) && 
    once(playerFinishedStage(7)) && 
    once(playerFinishedStage(8)) && 
    once(playerFinishedStage(9)) && 
    once(playerFinishedStage(10)) && 
    stage() == 11 && trigger_when(bossHasDied()))

achievement(title = "Is This Still a Rat?",
 description = "Complete the final 5 stages, culminating in defeating the rat for the final time and beating the game.",
 points = 25,
 trigger =  once(playerFinishedStage(12)) && 
    once(playerFinishedStage(13)) && 
    once(playerFinishedStage(14)) && 
    once(playerFinishedStage(15)) && 
    once(playerFinishedStage(16)) && 
    stage() == 16 && trigger_when(bossHasDied()))

achievement(title = "Setting Yourself Up for Success", description = "Finish the Lab with 5 hearts and 4 lives.", 
    points = 5, trigger = 
      stage() == 1 && livesModifier() == 4 && healthModifier() == 10
      && playerHasFinishedStage()
)
    

achievement(title = "Pacifist: Bouncy Balls Included", description = "Defeat Playroom 1 without popping a single ball", 
    points = 10, trigger = 
      stage() == 2 && !userIsNotPlayingTheGame() &&
      disable_when(userHasKilledAMonster(), stage() != 2 || userIsNotPlayingTheGame()) &&
      trigger_when(playerHasFinishedStage())
    )
    

achievement(title = "Pacifist: Bubble Bath", description = "Finish the bathroom without defeating a single enemy", 
    points = 10, trigger = 
      stage() == 6 && !userIsNotPlayingTheGame() &&
      disable_when(userHasKilledAMonster(), stage() != 6 || userIsNotPlayingTheGame()) &&
      trigger_when(playerHasFinishedStage())
    )

achievement(title = "What Do I Do With All These Lives?", description = "Have 9 lives at any point in the game", 
    points = 5, trigger = 
      livesModifier() == 9 && prev(livesModifier()) < 9
    )

achievement(title = "I Am The Exterminator", description = "Beat the game with 9 lives", 
    points = 10, trigger = 
      stage() == 16 && livesModifier() == 9 && cheatModeOff() && trigger_when(bossHasDied())
    )
    

achievement(title = "Bubble Master", description = "Beat the Bathroom only ever entering a single bubble", 
    points = 10, trigger = 
      stage() == 6 && !userIsNotPlayingTheGame() &&
      disable_when(repeated(2, (bubbleState() == 1 && prev(bubbleState()) == 0)), stage() != 6 || userIsNotPlayingTheGame()) &&
      trigger_when(playerHasFinishedStage())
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
    Level("Kitchen", 60, "Campbell's on the Loose", 1),
    Level("Playroom 1", hasSpeedrunCheevo = false),
    Level("Playroom 2", 75, "Platforming in the Old Days", 3),
    Level("Closet", 45, "Well it Does Say Up", 4),
    Level("Rat 1", hasSpeedrunCheevo = false),
    Level("Bathroom", hasSpeedrunCheevo = false),
    Level("Library 1", 75, "Watch Your Fingers", 7),
    Level("Library 2", 75, "Long Way Down", 8),
    Level("Harley's Room 1", 100, "Cows and Ducks", 9),
    Level("Harley's Room 2", 70, "Harley's Castle", 10),
    Level("Rat 2", hasSpeedrunCheevo = false),
    Level("Attic", 45, "A-Maze-ing!", 12),
    Level("Roof 1", 100, "Don't Get Zapped!", 13),
    Level("Roof 2", 110, "Long Way Down Part 2", 14),
    Level("Backyard", 50, "A Center for Ants", 15),
    Level("Lab", 65, "This Place Looks Familiar", 16),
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
}

weapons = [
    Weapon("nails", byte(0xAB54), "Nails For Days"),
    Weapon("thumb tacks", byte(0xAB56), "Watch Your Step!"),
    Weapon("marbles", byte(0xAB58), "Do Marbles Bounce?"),
    Weapon("rubber bands", byte(0xAB5A), "Everyone's Office Drawer"),
    Weapon("firecrackers", byte(0xAB5C), "Cuz I'm T.N.T."),
]

for w in weapons {
        achievement(
            title = w.title, 
            description = format("Have 99 {0} at once.", w.name), 
            points = 5, 
            trigger = w.memory == 0x99 && prev(w.memory) < 0x99 && !userIsNotPlayingTheGame()
        )
}
