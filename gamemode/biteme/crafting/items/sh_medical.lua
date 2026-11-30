ITEMS:RegisterItem("Syringe", {
    Name = "Syringe",
    Info = "For Healing!",
    Category = "MEDICAL",
    InfoTag = "Syringe",
    model = "materials/items/medical/syringe.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 5,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CanCraft = false,
                {
                    ITEM = "SulfurOre",
                    AMOUNT = 0,
                },
            },
        }
    end,
}, "MEDICAL")