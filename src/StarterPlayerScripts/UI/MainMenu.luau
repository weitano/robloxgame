local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage:WaitForChild("Packages")
local Roact = require(Packages:WaitForChild("Roact"))

local MainMenu = Roact.Component:extend("MainMenu")

function MainMenu:render()
	return Roact.createElement("ScreenGui", {
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
	}, {
		Background = Roact.createElement("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.fromRGB(20, 20, 30),
			BorderSizePixel = 0,
		}, {
			Title = Roact.createElement("TextLabel", {
				Text = "FOOTBALL",
				Size = UDim2.fromScale(1, 0.2),
				Position = UDim2.fromScale(0, 0.2),
				BackgroundTransparency = 1,
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextScaled = true,
				Font = Enum.Font.GothamBlack,
			}),

			PlayButton = Roact.createElement("TextButton", {
				Text = "PLAY",
				Size = UDim2.fromScale(0.2, 0.1),
				Position = UDim2.fromScale(0.5, 0.6),
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = Color3.fromRGB(46, 204, 113),
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextScaled = true,
				Font = Enum.Font.GothamBold,
				[Roact.Event.Activated] = self.props.OnPlay,
			}, {
				UICorner = Roact.createElement("UICorner", {
					CornerRadius = UDim.new(0.2, 0),
				}),
			}),
		}),
	})
end

return MainMenu
