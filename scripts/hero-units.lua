--  Grudge Origins - Hero Unit System
--  Generic swordsman hero (levels 1-6) for each faction
--  Hero Hall building for recruitment

DebugPrint("Loading Grudge Origins hero system...\n")

-------------------------------------------------------------------------------
--  HERO ANIMATIONS (swordsman: idle 0-2, walk 3, attack 4-5, death 6)
-------------------------------------------------------------------------------
local HeroStill = {
  "frame 0", "wait 8", "frame 1", "wait 8", "frame 2", "wait 8",
  "frame 1", "wait 8", "goto 0"
}
local HeroMove = {
  "unbreakable begin",
  "frame 3", "move 4", "wait 2",
  "frame 3", "move 4", "wait 2",
  "frame 3", "move 4", "wait 2",
  "frame 3", "move 4", "wait 2",
  "frame 3", "move 4", "wait 2",
  "frame 3", "move 4", "wait 2",
  "frame 3", "move 4", "wait 2",
  "frame 3", "move 4", "wait 2",
  "unbreakable end", "wait 1",
}
local HeroAttack = {
  "unbreakable begin",
  "frame 4", "wait 4",
  "frame 4", "attack", "wait 4",
  "frame 5", "wait 4",
  "frame 0", "unbreakable end", "wait 1",
}
local HeroDeath = {
  "unbreakable begin",
  "frame 6", "wait 5",
  "frame 6", "wait 100",
  "unbreakable end", "wait 1",
}

DefineAnimations("animations-hero-sword", {
  Still = HeroStill,
  Move = HeroMove,
  Attack = HeroAttack,
  Death = HeroDeath,
})

-------------------------------------------------------------------------------
--  HERO LEVEL DEFINITIONS
--  Each level has progressively better stats and uses a different sprite
-------------------------------------------------------------------------------
local heroLevels = {
  {hp = 150, armor = 4, basic = 12, pierce = 5, speed = 11, sight = 6, sprite = "heroes/swordsman-lvl1.png", gold = 800, time = 120},
  {hp = 200, armor = 6, basic = 16, pierce = 7, speed = 11, sight = 7, sprite = "heroes/swordsman-lvl2.png", gold = 500, time = 60},
  {hp = 260, armor = 8, basic = 20, pierce = 9, speed = 12, sight = 7, sprite = "heroes/swordsman-lvl3.png", gold = 750, time = 90},
  {hp = 330, armor = 10, basic = 25, pierce = 11, speed = 12, sight = 8, sprite = "heroes/swordsman-lvl4.png", gold = 1000, time = 120},
  {hp = 400, armor = 12, basic = 30, pierce = 14, speed = 13, sight = 8, sprite = "heroes/swordsman-lvl5.png", gold = 1500, time = 150},
  {hp = 500, armor = 15, basic = 36, pierce = 18, speed = 13, sight = 9, sprite = "heroes/swordsman-lvl6.png", gold = 2500, time = 200},
}

-- Define all 6 levels as separate unit types
-- Level upgrades happen by transforming unit type (UpgradeTo)
for lvl = 1, 6 do
  local stats = heroLevels[lvl]
  local unitId = "unit-hero-sword-" .. lvl

  DefineUnitType(unitId, {
    Name = "Blade Commander (Lv." .. lvl .. ")",
    Image = {"file", "graphics/units/" .. stats.sprite, "size", {72, 72}},
    Animations = "animations-hero-sword",
    NumDirections = 1,
    Costs = {"time", stats.time, "gold", stats.gold},
    Speed = stats.speed,
    HitPoints = stats.hp,
    DrawLevel = 40,
    Mana = {Enable = true},
    TileSize = {1, 1}, BoxSize = {42, 42},
    SightRange = stats.sight,
    ComputerReactionRange = stats.sight + 2,
    PersonReactionRange = stats.sight,
    Armor = stats.armor,
    BasicDamage = stats.basic,
    PiercingDamage = stats.pierce,
    Missile = "missile-none",
    MaxAttackRange = 1,
    Priority = 80,
    Points = 100 + lvl * 50,
    Demand = 1,
    Type = "land",
    RightMouseAction = "attack",
    CanAttack = true,
    CanTargetLand = true,
    LandUnit = true,
    organic = true,
    SelectableByRectangle = true,
    CanCastSpell = {"spell-holy-vision", "spell-healing"},
    AutoCastActive = {"spell-healing"},
    Sounds = {
      "selected", "paladin-selected",
      "acknowledge", "paladin-acknowledge",
      "ready", "paladin-ready",
      "help", "basic human voices help 1",
      "dead", "basic human voices dead",
    }
  })
end

-- Define upgrade paths: each hero level can upgrade to the next
for lvl = 1, 5 do
  local fromId = "unit-hero-sword-" .. lvl
  local toId = "unit-hero-sword-" .. (lvl + 1)
  -- The upgrade button will be defined in hero-hall buttons
end

-------------------------------------------------------------------------------
--  HERO HALL BUILDING (Crusade faction)
--  Uses existing church graphic as placeholder
-------------------------------------------------------------------------------
DefineUnitType("unit-hero-hall-human", {
  Name = "Hero Hall",
  Image = {"file", "human/buildings/church.png", "size", {96, 96}},
  Animations = "animations-building",
  Icon = "icon-church",
  Costs = {"time", 200, "gold", 1200, "wood", 600},
  RepairHp = 4,
  RepairCosts = {"gold", 1, "wood", 1},
  Construction = "construction-land",
  Speed = 0,
  HitPoints = 900,
  DrawLevel = 20,
  TileSize = {3, 3}, BoxSize = {95, 95},
  SightRange = 3,
  Armor = 20, BasicDamage = 0, PiercingDamage = 0,
  Missile = "missile-none",
  Priority = 35, AnnoyComputerFactor = 40,
  Points = 300,
  Corpse = "unit-destroyed-3x3-place",
  ExplodeWhenKilled = "missile-explosion",
  Type = "land",
  Building = true, VisibleUnderFog = true,
  Sounds = {
    "selected", "church-selected",
    "help", "basic human voices help 2",
    "dead", "building destroyed",
  }
})

-------------------------------------------------------------------------------
--  HERO HALL BUILDING (Legion faction)
--  Uses existing altar-of-storms graphic as placeholder
-------------------------------------------------------------------------------
DefineUnitType("unit-hero-hall-orc", {
  Name = "Hero Hall",
  Image = {"file", "orc/buildings/altar_of_storms.png", "size", {96, 96}},
  Animations = "animations-building",
  Icon = "icon-altar-of-storms",
  Costs = {"time", 200, "gold", 1200, "wood", 600},
  RepairHp = 4,
  RepairCosts = {"gold", 1, "wood", 1},
  Construction = "construction-land",
  Speed = 0,
  HitPoints = 900,
  DrawLevel = 20,
  TileSize = {3, 3}, BoxSize = {95, 95},
  SightRange = 3,
  Armor = 20, BasicDamage = 0, PiercingDamage = 0,
  Missile = "missile-none",
  Priority = 35, AnnoyComputerFactor = 40,
  Points = 300,
  Corpse = "unit-destroyed-3x3-place",
  ExplodeWhenKilled = "missile-explosion",
  Type = "land",
  Building = true, VisibleUnderFog = true,
  Sounds = {
    "selected", "altar-of-storms-selected",
    "help", "basic orc voices help 2",
    "dead", "building destroyed",
  }
})

-------------------------------------------------------------------------------
--  HERO HALL BUTTONS
-------------------------------------------------------------------------------

-- Crusade Hero Hall: train hero + upgrade
DefineButton({
  Pos = 1, Level = 0,
  Icon = "icon-paladin",
  Action = "train-unit", Value = "unit-hero-sword-1",
  Allowed = "check-no-research",
  Key = "h", Hint = "Train ~!Hero (Blade Commander)",
  ForUnit = {"unit-hero-hall-human"}
})

-- Legion Hero Hall: train hero
DefineButton({
  Pos = 1, Level = 0,
  Icon = "icon-ogre-mage",
  Action = "train-unit", Value = "unit-hero-sword-1",
  Allowed = "check-no-research",
  Key = "h", Hint = "Train ~!Hero (Blade Commander)",
  ForUnit = {"unit-hero-hall-orc"}
})

-- Serf/Thrall can build Hero Hall
DefineButton({
  Pos = 9, Level = 1,
  Icon = "icon-church",
  Action = "build", Value = "unit-hero-hall-human",
  Key = "h", Hint = "Build ~!Hero Hall",
  ForUnit = {"unit-peasant"}
})

DefineButton({
  Pos = 9, Level = 1,
  Icon = "icon-altar-of-storms",
  Action = "build", Value = "unit-hero-hall-orc",
  Key = "h", Hint = "Build ~!Hero Hall",
  ForUnit = {"unit-peon"}
})

-- Hero upgrade buttons (on the hero unit itself)
for lvl = 1, 5 do
  DefineButton({
    Pos = 2, Level = 0,
    Icon = "icon-paladin",
    Action = "upgrade-to", Value = "unit-hero-sword-" .. (lvl + 1),
    Key = "u", Hint = "~!Upgrade to Level " .. (lvl + 1),
    ForUnit = {"unit-hero-sword-" .. lvl}
  })
end

-- Allow hero units and hero halls
DefineAllow("unit-hero-hall-human", "AAAAAAAAAAAAAAAA")
DefineAllow("unit-hero-hall-orc", "AAAAAAAAAAAAAAAA")
for lvl = 1, 6 do
  DefineAllow("unit-hero-sword-" .. lvl, "AAAAAAAAAAAAAAAA")
end

-- Add Hero Hall to the AI helper so AI knows where to build heroes
DefineAiHelper(
  {"train", "unit-hero-hall-human", "unit-hero-sword-1"},
  {"train", "unit-hero-hall-orc", "unit-hero-sword-1"}
)

-- Add to unit equivalence table for race conversion
if HumanEquivalent then
  HumanEquivalent["unit-hero-hall-orc"] = "unit-hero-hall-human"
  OrcEquivalent["unit-hero-hall-human"] = "unit-hero-hall-orc"
end

DebugPrint("Hero system loaded! 6 hero levels + Hero Hall buildings ready.\n")
