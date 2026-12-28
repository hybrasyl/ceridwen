-- one option for each status; 120 s is longer than a test, and 12 s ends in the test

function StatusMenu(title, statuses)
  local options = world.NewDialogOptions()
  for _, status in ipairs(statuses) do
    options.AddOption(status[1], "source.ApplyStatus('" .. status[2] .. "', " .. status[3] .. ")")
  end
  origin.AddPursuit(world.NewDialogSequence(title, world.NewOptionsDialog("Which one?", options)))
end

function OnSpawn()
  StatusMenu("Conditions", {
    { "Root", "TestAddRoot", 120 },
    { "Short Root", "TestAddRoot", 12 },
    { "Mute", "TestAddMute", 120 },
    { "Sleep", "TestAddSleep", 120 },
    { "Blind", "TestAddBlind", 120 }
  })
  StatusMenu("Prohibitions", {
    { "Speech", "TestAddProhibitSpeech", 120 },
    { "Shout", "TestAddProhibitShout", 120 },
    { "Whisper", "TestAddProhibitWhisper", 120 },
    { "Items", "TestAddProhibitItemUse", 120 },
    { "Equipment", "TestAddProhibitEquipChange", 120 }
  })
end
