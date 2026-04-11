local SkillUI = {}
SkillUI.__index = SkillUI

function SkillUI.new(gui)
    local self = setmetatable({}, SkillUI)

    self.skillButton = gui.BottomBar.SkillButton
    self.cooldownOverlay = self.skillButton.CooldownOverlay

    self.skillButton.MouseButton1Click:Connect(function()
        if self.onSkillPressed then
            self.onSkillPressed()
        end
    end)

    return self
end

function SkillUI:SetCooldown(percent)
    self.cooldownOverlay.Size = UDim2.new(1, 0, percent, 0)
end

function SkillUI:SetReady(isReady)
    self.cooldownOverlay.Visible = not isReady
end

return SkillUI
