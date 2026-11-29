ITEMS:RegisterItem("Cloth", {
    Name = "Cloth",
    Info = "For bandages etc",
    Category = "ADMIN",
    InfoTag = "Cloth",
    model = "materials/items/resources/cloth.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 500,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CanCraft = false,
                {
                    ITEM = "Cloth",
                    AMOUNT = 0,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("AnimalFat", {
    Name = "Animal Fat",
    Info = "For bandages etc",
    InfoTag = "AnimalFat",
    Category = "ADMIN",
    model = "materials/items/resources/animal_fat.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 200,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CanCraft = false,
                {
                    ITEM = "AnimalFat",
                    AMOUNT = 0,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("Wood", {
    Name = "Wood",
    Info = "For upgrading your base!",
    InfoTag = "Wood",
    Category = "ADMIN",
    model = "materials/items/resources/wood.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 2000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CanCraft = false,
                {
                    ITEM = "Wood",
                    AMOUNT = 0,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("Metal", {
    Name = "Metal Fragments",
    Info = "For Pickaxes etc",
    InfoTag = "Metal",
    Category = "ADMIN",
    model = "materials/items/resources/metal_fragments.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 2000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CanCraft = false,
                {
                    ITEM = "Metal",
                    AMOUNT = 0,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("HQMetal", {
    Name = "HQ Metal",
    Info = "HQ Metal",
    InfoTag = "HQMetal",
    Category = "ADMIN",
    model = "materials/items/resources/hqmetal.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 2000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CanCraft = false,
                {
                    ITEM = "HQMetal",
                    AMOUNT = 0,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("HQMetal", {
    Name = "HQ Metal",
    Info = "HQ Metal",
    InfoTag = "HQMetal",
    Category = "ADMIN",
    model = "materials/items/resources/hqmetal.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 2000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CanCraft = false,
                {
                    ITEM = "HQMetal",
                    AMOUNT = 0,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("RoadSign", {
    Name = "RoadSign",
    Info = "RoadSign",
    InfoTag = "RoadSign",
    Category = "ADMIN",
    model = "materials/items/resources/road_signs.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 150,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CanCraft = false,
                {
                    ITEM = "HQMetal",
                    AMOUNT = 0,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("MetalPipe", {
    Name = "MetalPipe",
    Info = "MetalPipe",
    InfoTag = "MetalPipe",
    Category = "ADMIN",
    model = "materials/items/resources/metal_pipe.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 150,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CanCraft = false,
                {
                    ITEM = "HQMetal",
                    AMOUNT = 0,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("Charcoal", {
    Name = "Charcoal",
    Info = "Charcoal",
    InfoTag = "Charcoal",
    Category = "ADMIN",
    model = "materials/items/resources/charcoal.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CanCraft = false,
                {
                    ITEM = "HQMetal",
                    AMOUNT = 0,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("Sulfur", {
    Name = "Sulfur",
    Info = "Sulfur",
    InfoTag = "Sulfur",
    Category = "ADMIN",
    model = "materials/items/resources/sulfur.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CanCraft = false,
                {
                    ITEM = "HQMetal",
                    AMOUNT = 0,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("Gears", {
    Name = "Gears",
    Info = "Gears",
    InfoTag = "Gears",
    Category = "ADMIN",
    model = "materials/items/resources/gears.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 0,
                CanCraft = false,
                {
                    ITEM = "HQMetal",
                    AMOUNT = 0,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("GunPowder", {
    Name = "GunPowder",
    Info = "GunPowder",
    InfoTag = "GunPowder",
    Category = "RESOURCES",
    model = "materials/items/resources/gunpowder.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 2,
                CanCraft = false,
                CrateAmount = 3,
                {
                    ITEM = "Charcoal",
                    AMOUNT = 30,
                },
                {
                    ITEM = "Sulfur",
                    AMOUNT = 20,
                },
            },
        }
    end,
}, "RESOURCES")

ITEMS:RegisterItem("Scrap", {
    Name = "Scrap",
    Info = "Scrap",
    InfoTag = "Scrap",
    Category = "ADMIN",
    model = "materials/items/resources/scrap.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 2,
                CanCraft = false,
                CrateAmount = 3,
                {
                    ITEM = "Charcoal",
                    AMOUNT = 30,
                },
                {
                    ITEM = "Sulfur",
                    AMOUNT = 20,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("SewingKit", {
    Name = "SewingKit",
    Info = "SewingKit",
    InfoTag = "SewingKit",
    Category = "ADMIN",
    model = "materials/items/resources/sewing_kit.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 2,
                CanCraft = false,
                CrateAmount = 3,
                {
                    ITEM = "Charcoal",
                    AMOUNT = 30,
                },
                {
                    ITEM = "Sulfur",
                    AMOUNT = 20,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("MetalBlade", {
    Name = "MetalBlade",
    Info = "MetalBlade",
    InfoTag = "MetalBlade",
    Category = "ADMIN",
    model = "materials/items/resources/metal_blade.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 2,
                CanCraft = false,
                CrateAmount = 3,
                {
                    ITEM = "Charcoal",
                    AMOUNT = 30,
                },
                {
                    ITEM = "Sulfur",
                    AMOUNT = 20,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("RifleBody", {
    Name = "RifleBody",
    Info = "RifleBody",
    InfoTag = "RifleBody",
    Category = "ADMIN",
    model = "materials/items/resources/rifle_body.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 2,
                CanCraft = false,
                CrateAmount = 3,
                {
                    ITEM = "Charcoal",
                    AMOUNT = 30,
                },
                {
                    ITEM = "Sulfur",
                    AMOUNT = 20,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("MetalSpring", {
    Name = "MetalSpring",
    Info = "MetalSpring",
    InfoTag = "MetalSpring",
    Category = "ADMIN",
    model = "materials/items/resources/metal_spring.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 2,
                CanCraft = false,
                CrateAmount = 3,
                {
                    ITEM = "Charcoal",
                    AMOUNT = 30,
                },
                {
                    ITEM = "Sulfur",
                    AMOUNT = 20,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("SemiAutoBody", {
    Name = "SemiAutoBody",
    Info = "SemiAutoBody",
    InfoTag = "SemiAutoBody",
    Category = "ADMIN",
    model = "materials/items/resources/semi_auto_body.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 2,
                CanCraft = false,
                CrateAmount = 3,
                {
                    ITEM = "Charcoal",
                    AMOUNT = 30,
                },
                {
                    ITEM = "Sulfur",
                    AMOUNT = 20,
                },
            },
        }
    end,
}, "ADMIN")

ITEMS:RegisterItem("SmgBody", {
    Name = "SmgBody",
    Info = "SmgBody",
    InfoTag = "SmgBody",
    Category = "ADMIN",
    model = "materials/items/resources/smg_body.png",
    Weapon = "",
    Count = 50,
    Stackable = true,
    StackSize = 1000,
    IzAdmin = true,
    Craft = function()
        return {
            {
                Time = 2,
                CanCraft = false,
                CrateAmount = 3,
                {
                    ITEM = "Charcoal",
                    AMOUNT = 30,
                },
                {
                    ITEM = "Sulfur",
                    AMOUNT = 20,
                },
            },
        }
    end,
}, "ADMIN")