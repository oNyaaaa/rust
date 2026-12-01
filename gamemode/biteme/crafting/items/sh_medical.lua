ITEMS:RegisterItem("Bandage", {
    Name = "Bandage",
    Info = "For Healing!",
    Category = "MEDICAL",
    InfoTag = "Bandage",
    model = "materials/items/medical/bandages.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CrateAmount = 1,
                CanCraft = false,
                {
                    ITEM = "Cloth",
                    AMOUNT = 3,
                },
            },
        }
    end,
}, "MEDICAL")

ITEMS:RegisterItem("Syringe", {
    Name = "Syringe",
    Info = "For Healing!",
    Category = "MEDICAL",
    InfoTag = "Syringe",
    model = "materials/items/medical/syringe.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CrateAmount = 1,
                CanCraft = false,
                {
                    ITEM = "Cloth",
                    AMOUNT = 15,
                },
                {
                    ITEM = "Metal",
                    AMOUNT = 10,
                },
                {
                    ITEM = "LowGradeFueld",
                    AMOUNT = 10,
                },
            },
        }
    end,
}, "MEDICAL")