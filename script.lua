-- [ NÚCLEO CORREGIDO ]
function MortyHub:CreateWindow(size)
    size = size or UDim2.new(0, 600, 0, 400)
    
    local MainFrame = CreateElement("CanvasGroup", {
        Size = size,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = self.Theme.Main,
        BorderSizePixel = 0,
        Parent = self.Gui
    }, {
        CreateElement("UICorner", { CornerRadius = UDim.new(0, 14) })
    })

    -- Sidebar
    local Sidebar = CreateElement("Frame", {
        Size = UDim2.new(0, 180, 1, 0),
        BackgroundColor3 = self.Theme.Secondary,
        BorderSizePixel = 0,
        Parent = MainFrame
    }, { CreateElement("UICorner", { CornerRadius = UDim.new(0, 14) }) })

    -- Título
    CreateElement("TextLabel", {
        Size = UDim2.new(1, 0, 0, 50),
        BackgroundTransparency = 1,
        Text = self.Title,
        TextColor3 = self.Theme.Accent,
        TextSize = 22,
        Font = Enum.Font.GothamBold,
        Parent = Sidebar
    })

    -- Contenedor de Contenido (Aquí es donde van los botones)
    local ContentFrame = CreateElement("ScrollingFrame", {
        Size = UDim2.new(1, -190, 1, -10),
        Position = UDim2.new(0, 190, 0, 5),
        BackgroundTransparency = 1,
        ScrollBarThickness = 2,
        Parent = MainFrame
    }, {
        CreateElement("UIListLayout", { Padding = UDim.new(0, 10), HorizontalAlignment = Enum.HorizontalAlignment.Center })
    })

    -- Función mejorada para crear botones
    local Window = {}
    function Window:CreateButton(text, callback)
        local btn = CreateElement("TextButton", {
            Size = UDim2.new(0.9, 0, 0, 40),
            BackgroundColor3 = self.Theme.Secondary,
            Text = text,
            TextColor3 = self.Theme.Text,
            Font = Enum.Font.GothamMedium,
            TextSize = 14,
            Parent = ContentFrame
        }, {
            CreateElement("UICorner", { CornerRadius = UDim.new(0, 8) })
        })
        btn.MouseButton1Click:Connect(callback)
    end

    return Window
end
