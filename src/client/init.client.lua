print("Client initialized")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Remote = ReplicatedStorage:WaitForChild("RemoteEvents")

-- Load UI
-- Load chain detection
-- Load skill system
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui"):WaitForChild("MainUI")

local MainUI = require(script.Parent.ui.MainUI)
local FeverUI = require(script.Parent.ui.FeverUI)
local SkillUI = require(script.Parent.ui.SkillUI)

local mainUI = MainUI.new(gui)
local feverUI = FeverUI.new(gui)
local skillUI = SkillUI.new(gui)

-- Example usage:
mainUI:SetScore(0)
mainUI:SetTimer(60)
feverUI:SetFever(0)
skillUI:SetReady(false)
