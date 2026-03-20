--  Grudge Origins - Main mod for Wargus/AT 2.4.3
--  Heroes, Hero Hall, Faction/Unit renames, Victory/Defeat
DebugPrint("Loading Grudge Origins mod...\n")

-------------------------------------------------------------------------------
--  FACTION NAMES
-------------------------------------------------------------------------------
DefineRaceNames(
   "race", {
      "name", "human",
      "display", _("Crusade"),
      "visible"},
   "race", {
      "name", "orc",
      "display", _("Legion"),
      "visible"},
   "race", {
      "name", "neutral",
      "display", _("Neutral")
})

-------------------------------------------------------------------------------
--  UNIT NAME OVERRIDES
-------------------------------------------------------------------------------
DefineUnitType("unit-footman", { Name = _("Vanguard") })
DefineUnitType("unit-peasant", { Name = _("Serf") })
DefineUnitType("unit-knight", { Name = _("Champion") })
DefineUnitType("unit-paladin", { Name = _("Crusader") })
DefineUnitType("unit-archer", { Name = _("Marksman") })
DefineUnitType("unit-ranger", { Name = _("Sharpshooter") })
DefineUnitType("unit-mage", { Name = _("Archmage") })
DefineUnitType("unit-dwarves", { Name = _("Sappers") })
DefineUnitType("unit-ballista", { Name = _("Siege Ballista") })
DefineUnitType("unit-gryphon-rider", { Name = _("Skyguard") })
DefineUnitType("unit-battleship", { Name = _("Dreadnought") })
DefineUnitType("unit-human-submarine", { Name = _("Submersible") })
DefineUnitType("unit-human-destroyer", { Name = _("Destroyer") })
DefineUnitType("unit-balloon", { Name = _("Sky Scout") })
DefineUnitType("unit-farm", { Name = _("Homestead") })
DefineUnitType("unit-church", { Name = _("Sanctum") })
DefineUnitType("unit-mage-tower", { Name = _("Arcane Spire") })
DefineUnitType("unit-castle", { Name = _("Citadel") })
DefineUnitType("unit-grunt", { Name = _("Ravager") })
DefineUnitType("unit-peon", { Name = _("Thrall") })
DefineUnitType("unit-ogre", { Name = _("Brute") })
DefineUnitType("unit-ogre-mage", { Name = _("Warlock") })
DefineUnitType("unit-axethrower", { Name = _("Axe Hurler") })
DefineUnitType("unit-berserker", { Name = _("Berserker") })
DefineUnitType("unit-death-knight", { Name = _("Reaper") })
DefineUnitType("unit-goblin-sappers", { Name = _("Demolishers") })
DefineUnitType("unit-catapult", { Name = _("Siege Catapult") })
DefineUnitType("unit-dragon", { Name = _("War Drake") })
DefineUnitType("unit-ogre-juggernaught", { Name = _("Juggernaut") })
DefineUnitType("unit-orc-submarine", { Name = _("Leviathan") })
DefineUnitType("unit-orc-destroyer", { Name = _("Raider Ship") })
DefineUnitType("unit-zeppelin", { Name = _("Sky Raider") })
DefineUnitType("unit-pig-farm", { Name = _("War Camp") })
DefineUnitType("unit-altar-of-storms", { Name = _("Blood Altar") })
DefineUnitType("unit-temple-of-the-damned", { Name = _("Temple of Ruin") })
DefineUnitType("unit-fortress", { Name = _("Fortress") })
DefineUnitType("unit-daemon", { Name = _("Hellspawn") })

DebugPrint("  Unit names loaded.\n")

-------------------------------------------------------------------------------
--  CRUSADE HEROES (buff existing hero units with spells)
-------------------------------------------------------------------------------

-- Blade Commander (Knight Rider hero) - melee + healing + haste
DefineUnitType("unit-knight-rider", {
  Name = _("Blade Commander"),
  HitPoints = 200,
  Armor = 8,
  BasicDamage = 14,
  PiercingDamage = 6,
  Speed = 13,
  SightRange = 7,
  Mana = {Enable = true},
  CanCastSpell = {"spell-holy-vision", "spell-healing", "spell-haste"},
  AutoCastActive = {"spell-healing"},
})

-- Warlord (Lothar hero) - tank + healing + exorcism
DefineUnitType("unit-wise-man", {
  Name = _("Warlord"),
  HitPoints = 250,
  Armor = 10,
  BasicDamage = 16,
  PiercingDamage = 8,
  Speed = 13,
  SightRange = 8,
  Mana = {Enable = true},
  CanCastSpell = {"spell-holy-vision", "spell-healing", "spell-haste", "spell-exorcism"},
  AutoCastActive = {"spell-healing"},
})

-- High Sorcerer (Khadgar hero) - ranged magic + blizzard + polymorph
DefineUnitType("unit-white-mage", {
  Name = _("High Sorcerer"),
  HitPoints = 150,
  Armor = 5,
  BasicDamage = 0,
  PiercingDamage = 18,
  Speed = 10,
  SightRange = 9,
  Mana = {Enable = true},
  CanCastSpell = {"spell-fireball", "spell-slow", "spell-flame-shield", "spell-invisibility", "spell-blizzard", "spell-polymorph"},
  AutoCastActive = {"spell-slow"},
})

DebugPrint("  Crusade heroes loaded.\n")

-------------------------------------------------------------------------------
--  LEGION HEROES (buff existing hero units with spells)
-------------------------------------------------------------------------------

-- Warchief (Dentarg hero) - tank + bloodlust + runes
DefineUnitType("unit-fad-man", {
  Name = _("Warchief"),
  HitPoints = 300,
  Armor = 8,
  BasicDamage = 18,
  PiercingDamage = 6,
  Speed = 13,
  SightRange = 6,
  Mana = {Enable = true},
  CanCastSpell = {"spell-eye-of-vision", "spell-bloodlust", "spell-runes"},
  AutoCastActive = {"spell-bloodlust"},
})

-- Legion Champion (Grom hero) - fast melee + haste + bloodlust
DefineUnitType("unit-beast-cry", {
  Name = _("Legion Champion"),
  HitPoints = 280,
  Armor = 10,
  BasicDamage = 20,
  PiercingDamage = 8,
  Speed = 12,
  SightRange = 7,
  Mana = {Enable = true},
  CanCastSpell = {"spell-haste", "spell-bloodlust", "spell-eye-of-vision"},
  AutoCastActive = {"spell-bloodlust"},
})

-- Dark Conjurer (Gul'dan hero) - ranged magic + death and decay + whirlwind
DefineUnitType("unit-ice-bringer", {
  Name = _("Dark Conjurer"),
  HitPoints = 120,
  Armor = 3,
  BasicDamage = 0,
  PiercingDamage = 16,
  Speed = 9,
  SightRange = 9,
  Mana = {Enable = true},
  CanCastSpell = {"spell-death-coil", "spell-haste", "spell-raise-dead", "spell-whirlwind", "spell-unholy-armor", "spell-death-and-decay"},
  AutoCastActive = {"spell-haste"},
})

DebugPrint("  Legion heroes loaded.\n")

-------------------------------------------------------------------------------
--  HERO TRAINING BUTTONS
--  Sanctum (Church) trains Crusade heroes
--  Blood Altar trains Legion heroes
-------------------------------------------------------------------------------

-- Crusade heroes from Sanctum
DefineButton({ Pos = 3, Level = 0, Icon = "icon-knight-rider",
  Action = "train-unit", Value = "unit-knight-rider",
  Key = "b", Hint = "Train ~!Blade Commander",
  ForUnit = {"unit-church"} })

DefineButton({ Pos = 4, Level = 0, Icon = "icon-wise-man",
  Action = "train-unit", Value = "unit-wise-man",
  Key = "w", Hint = "Train ~!Warlord",
  ForUnit = {"unit-church"} })

DefineButton({ Pos = 5, Level = 0, Icon = "icon-white-mage",
  Action = "train-unit", Value = "unit-white-mage",
  Key = "s", Hint = "Train High ~!Sorcerer",
  ForUnit = {"unit-church"} })

-- Legion heroes from Blood Altar
DefineButton({ Pos = 3, Level = 0, Icon = "icon-fad-man",
  Action = "train-unit", Value = "unit-fad-man",
  Key = "c", Hint = "Train War~!chief",
  ForUnit = {"unit-altar-of-storms"} })

DefineButton({ Pos = 4, Level = 0, Icon = "icon-beast-cry",
  Action = "train-unit", Value = "unit-beast-cry",
  Key = "l", Hint = "Train ~!Legion Champion",
  ForUnit = {"unit-altar-of-storms"} })

DefineButton({ Pos = 5, Level = 0, Icon = "icon-ice-bringer",
  Action = "train-unit", Value = "unit-ice-bringer",
  Key = "d", Hint = "Train ~!Dark Conjurer",
  ForUnit = {"unit-altar-of-storms"} })

DebugPrint("  Hero training buttons loaded.\n")

-------------------------------------------------------------------------------
--  VICTORY / DEFEAT MESSAGES
-------------------------------------------------------------------------------
OldActionDefeat = ActionDefeat
function ActionDefeat()
  FastForwardCycle = 0
  local confirm = WarGameMenu(panel(4))
  confirm:resize(288,128)
  confirm:addLabel(_("Your forces have"), 288 / 2, 22)
  confirm:addLabel(_("been crushed!"), 288 / 2, 44)
  confirm:addFullButton("~!Ok", "o", (288 - 224) / 2, 128 - 27 - 10,
    function() confirm:stop(); OldActionDefeat() end)
  SetGamePaused(true)
  confirm:run(false)
end

OldActionVictory = ActionVictory
function ActionVictory()
  FastForwardCycle = 0
  local confirm = WarGameMenu(panel(4))
  confirm:resize(288,128)
  confirm:addLabel(_("Glory to the Grudge!"), 288 / 2, 20)
  confirm:addLabel(_("Total Domination!"), 288 / 2, 40)
  confirm:addFullButton(_("~!Victory"), "v", (288 - 224) / 2, 128 - 27 - 8,
    function() confirm:stop(); OldActionVictory() end)
  SetGamePaused(true)
  confirm:run(false)
end

DebugPrint("Grudge Origins fully loaded!\n")
