WOKELATRO.change_sprite_temp = function(card, position, orig_position)
    G.E_MANAGER:add_event(Event({
        func = function()
            -- immediately change sprite
            card.children.center:set_sprite_pos(position)

            -- once done with current animation, change back
            G.E_MANAGER:add_event(Event({
                func = function()
                    card.children.center:set_sprite_pos(orig_position or { x = 0, y = 0 })
                    return true
                end
            }))
            return true
        end
    }))
end
