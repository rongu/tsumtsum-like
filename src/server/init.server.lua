print("Server initialized")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Remote = Instance.new("Folder")
Remote.Name = "RemoteEvents"
Remote.Parent = ReplicatedStorage

-- Create remote events
Instance.new("RemoteEvent", Remote).Name = "ChainResult"
Instance.new("RemoteEvent", Remote).Name = "SkillUsed"
Instance.new("RemoteEvent", Remote).Name = "MatchStart"
Instance.new("RemoteEvent", Remote).Name = "MatchEnd"

-- Load services
-- ScoreService
-- MissionService
-- EventService
