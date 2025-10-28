
-- setup global table

WOKELATRO = {}



-- keep it simple and seperated

local modules = {
    {
        name = "utils",
        file = "content/utils.lua"
    },
    {
        name = "stickers",
        file = "content/stickers.lua"
    },
    {
        name = "consumable types",
        file = "content/consumable/consumable_types.lua"
    },
    {
        name = "flags",
        file = "content/consumable/flags.lua"
    },
    {
        name = "jokers",
        file = "content/jokers.lua"
    },
    {
        -- this is the file for things that change SMODS functions or similar
        name = "overrides",
        file = "content/overrides.lua"
    },

    {
        name = "colours",
        file = "content/colours.lua"
    },
    {
        name = "main menu ui",
        file = "ui/mainmenu.lua"
    }



    -- {
    --     name = "debugplus compatibility",
    --     file = "compat/debugplus.lua"
    -- }
}

for k,v in pairs(modules) do
    print("[Wokelatro] Loading " .. v.name .. " from " .. v.file)
	assert(SMODS.load_file(v.file))()
end

--[[
    local smods_create_card_ref = SMODS.create_card
    SMODS.create_card = function(t)
        local _card = smods_create_card_ref(t)

        -- now add gender (WOKE?)

        _card:add_sticker("woke_st_enby", true)

        return _card
    end
]]
