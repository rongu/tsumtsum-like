local MainUI = {}
MainUI.__index = MainUI

function MainUI.new(gui)
    local self = setmetatable({}, MainUI)

    self.gui = gui
    self.scoreLabel = gui.TopBar.ScoreLabel
    self.timerLabel = gui.BottomBar.TimerLabel
    self.comboLabel = gui.TopBar.ComboLabel

    return self
end

function MainUI:SetScore(score)
    self.scoreLabel.Text = tostring(score)
end

function MainUI:SetTimer(seconds)
    self.timerLabel.Text = string.format("%02d", seconds)
end

function MainUI:SetCombo(combo)
    if combo > 1 then
        self.comboLabel.Visible = true
        self.comboLabel.Text = combo .. " Combo!"
    else
        self.comboLabel.Visible = false
    end
end

return MainUI
