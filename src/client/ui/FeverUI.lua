local FeverUI = {}
FeverUI.__index = FeverUI

function FeverUI.new(gui)
    local self = setmetatable({}, FeverUI)

    self.feverBar = gui.TopBar.FeverBar
    self.feverFill = self.feverBar.FeverFill

    return self
end

function FeverUI:SetFever(percent)
    self.feverFill.Size = UDim2.new(percent, 0, 1, 0)
end

function FeverUI:PlayFeverAnimation()
    -- TODO: Add glow, shake, color change
end

return FeverUI
