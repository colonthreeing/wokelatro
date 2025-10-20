-- from lost edition

G.C.WOKE_INNER = HEX 'fca1f0'
G.C.WOKE_OUTER = HEX 'a1c1fc'

-- if lost edition is loaded, don't bother
if G.C.LOSTED_INNER == nil then
    local main_menuRef = Game.main_menu
    function Game:main_menu(change_context)
    	main_menuRef(self, change_context)

        -- G.FUNCS.initPostSplash()

    	local splash_args = {mid_flash = change_context == 'splash' and 1.6 or 0.}
    	ease_value(splash_args, 'mid_flash', -(change_context == 'splash' and 1.6 or 0), nil, nil, nil, 4)

    	G.SPLASH_BACK:define_draw_steps({{
    		 shader = 'splash',
    		 send = {
    			{name = 'time', ref_table = G.TIMERS, ref_value = 'REAL'},
                {name = 'vort_speed', val = 0.4},
                {name = 'colour_1', ref_table = G.C, ref_value = 'WOKE_OUTER'},
                {name = 'colour_2', ref_table = G.C, ref_value = 'WOKE_INNER'},
                {name = 'mid_flash', ref_table = splash_args, ref_value = 'mid_flash'},
                {name = 'vort_offset', val = 0},
    		 }}})
    end
--[[
!!!!NOT FUNCTIONING!!!!
else
    -- if lost edition is loaded, add the theme as an option to their selector

    local preset = {
        name = 'Wokelatro Theme',
        key = 'wokelatro_theme',
        colors = {
            {'fca1f0', 'LOSTED_INNER'},
            {'a1c1fc', 'LOSTED_OUTER'},
            {'d9a3e0', 'LOSTED_BLIND'},
            {'8864c1', 'LOSTED_WON'}
        }
    }

    table.insert(G.losted_theme_presets, preset)

    G.losted_theme_presets_nums[preset.key] = #G.losted_theme_presets
    G.losted_theme_presets_strings[#G.losted_theme_presets] = preset.key
    table.insert(G.losted_theme_selector_options, preset.name)
]]
end
