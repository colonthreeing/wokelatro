--! THIS FILE IS NOT CURRENTLY LOADED!

local success, dpAPI = pcall(require, "debugplus-api")

if success then
    -- currently broken
    local debugplus = dpAPI.registerID(SMODS.current_mod.id)

    local old_key_handle = global.handleKeys
    global.handleKeys = function(controller, key, dt)
        old_key_handle(controller, key, dt)
        if controller.hovering.target and controller.hovering.target:is(Card) then
            local _card = controller.hovering.target
            if key == "j" then
                _card:set_sticker("woke_st_enby", true)
            end
            if key == "k" then
                _card:set_sticker("woke_st_woman", true)
            end
            if key == "l" then
                _card:set_sticker("woke_st_man", true)
            end
        end
    end
else
    print("[Wokelatro] DebugPlus not found, skipping compatibility layer.")
end
