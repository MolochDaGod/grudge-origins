--  Grudge Origins - Neutral Creep Definitions
--  Ents (forest), Pirates (coastal), Boss Ogre, Cyclops, Yeti

DebugPrint("Loading Grudge Origins neutral creeps...\n")

-------------------------------------------------------------------------------
--  ANIMATION HELPERS
--  Ents/Pirates: 57 frames = idle(0-11) walk(12-29) attack(30-41) death(42-56)
--  Bosses (5-dir): 4 frames per direction = idle(0) walk(1) attack(2) death(3)
-------------------------------------------------------------------------------

-- Single-direction creep animations (ents, pirates)
local function CreepStill(startFrame, endFrame)
  local t = {}
  for f = startFrame, endFrame do
    table.insert(t, "frame " .. f)
    table.insert(t, "wait 8")
  end
  table.insert(t, "goto 0")
  return t
end

local function CreepMove(startFrame, endFrame)
  local t = {"unbreakable begin"}
  local totalFrames = endFrame - startFrame + 1
  local movePerFrame = math.floor(32 / totalFrames)
  for f = startFrame, endFrame do
    table.insert(t, "frame " .. f)
    table.insert(t, "move " .. movePerFrame)
    table.insert(t, "wait 3")
  end
  table.insert(t, "unbreakable end")
  table.insert(t, "wait 1")
  return t
end

local function CreepAttack(startFrame, endFrame, hitFrame)
  local t = {"unbreakable begin"}
  for f = startFrame, endFrame do
    table.insert(t, "frame " .. f)
    if f == hitFrame then
      table.insert(t, "attack")
    end
    table.insert(t, "wait 4")
  end
  table.insert(t, "frame " .. startFrame)
  table.insert(t, "unbreakable end")
  table.insert(t, "wait 1")
  return t
end

local function CreepDeath(startFrame, endFrame)
  local t = {"unbreakable begin"}
  for f = startFrame, endFrame do
    table.insert(t, "frame " .. f)
    table.insert(t, "wait 4")
  end
  table.insert(t, "wait 100")
  table.insert(t, "unbreakable end")
  table.insert(t, "wait 1")
  return t
end

-------------------------------------------------------------------------------
--  ENT CREEPS (Forest neutrals - 3 variants)
-------------------------------------------------------------------------------
for i = 1, 3 do
  local name = "ent" .. i
  DefineAnimations("animations-" .. name, {
    Still = CreepStill(0, 11),
    Move = CreepMove(12, 29),
    Attack = CreepAttack(30, 41, 36),
    Death = CreepDeath(42, 56),
  })

  DefineUnitType("unit-" .. name, {
    Name = "Ancient Ent",
    Image = {"file", "graphics/units/creeps/" .. name .. ".png", "size", {72, 72}},
    Animations = "animations-" .. name,
    NumDirections = 1,
    Speed = 6,
    HitPoints = 120,
    DrawLevel = 40,
    TileSize = {1, 1}, BoxSize = {42, 42},
    SightRange = 5, ComputerReactionRange = 6, PersonReactionRange = 4,
    Armor = 5, BasicDamage = 12, PiercingDamage = 4,
    Missile = "missile-none",
    MaxAttackRange = 1,
    Priority = 55,
    Points = 80,
    Demand = 0,
    Type = "land",
    RightMouseAction = "attack",
    CanAttack = true,
    CanTargetLand = true,
    LandUnit = true,
    organic = true,
    SelectableByRectangle = true,
    Sounds = {
      "selected", "click",
      "acknowledge", "tree-chopping",
      "help", "basic orc voices help 1",
      "dead", "building destroyed",
    }
  })
end

-------------------------------------------------------------------------------
--  PIRATE CREEPS (Coastal neutrals - 3 variants)
-------------------------------------------------------------------------------
for i = 1, 3 do
  local name = "pirate" .. i
  DefineAnimations("animations-" .. name, {
    Still = CreepStill(0, 11),
    Move = CreepMove(12, 29),
    Attack = CreepAttack(30, 41, 36),
    Death = CreepDeath(42, 56),
  })

  DefineUnitType("unit-" .. name, {
    Name = "Sea Raider",
    Image = {"file", "graphics/units/creeps/" .. name .. ".png", "size", {72, 72}},
    Animations = "animations-" .. name,
    NumDirections = 1,
    Speed = 10,
    HitPoints = 50,
    DrawLevel = 40,
    TileSize = {1, 1}, BoxSize = {31, 31},
    SightRange = 6, ComputerReactionRange = 7, PersonReactionRange = 5,
    Armor = 1, BasicDamage = 6, PiercingDamage = 6,
    Missile = "missile-arrow",
    MaxAttackRange = 4,
    Priority = 50,
    Points = 40,
    Demand = 0,
    Type = "land",
    RightMouseAction = "attack",
    CanAttack = true,
    CanTargetLand = true, CanTargetSea = true,
    LandUnit = true,
    organic = true,
    SelectableByRectangle = true,
    Sounds = {
      "selected", "click",
      "acknowledge", "axethrower-acknowledge",
      "help", "basic orc voices help 1",
      "dead", "basic orc voices dead",
    }
  })
end

-------------------------------------------------------------------------------
--  BOSS CREEPS (4-directional, high value targets)
-------------------------------------------------------------------------------

-- Boss animation helper (5-row format: idle=0, walk=1, attack=2, death=3 per row)
local BossStill = {"frame 0", "wait 6", "frame 0", "wait 6", "goto 0"}
local BossMove = {
  "unbreakable begin",
  "frame 5", "move 8", "wait 3",
  "frame 5", "move 8", "wait 3",
  "frame 5", "move 8", "wait 3",
  "frame 5", "move 8", "wait 3",
  "unbreakable end", "wait 1",
}
local BossAttack = {
  "unbreakable begin",
  "frame 10", "wait 4",
  "frame 10", "attack", "wait 4",
  "frame 10", "wait 4",
  "frame 0", "unbreakable end", "wait 1",
}
local BossDeath = {
  "unbreakable begin",
  "frame 15", "wait 5",
  "frame 15", "wait 5",
  "frame 15", "wait 100",
  "unbreakable end", "wait 1",
}

DefineAnimations("animations-boss", {
  Still = BossStill,
  Move = BossMove,
  Attack = BossAttack,
  Death = BossDeath,
})

-- Armored Ogre - Tank boss
DefineUnitType("unit-boss-ogre", {
  Name = "Armored Ogre",
  Image = {"file", "graphics/units/bosses/armored-ogre.png", "size", {72, 72}},
  Animations = "animations-boss",
  NumDirections = 5,
  Speed = 8,
  HitPoints = 400,
  DrawLevel = 40,
  TileSize = {1, 1}, BoxSize = {42, 42},
  SightRange = 7, ComputerReactionRange = 8, PersonReactionRange = 6,
  Armor = 10, BasicDamage = 25, PiercingDamage = 8,
  Missile = "missile-none",
  MaxAttackRange = 1,
  Priority = 80,
  Points = 300,
  Demand = 0,
  NeutralMinimapColor = {255, 0, 0},
  Type = "land",
  RightMouseAction = "attack",
  CanAttack = true,
  CanTargetLand = true,
  LandUnit = true,
  organic = true,
  SelectableByRectangle = true,
  Sounds = {
    "selected", "ogre-selected",
    "acknowledge", "ogre-acknowledge",
    "help", "basic orc voices help 1",
    "dead", "explosion",
  }
})

-- Cyclops - Ranged boss
DefineUnitType("unit-boss-cyclops", {
  Name = "Cyclops",
  Image = {"file", "graphics/units/bosses/cyclops.png", "size", {72, 72}},
  Animations = "animations-boss",
  NumDirections = 5,
  Speed = 7,
  HitPoints = 350,
  DrawLevel = 40,
  TileSize = {1, 1}, BoxSize = {42, 42},
  SightRange = 9, ComputerReactionRange = 10, PersonReactionRange = 8,
  Armor = 6, BasicDamage = 40, PiercingDamage = 0,
  Missile = "missile-catapult-rock",
  MaxAttackRange = 5,
  Priority = 80,
  Points = 350,
  Demand = 0,
  NeutralMinimapColor = {255, 0, 0},
  Type = "land",
  RightMouseAction = "attack",
  CanAttack = true,
  CanTargetLand = true, CanTargetSea = true,
  GroundAttack = true,
  LandUnit = true,
  organic = true,
  SelectableByRectangle = true,
  Sounds = {
    "selected", "ogre-selected",
    "acknowledge", "ogre-acknowledge",
    "help", "basic orc voices help 1",
    "dead", "explosion",
  }
})

-- Yeti - Fast boss
DefineUnitType("unit-boss-yeti", {
  Name = "Yeti",
  Image = {"file", "graphics/units/bosses/yeti.png", "size", {72, 72}},
  Animations = "animations-boss",
  NumDirections = 5,
  Speed = 13,
  HitPoints = 300,
  DrawLevel = 40,
  TileSize = {1, 1}, BoxSize = {42, 42},
  SightRange = 8, ComputerReactionRange = 9, PersonReactionRange = 7,
  Armor = 4, BasicDamage = 18, PiercingDamage = 12,
  Missile = "missile-none",
  MaxAttackRange = 1,
  Priority = 80,
  Points = 250,
  Demand = 0,
  NeutralMinimapColor = {255, 0, 0},
  Type = "land",
  RightMouseAction = "attack",
  CanAttack = true,
  CanTargetLand = true,
  LandUnit = true,
  organic = true,
  SelectableByRectangle = true,
  Sounds = {
    "selected", "grunt-selected",
    "acknowledge", "grunt-acknowledge",
    "help", "basic orc voices help 1",
    "dead", "explosion",
  }
})

DebugPrint("Neutral creeps loaded!\n")
